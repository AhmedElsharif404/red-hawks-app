using RedHawks.Application.Rag;
using RedHawks.Domain.Rag;

namespace RedHawks.Application.Tests;

public sealed class SyllabusQuestionServiceTests
{
    private static readonly Guid TenantId = Guid.Parse("10000000-0000-0000-0000-000000000001");
    private static readonly Guid UserId = Guid.Parse("20000000-0000-0000-0000-000000000002");
    private static readonly Guid CourseId = Guid.Parse("30000000-0000-0000-0000-000000000003");
    private static readonly Guid SessionId = Guid.Parse("40000000-0000-0000-0000-000000000004");
    private static readonly Guid UserMessageId = Guid.Parse("50000000-0000-0000-0000-000000000005");
    private static readonly Guid AssistantMessageId = Guid.Parse("60000000-0000-0000-0000-000000000006");
    private static readonly Guid DocumentId = Guid.Parse("70000000-0000-0000-0000-000000000007");

    [Fact]
    public async Task AskAsync_RefusesWithoutApprovedSyllabus_AndDoesNotCallModel()
    {
        var fixture = new Fixture { ApprovedDocumentId = null };

        var result = await fixture.Service.AskAsync(Command(), CancellationToken.None);

        Assert.Equal(GroundingStatus.InsufficientEvidence, result.GroundingStatus);
        Assert.Empty(result.Citations);
        Assert.Equal(0, fixture.Embedding.CallCount);
        Assert.Equal(0, fixture.Search.CallCount);
        Assert.Equal(0, fixture.Generator.CallCount);
        Assert.NotNull(fixture.Repository.SavedAudit);
        Assert.Null(fixture.Repository.SavedAudit!.DocumentId);
        Assert.Equal(0, fixture.Repository.SavedAudit.CandidateCount);
    }

    [Fact]
    public async Task AskAsync_RefusesWeakEvidence_BeforeGeneration()
    {
        var fixture = new Fixture
        {
            SearchResults = [Evidence("weak", 1.0, null)]
        };

        var result = await fixture.Service.AskAsync(Command(), CancellationToken.None);

        Assert.Equal(GroundingStatus.InsufficientEvidence, result.GroundingStatus);
        Assert.Equal(0, fixture.Generator.CallCount);
        Assert.Equal(1, fixture.Repository.SavedAudit!.CandidateCount);
        Assert.Empty(fixture.Repository.SavedAudit.SelectedEvidence);
    }

    [Fact]
    public async Task AskAsync_RejectsCitationNotPresentInAuthorizedEvidence()
    {
        var fixture = new Fixture
        {
            SearchResults = [Evidence("authorized", 0.8, 3.0)]
        };
        fixture.Generator.Draft = new GroundedAnswerDraft(
            "Exam 2 is October 20.",
            GroundingStatus.Grounded,
            [new AnswerCitation("citation-1", "forged", DocumentId, 2, "Page 2")],
            []);

        var result = await fixture.Service.AskAsync(Command(), CancellationToken.None);

        Assert.Equal(GroundingStatus.InsufficientEvidence, result.GroundingStatus);
        Assert.Empty(result.Citations);
        Assert.Contains("could not be verified", result.Answer, StringComparison.OrdinalIgnoreCase);
    }

    [Fact]
    public async Task AskAsync_PersistsGroundedAnswerAndTenantScopedRetrievalAudit()
    {
        var evidence = Evidence("authorized", 0.8, 3.2);
        var fixture = new Fixture { SearchResults = [evidence] };
        fixture.Generator.Draft = new GroundedAnswerDraft(
            "Exam 2 is October 20.",
            GroundingStatus.Grounded,
            [new AnswerCitation("citation-1", evidence.SearchDocumentKey, DocumentId, 2, "Page 2")],
            []);

        var result = await fixture.Service.AskAsync(Command(), CancellationToken.None);

        Assert.Equal(GroundingStatus.Grounded, result.GroundingStatus);
        Assert.Single(result.Citations);
        Assert.Equal(TenantId, fixture.Authorizer.TenantId);
        Assert.Equal(UserId, fixture.Authorizer.UserId);
        Assert.Equal(TenantId, fixture.Search.Request!.TenantId);
        Assert.Equal(CourseId, fixture.Search.Request.CourseId);
        Assert.Equal(DocumentId, fixture.Search.Request.DocumentId);
        Assert.Equal(DocumentId, fixture.Repository.SavedAudit!.DocumentId);
        Assert.Single(fixture.Repository.SavedAudit.SelectedEvidence);
        Assert.Equal(AssistantMessageId, fixture.Repository.SavedCommand!.AssistantMessageId);
    }

    [Fact]
    public async Task AskAsync_RejectsControlCharactersBeforeAuthorization()
    {
        var fixture = new Fixture();
        var command = Command() with { Question = "When is Exam 2?\u0001" };

        await Assert.ThrowsAsync<ArgumentException>(() =>
            fixture.Service.AskAsync(command, CancellationToken.None));

        Assert.Equal(0, fixture.Authorizer.CallCount);
    }

    private static AskSyllabusCommand Command() => new(
        TenantId,
        UserId,
        CourseId,
        SessionId,
        UserMessageId,
        AssistantMessageId,
        "When is Exam 2?");

