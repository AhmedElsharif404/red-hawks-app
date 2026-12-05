using Microsoft.AspNetCore.Diagnostics;
using Microsoft.AspNetCore.Mvc;
using Npgsql;

namespace RedHawks.Api;

public sealed class ApiExceptionHandler(
    ILogger<ApiExceptionHandler> logger) : IExceptionHandler
{
    public async ValueTask<bool> TryHandleAsync(
        HttpContext context,
        Exception exception,
        CancellationToken cancellationToken)
    {
        if (exception is OperationCanceledException && context.RequestAborted.IsCancellationRequested)
        {
            return false;
        }

        var response = Classify(exception);
        if (response.Status >= 500)
        {
            logger.LogError(
                exception,
                "Unhandled API failure for trace {TraceId}",
                context.TraceIdentifier);
        }
        else
        {
            logger.LogWarning(
                "API request rejected with {StatusCode} and code {ErrorCode} for trace {TraceId}",
                response.Status,
                response.Code,
                context.TraceIdentifier);
        }

        context.Response.StatusCode = response.Status;
        context.Response.ContentType = "application/problem+json";
        await context.Response.WriteAsJsonAsync(
            new ProblemDetails
            {
                Status = response.Status,
                Title = response.Title,
                Type = $"https://errors.redhawks.example/{response.Code}",
                Detail = response.Detail,
                Instance = context.Request.Path,
                Extensions =
                {
                    ["code"] = response.Code,
                    ["traceId"] = context.TraceIdentifier
                }
            },
            cancellationToken);
        return true;
    }

    private static ErrorResponse Classify(Exception exception) => exception switch
    {
        UnauthorizedAccessException => new(
            StatusCodes.Status403Forbidden,
            "Access denied",
            "ACCESS_DENIED",
            "You do not have access to this resource."),
        KeyNotFoundException => new(
            StatusCodes.Status404NotFound,
            "Resource not found",
            "RESOURCE_NOT_FOUND",
            "The requested resource was not found."),
        ArgumentException => new(
            StatusCodes.Status400BadRequest,
            "Invalid request",
            "VALIDATION_FAILED",
            "One or more request values are invalid."),
        InvalidDataException => new(
            StatusCodes.Status422UnprocessableEntity,
            "Request could not be processed",
            "UNPROCESSABLE_REQUEST",
            "The request was valid but could not be safely processed."),
        TimeoutException => new(
            StatusCodes.Status503ServiceUnavailable,
            "Dependency unavailable",
            "DEPENDENCY_TIMEOUT",
            "A required service timed out. Try again later."),
        PostgresException postgres when postgres.SqlState is "53300" or "57P03" => new(
            StatusCodes.Status503ServiceUnavailable,
            "Database unavailable",
            "DATABASE_UNAVAILABLE",
            "The service is temporarily unavailable."),
        _ => new(
            StatusCodes.Status500InternalServerError,
            "The request could not be completed",
            "UNEXPECTED_ERROR",
            "An unexpected error occurred. Use the trace identifier when contacting support.")
    };

    private sealed record ErrorResponse(
        int Status,
        string Title,
        string Code,
        string Detail);
}
