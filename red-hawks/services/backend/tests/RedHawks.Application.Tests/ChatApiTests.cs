using System.Net;
using System.Net.Http.Json;
using System.Security.Claims;
using System.Text.Encodings.Web;
using System.Text.Json;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Mvc.Testing;
using Microsoft.AspNetCore.TestHost;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.DependencyInjection.Extensions;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using RedHawks.Application.Rag;
using RedHawks.Domain.Rag;

namespace RedHawks.Application.Tests;

public sealed class ChatApiTests
{
    private static readonly Guid TenantId = Guid.Parse("10000000-0000-0000-0000-000000000001");
    private static readonly Guid UserId = Guid.Parse("20000000-0000-0000-0000-000000000002");
    private static readonly Guid CourseId = Guid.Parse("30000000-0000-0000-0000-000000000003");
    private static readonly Guid SessionId = Guid.Parse("40000000-0000-0000-0000-000000000004");
    private static readonly Guid UserMessageId = Guid.Parse("50000000-0000-0000-0000-000000000005");
    private static readonly Guid AssistantMessageId = Guid.Parse("60000000-0000-0000-0000-000000000006");
    private static readonly Guid DocumentId = Guid.Parse("70000000-0000-0000-0000-000000000007");

    [Fact]
    public async Task CreateSession_UsesValidatedIdentityClaims()
    {
        await using var factory = new ChatApiFactory();
        using var client = factory.AuthenticatedClient();

        var response = await client.PostAsync(
            $"/api/v1/courses/{CourseId:D}/chat-sessions",
            null);

        Assert.Equal(HttpStatusCode.Created, response.StatusCode);
        Assert.Equal(TenantId, factory.Repository.LastTenantId);
        Assert.Equal(UserId, factory.Repository.LastUserId);
        Assert.Equal(CourseId, factory.Repository.LastCourseId);
        Assert.Equal("nosniff", response.Headers.GetValues("X-Content-Type-Options").Single());
        var json = await response.Content.ReadFromJsonAsync<JsonElement>();
        Assert.Equal(SessionId, json.GetProperty("id").GetGuid());
    }

    [Fact]
    public async Task SubmitQuestion_ReturnsAcceptedResourceAndLocation()
    {
        await using var factory = new ChatApiFactory();
        using var client = factory.AuthenticatedClient();
        var clientMessageId = Guid.NewGuid();

        var response = await client.PostAsJsonAsync(
            $"/api/v1/chat-sessions/{SessionId:D}/messages",
            new { text = "When is Exam 2?", clientMessageId });

        Assert.Equal(HttpStatusCode.Accepted, response.StatusCode);
        Assert.Equal(
            $"/api/v1/chat-sessions/{SessionId:D}/messages/{AssistantMessageId:D}/stream",
            response.Headers.Location?.OriginalString);
        Assert.Equal(clientMessageId, factory.Repository.LastClientMessageId);
        Assert.Equal("When is Exam 2?", factory.Repository.LastQuestion);
        var json = await response.Content.ReadFromJsonAsync<JsonElement>();
        Assert.Equal(AssistantMessageId, json.GetProperty("messageId").GetGuid());
    }

    [Fact]
    public async Task SubmitQuestion_RejectsEmptyPayloadBeforeRepository()
    {
        await using var factory = new ChatApiFactory();
        using var client = factory.AuthenticatedClient();

        var response = await client.PostAsJsonAsync(
            $"/api/v1/chat-sessions/{SessionId:D}/messages",
            new { text = "  ", clientMessageId = Guid.Empty });

        Assert.Equal(HttpStatusCode.BadRequest, response.StatusCode);
        Assert.Equal(0, factory.Repository.AcceptQuestionCalls);
        Assert.Equal("application/problem+json", response.Content.Headers.ContentType?.MediaType);
    }