    private static EvidenceChunk Evidence(
        string key,
        double score,
        double? rerankerScore) => new(
        key,
        DocumentId,
        2,
        2,
        "Exam 2 will be held on October 20.",
        score,
        rerankerScore);

    private sealed class Fixture
    {
        public Fixture()
        {
            Repository = new FakeRepository { ApprovedDocumentId = DocumentId };
            Authorizer = new FakeAuthorizer();
            Embedding = new FakeEmbedding();
            Search = new FakeSearch();
            Generator = new FakeGenerator();
            Service = new SyllabusQuestionService(
                Authorizer,
                Repository,
                Embedding,
                Search,
                Generator,
                new WordTokenCounter(),
                new RagOptions());
        }

        public SyllabusQuestionService Service { get; }
        public FakeRepository Repository { get; }
        public FakeAuthorizer Authorizer { get; }
        public FakeEmbedding Embedding { get; }
        public FakeSearch Search { get; }
        public FakeGenerator Generator { get; }

        public Guid? ApprovedDocumentId
        {
            set => Repository.ApprovedDocumentId = value;
        }

        public IReadOnlyList<EvidenceChunk> SearchResults
        {
            set => Search.Results = value;
        }
    }

    private sealed class FakeAuthorizer : ICourseAccessAuthorizer
    {
        public int CallCount { get; private set; }
        public Guid TenantId { get; private set; }
        public Guid UserId { get; private set; }

        public Task EnsureStudentCanReadAsync(
            Guid tenantId,
            Guid userId,
            Guid courseId,
            Guid sessionId,
            CancellationToken cancellationToken)
        {
            CallCount++;
            TenantId = tenantId;
            UserId = userId;
            return Task.CompletedTask;
        }
    }

    private sealed class FakeEmbedding : IEmbeddingService
    {
        public int CallCount { get; private set; }

        public Task<IReadOnlyList<IReadOnlyList<float>>> EmbedAsync(
            IReadOnlyList<string> inputs,
            CancellationToken cancellationToken)
        {
            CallCount++;
            IReadOnlyList<IReadOnlyList<float>> output = [[0.1f, 0.2f, 0.3f]];
            return Task.FromResult(output);
        }
    }

    private sealed class FakeSearch : IRagSearchIndex
    {
        public int CallCount { get; private set; }
        public RagSearchRequest? Request { get; private set; }
        public IReadOnlyList<EvidenceChunk> Results { get; set; } = [];

        public Task ReplaceDocumentAsync(
            Guid tenantId,
            Guid courseId,
            Guid documentId,
            IReadOnlyList<RagChunk> chunks,
            CancellationToken cancellationToken) => throw new NotSupportedException();

        public Task<IReadOnlyList<EvidenceChunk>> SearchAsync(
            RagSearchRequest request,
            CancellationToken cancellationToken)
        {
            CallCount++;
            Request = request;
            return Task.FromResult(Results);
        }
    }

    private sealed class FakeGenerator : IAnswerGenerator
    {
        public string DeploymentName => "test-chat";
        public int CallCount { get; private set; }
        public GroundedAnswerDraft Draft { get; set; } = new(
            "Insufficient evidence.",
            GroundingStatus.InsufficientEvidence,
            [],
            []);

        public Task<GroundedAnswerDraft> GenerateAsync(
            AnswerGenerationRequest request,
            CancellationToken cancellationToken)
        {
            CallCount++;
            return Task.FromResult(Draft);
        }
    }

    private sealed class FakeRepository : IRagRepository
    {
        public Guid? ApprovedDocumentId { get; set; }
        public AskSyllabusCommand? SavedCommand { get; private set; }
        public VerifiedGroundedAnswer? SavedAnswer { get; private set; }
        public RagRetrievalAudit? SavedAudit { get; private set; }

        public Task<Guid?> GetApprovedSyllabusDocumentIdAsync(
            Guid tenantId,
            Guid courseId,
            CancellationToken cancellationToken) => Task.FromResult(ApprovedDocumentId);

        public Task SaveAnswerAsync(
            AskSyllabusCommand command,
            VerifiedGroundedAnswer answer,
            RagRetrievalAudit retrievalAudit,
            CancellationToken cancellationToken)
        {
            SavedCommand = command;
            SavedAnswer = answer;
            SavedAudit = retrievalAudit;
            return Task.CompletedTask;
        }

        public Task<RagIngestionContext> GetIngestionContextAsync(
            Guid tenantId,
            Guid extractionRunId,
            CancellationToken cancellationToken) => throw new NotSupportedException();

        public Task UpdateIngestionProgressAsync(
            Guid tenantId,
            Guid extractionRunId,
            string state,
            decimal progressPercent,
            CancellationToken cancellationToken) => throw new NotSupportedException();

        public Task SaveExtractionAsync(
            RagIngestionContext context,
            IReadOnlyList<ExtractedPage> pages,
            IReadOnlyList<RagChunk> chunks,
            IReadOnlyList<ExtractedAcademicFact> facts,
            CancellationToken cancellationToken) => throw new NotSupportedException();

        public Task MarkIngestionFailedAsync(
            Guid tenantId,
            Guid extractionRunId,
            string failureCode,
            string safeDetail,
            CancellationToken cancellationToken) => throw new NotSupportedException();
    }

    private sealed class WordTokenCounter : ITokenCounter
    {
        public int Count(string text) => text.Split(
            (char[]?)null,
            StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries).Length;
    }
}
