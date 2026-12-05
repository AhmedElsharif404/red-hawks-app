using System.Security.Claims;
using Microsoft.AspNetCore.Mvc;
using RedHawks.Application.Rag;

namespace RedHawks.Api;

public static class ChatEndpoints
{
    public static IEndpointRouteBuilder MapChatEndpoints(this IEndpointRouteBuilder endpoints)
    {
        var group = endpoints.MapGroup("/api/v1")
            .RequireAuthorization(AuthorizationPolicies.Student)
            .WithTags("Syllabus AI");

        group.MapPost("/courses/{courseId:guid}/chat-sessions", CreateSessionAsync)
            .WithName("CreateSyllabusChatSession")
            .Produces(StatusCodes.Status201Created)
            .ProducesProblem(StatusCodes.Status403Forbidden)
            .ProducesProblem(StatusCodes.Status404NotFound);

        group.MapPost("/chat-sessions/{sessionId:guid}/messages", SubmitQuestionAsync)
            .WithName("SubmitSyllabusQuestion")
            .RequireRateLimiting(RateLimitPolicies.AiChat)
            .Produces(StatusCodes.Status202Accepted)
            .ProducesValidationProblem()
            .ProducesProblem(StatusCodes.Status403Forbidden)
            .ProducesProblem(StatusCodes.Status404NotFound)
            .ProducesProblem(StatusCodes.Status429TooManyRequests);

        group.MapGet(
                "/chat-sessions/{sessionId:guid}/messages/{messageId:guid}/stream",
                StreamAnswerAsync)
            .WithName("StreamSyllabusAnswer")
            .RequireRateLimiting(RateLimitPolicies.AiChat)
            .Produces(StatusCodes.Status200OK, contentType: "text/event-stream")
            .ProducesProblem(StatusCodes.Status403Forbidden)
            .ProducesProblem(StatusCodes.Status404NotFound)
            .ProducesProblem(StatusCodes.Status429TooManyRequests);
        return endpoints;
    }

    private static async Task<IResult> CreateSessionAsync(
        Guid courseId,
        ClaimsPrincipal principal,
        IChatRepository repository,
        IdentityOptions identityOptions,
        CancellationToken cancellationToken)
    {
        var identity = RequestIdentity.Create(principal, identityOptions);
        var session = await repository.CreateSessionAsync(
            identity.TenantId,
            identity.UserId,
            courseId,
            cancellationToken);
        return Results.Created(
            $"/api/v1/chat-sessions/{session.Id:D}",
            new ChatSessionResponse(
                session.Id,
                session.CourseId,
                session.Title,
                session.CreatedAt));
    }

    private static async Task<IResult> SubmitQuestionAsync(
        Guid sessionId,
        [FromBody] SubmitQuestionRequest request,
        HttpContext context,
        IChatRepository repository,
        IdentityOptions identityOptions,
        CancellationToken cancellationToken)
    {
        var errors = Validate(request);
        if (errors.Count > 0)
        {
            return Results.ValidationProblem(errors);
        }

        var identity = RequestIdentity.Create(context.User, identityOptions);
        var result = await repository.AcceptQuestionAsync(
            identity.TenantId,
            identity.UserId,
            sessionId,
            request.ClientMessageId,
            request.Text.Trim(),
            context.TraceIdentifier,
            cancellationToken);
        var streamUrl =
            $"/api/v1/chat-sessions/{sessionId:D}/messages/{result.AssistantMessageId:D}/stream";
        context.Response.Headers.Location = streamUrl;
        return Results.Json(
            new AcceptedQuestionResponse(
                result.AssistantMessageId,
                result.UserMessageId,
                result.IsReplay,
                streamUrl),
            statusCode: StatusCodes.Status202Accepted);
    }