    [Fact]
    public async Task StreamAnswer_ReplaysVerifiedAnswerCitationsAndDoneEvent()
    {
        await using var factory = new ChatApiFactory();
        factory.Repository.Answer = new ChatAnswerSnapshot(
            AssistantMessageId,
            "complete",
            "Exam 2 is October 20.",
            GroundingStatus.Grounded,
            [
                new AnswerCitation(
                    "citation-1",
                    "chunk-key",
                    DocumentId,
                    2,
                    "Syllabus page 2")
            ],
            null,
            null);
        using var client = factory.AuthenticatedClient();
        using var request = new HttpRequestMessage(
            HttpMethod.Get,
            $"/api/v1/chat-sessions/{SessionId:D}/messages/{AssistantMessageId:D}/stream");
        request.Headers.Accept.ParseAdd("text/event-stream");

        var response = await client.SendAsync(request);
        var body = await response.Content.ReadAsStringAsync();

        Assert.Equal(HttpStatusCode.OK, response.StatusCode);
        Assert.Equal("text/event-stream", response.Content.Headers.ContentType?.MediaType);
        Assert.Contains("event: delta", body, StringComparison.Ordinal);
        Assert.Contains("Exam 2 is October 20.", body, StringComparison.Ordinal);
        Assert.Contains("event: citation", body, StringComparison.Ordinal);
        Assert.Contains("Syllabus page 2", body, StringComparison.Ordinal);
        Assert.Contains("event: done", body, StringComparison.Ordinal);
        Assert.Contains("\"groundingStatus\":\"grounded\"", body, StringComparison.Ordinal);
    }

    [Fact]
    public async Task Endpoints_RequireAuthenticationAndScope()
    {
        await using var factory = new ChatApiFactory();
        using var anonymous = factory.CreateClient(new WebApplicationFactoryClientOptions
        {
            BaseAddress = new Uri("https://localhost"),
            AllowAutoRedirect = false
        });
        using var noScope = factory.AuthenticatedClient("no-scope");

        var anonymousResponse = await anonymous.PostAsync(
            $"/api/v1/courses/{CourseId:D}/chat-sessions",
            null);
        var noScopeResponse = await noScope.PostAsync(
            $"/api/v1/courses/{CourseId:D}/chat-sessions",
            null);

        Assert.Equal(HttpStatusCode.Unauthorized, anonymousResponse.StatusCode);
        Assert.Equal(HttpStatusCode.Forbidden, noScopeResponse.StatusCode);
    }

    private sealed class ChatApiFactory : WebApplicationFactory<Program>
    {
        public FakeChatRepository Repository { get; } = new();

        public HttpClient AuthenticatedClient(string identity = "valid")
        {
            var client = CreateClient(new WebApplicationFactoryClientOptions
            {
                BaseAddress = new Uri("https://localhost"),
                AllowAutoRedirect = false
            });
            client.DefaultRequestHeaders.Add("X-Test-Identity", identity);
            return client;
        }

        protected override void ConfigureWebHost(IWebHostBuilder builder)
        {
            builder.UseEnvironment("Testing");
            foreach (var (key, value) in Settings())
            {
                builder.UseSetting(key, value);
            }

            builder.ConfigureTestServices(services =>
            {
                services.RemoveAll<IChatRepository>();
                services.AddSingleton<IChatRepository>(Repository);
                services.AddAuthentication(options =>
                    {
                        options.DefaultAuthenticateScheme = TestAuthHandler.AuthenticationScheme;
                        options.DefaultChallengeScheme = TestAuthHandler.AuthenticationScheme;
                        options.DefaultForbidScheme = TestAuthHandler.AuthenticationScheme;
                    })
                    .AddScheme<AuthenticationSchemeOptions, TestAuthHandler>(
                        TestAuthHandler.AuthenticationScheme,
                        _ => { });
            });
        }

        private static Dictionary<string, string?> Settings() => new()
        {
            ["ConnectionStrings:Postgres"] =
                "Host=127.0.0.1;Database=redhawks_test;Username=redhawks_test;Timeout=1",
            ["AllowedHosts"] = "*",
            ["Identity:Authority"] = "https://login.microsoftonline.com/test/v2.0",
            ["Identity:Audience"] = "api://redhawks-test",
            ["Identity:TenantIdClaim"] = "rh_tenant_id",
            ["Identity:UserIdClaim"] = "rh_user_id",
            ["Identity:RequiredScope"] = "redhawks.access",
            ["AzureAi:OpenAiEndpoint"] = "https://openai.example.invalid",
            ["AzureAi:ChatDeployment"] = "test-chat",
            ["AzureAi:EmbeddingDeployment"] = "test-embedding",
            ["AzureAi:EmbeddingDimensions"] = "1536",
            ["AzureAi:DocumentIntelligenceEndpoint"] = "https://document.example.invalid",
            ["AzureAi:SearchEndpoint"] = "https://search.example.invalid",
            ["AzureAi:SearchIndexName"] = "syllabus-test",
            ["AzureAi:SearchSemanticConfiguration"] = "syllabus-semantic",
            ["AzureAi:BlobServiceEndpoint"] = "https://blob.example.invalid",
            ["Rag:TargetChunkTokens"] = "800",
            ["Rag:MaximumChunkTokens"] = "1000",
            ["Rag:OverlapTokens"] = "120",
            ["Rag:EmbeddingBatchSize"] = "16",
            ["Rag:SearchCandidateCount"] = "50",
            ["Rag:SearchResultCount"] = "12",
            ["Rag:EvidenceTokenBudget"] = "6000",
            ["Rag:MinimumRerankerScore"] = "1.5"
        };
    }

    private sealed class TestAuthHandler(
        IOptionsMonitor<AuthenticationSchemeOptions> options,
        ILoggerFactory logger,
        UrlEncoder encoder) : AuthenticationHandler<AuthenticationSchemeOptions>(
            options,
            logger,
            encoder)
    {
        public const string AuthenticationScheme = "Test";

        protected override Task<AuthenticateResult> HandleAuthenticateAsync()
        {
            if (!Request.Headers.TryGetValue("X-Test-Identity", out var value))
            {
                return Task.FromResult(AuthenticateResult.NoResult());
            }

            var claims = new List<Claim>
            {
                new("rh_tenant_id", TenantId.ToString("D")),
                new("rh_user_id", UserId.ToString("D")),
                new("name", "Test Student")
            };
            if (!string.Equals(value, "no-scope", StringComparison.Ordinal))
            {
                claims.Add(new Claim("scp", "redhawks.access"));
            }

            var principal = new ClaimsPrincipal(
                new ClaimsIdentity(claims, AuthenticationScheme, "name", "roles"));
            return Task.FromResult(AuthenticateResult.Success(
                new AuthenticationTicket(principal, AuthenticationScheme)));
        }
    }

    private sealed class FakeChatRepository : IChatRepository
    {
        public int AcceptQuestionCalls { get; private set; }
        public Guid LastTenantId { get; private set; }
        public Guid LastUserId { get; private set; }
        public Guid LastCourseId { get; private set; }
        public Guid LastClientMessageId { get; private set; }
        public string? LastQuestion { get; private set; }
        public ChatAnswerSnapshot Answer { get; set; } = new(
            AssistantMessageId,
            "pending",
            "Preparing a grounded answer.",
            null,
            [],
            null,
            null);

        public Task<ChatSessionResult> CreateSessionAsync(
            Guid tenantId,
            Guid userId,
            Guid courseId,
            CancellationToken cancellationToken)
        {
            LastTenantId = tenantId;
            LastUserId = userId;
            LastCourseId = courseId;
            return Task.FromResult(new ChatSessionResult(
                SessionId,
                courseId,
                null,
                DateTimeOffset.Parse("2026-12-05T12:00:00Z")));
        }

        public Task<AcceptedQuestionResult> AcceptQuestionAsync(
            Guid tenantId,
            Guid userId,
            Guid sessionId,
            Guid clientMessageId,
            string question,
            string? correlationId,
            CancellationToken cancellationToken)
        {
            AcceptQuestionCalls++;
            LastTenantId = tenantId;
            LastUserId = userId;
            LastClientMessageId = clientMessageId;
            LastQuestion = question;
            return Task.FromResult(new AcceptedQuestionResult(
                UserMessageId,
                AssistantMessageId,
                false));
        }

        public Task<ChatAnswerSnapshot> GetAnswerAsync(
            Guid tenantId,
            Guid userId,
            Guid sessionId,
            Guid assistantMessageId,
            CancellationToken cancellationToken)
        {
            LastTenantId = tenantId;
            LastUserId = userId;
            return Task.FromResult(Answer);
        }
    }
}