    private static async Task StreamAnswerAsync(
        Guid sessionId,
        Guid messageId,
        HttpContext context,
        IChatRepository repository,
        IdentityOptions identityOptions,
        CancellationToken cancellationToken)
    {
        var identity = RequestIdentity.Create(context.User, identityOptions);
        context.Response.StatusCode = StatusCodes.Status200OK;
        context.Response.ContentType = "text/event-stream";
        context.Response.Headers.CacheControl = "no-cache, no-store";
        context.Response.Headers.Append("X-Accel-Buffering", "no");
        await context.Response.WriteAsync("retry: 2000\n\n", cancellationToken);
        await context.Response.Body.FlushAsync(cancellationToken);

        var deadline = DateTimeOffset.UtcNow.AddSeconds(110);
        var nextKeepAlive = DateTimeOffset.UtcNow.AddSeconds(15);
        var sentStatus = false;
        while (DateTimeOffset.UtcNow < deadline && !cancellationToken.IsCancellationRequested)
        {
            var snapshot = await repository.GetAnswerAsync(
                identity.TenantId,
                identity.UserId,
                sessionId,
                messageId,
                cancellationToken);
            if (snapshot.Status is "complete" or "refused")
            {
                await WriteCompletedAsync(context.Response, snapshot, cancellationToken);
                return;
            }

            if (snapshot.Status is "failed" or "cancelled")
            {
                await SseWriter.WriteAsync(
                    context.Response,
                    "failure",
                    $"{messageId:D}:failure",
                    new
                    {
                        safeMessage = snapshot.FailureDetailSafe ??
                            "The answer could not be completed. Please try again."
                    },
                    cancellationToken);
                return;
            }

            if (!sentStatus)
            {
                await SseWriter.WriteAsync(
                    context.Response,
                    "status",
                    $"{messageId:D}:working",
                    new { value = "searching_syllabus" },
                    cancellationToken);
                sentStatus = true;
            }
            else if (DateTimeOffset.UtcNow >= nextKeepAlive)
            {
                await context.Response.WriteAsync(": keep-alive\n\n", cancellationToken);
                await context.Response.Body.FlushAsync(cancellationToken);
                nextKeepAlive = DateTimeOffset.UtcNow.AddSeconds(15);
            }

            await Task.Delay(TimeSpan.FromSeconds(1), cancellationToken);
        }

        await SseWriter.WriteAsync(
            context.Response,
            "failure",
            $"{messageId:D}:timeout",
            new
            {
                safeMessage = "The answer is still processing. Reopen this chat to continue."
            },
            CancellationToken.None);
    }

    private static async Task WriteCompletedAsync(
        HttpResponse response,
        ChatAnswerSnapshot snapshot,
        CancellationToken cancellationToken)
    {
        await SseWriter.WriteAsync(
            response,
            "delta",
            $"{snapshot.MessageId:D}:answer",
            new { text = snapshot.Content },
            cancellationToken);
        for (var index = 0; index < snapshot.Citations.Count; index++)
        {
            var citation = snapshot.Citations[index];
            await SseWriter.WriteAsync(
                response,
                "citation",
                $"{snapshot.MessageId:D}:citation:{index}",
                new
                {
                    citationId = citation.CitationId,
                    documentId = citation.DocumentId,
                    page = citation.Page,
                    label = citation.Label
                },
                cancellationToken);
        }

        await SseWriter.WriteAsync(
            response,
            "done",
            $"{snapshot.MessageId:D}:done",
            new
            {
                messageId = snapshot.MessageId,
                groundingStatus = SseWriter.Grounding(snapshot.GroundingStatus)
            },
            cancellationToken);
    }

    private static Dictionary<string, string[]> Validate(SubmitQuestionRequest request)
    {
        var errors = new Dictionary<string, string[]>(StringComparer.Ordinal);
        if (string.IsNullOrWhiteSpace(request.Text) || request.Text.Trim().Length > 2_000)
        {
            errors["text"] = ["Text is required and must not exceed 2,000 characters."];
        }

        if (request.ClientMessageId == Guid.Empty)
        {
            errors["clientMessageId"] = ["A non-empty clientMessageId is required."];
        }

        return errors;
    }

    public sealed record SubmitQuestionRequest(string Text, Guid ClientMessageId);

    public sealed record ChatSessionResponse(
        Guid Id,
        Guid CourseId,
        string? Title,
        DateTimeOffset CreatedAt);

    public sealed record AcceptedQuestionResponse(
        Guid MessageId,
        Guid UserMessageId,
        bool Replayed,
        string StreamUrl);
}
