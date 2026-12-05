using RedHawks.Domain.Rag;

namespace RedHawks.Application.Rag;

public sealed record RagIngestionContext(
    Guid TenantId,
    Guid CourseId,
    Guid DocumentId,
    Guid ExtractionRunId,
    DocumentLocator Locator);

public sealed record AskSyllabusCommand(
    Guid TenantId,
    Guid UserId,
    Guid CourseId,
    Guid SessionId,
    Guid UserMessageId,
    Guid AssistantMessageId,
    string Question);

public sealed record RagSearchRequest(
    Guid TenantId,
    Guid CourseId,
    Guid DocumentId,
    string QueryText,
    IReadOnlyList<float> QueryVector,
    int CandidateCount,
    int ResultCount);

public sealed record FactExtractionRequest(
    Guid TenantId,
    Guid CourseId,
    Guid DocumentId,
    IReadOnlyList<ExtractedPage> Pages);

public sealed record AnswerGenerationRequest(
    string Question,
    string Evidence,
    IReadOnlyList<EvidenceChunk> EvidenceChunks);

public sealed record RagRetrievalAudit(
    string Question,
    Guid? DocumentId,
    int CandidateCount,
    IReadOnlyList<EvidenceChunk> SelectedEvidence,
    int RetrievalLatencyMilliseconds,
    string QueryRewriteVersion = "none-v1");

public sealed record ChatSessionResult(
    Guid Id,
    Guid CourseId,
    string? Title,
    DateTimeOffset CreatedAt);

public sealed record AcceptedQuestionResult(
    Guid UserMessageId,
    Guid AssistantMessageId,
    bool IsReplay);

public sealed record ChatAnswerSnapshot(
    Guid MessageId,
    string Status,
    string Content,
    GroundingStatus? GroundingStatus,
    IReadOnlyList<AnswerCitation> Citations,
    string? FailureCode,
    string? FailureDetailSafe);

public interface IMalwareScanGate
{
    Task EnsureCleanAsync(DocumentLocator locator, CancellationToken cancellationToken);
}

public interface IDocumentSource
{
    Task<Stream> OpenReadAsync(DocumentLocator locator, CancellationToken cancellationToken);
}

public interface IDocumentLayoutExtractor
{
    Task<IReadOnlyList<ExtractedPage>> ExtractAsync(
        Stream pdf,
        CancellationToken cancellationToken);
}

public interface ITokenCounter
{
    int Count(string text);
}

public interface IEmbeddingService
{
    Task<IReadOnlyList<IReadOnlyList<float>>> EmbedAsync(
        IReadOnlyList<string> inputs,
        CancellationToken cancellationToken);
}

public interface IRagSearchIndex
{
    Task ReplaceDocumentAsync(
        Guid tenantId,
        Guid courseId,
        Guid documentId,
        IReadOnlyList<RagChunk> chunks,
        CancellationToken cancellationToken);

    Task<IReadOnlyList<EvidenceChunk>> SearchAsync(
        RagSearchRequest request,
        CancellationToken cancellationToken);
}

public interface IAcademicFactExtractor
{
    Task<IReadOnlyList<ExtractedAcademicFact>> ExtractAsync(
        FactExtractionRequest request,
        CancellationToken cancellationToken);
}

public interface IAnswerGenerator
{
    string DeploymentName { get; }

    Task<GroundedAnswerDraft> GenerateAsync(
        AnswerGenerationRequest request,
        CancellationToken cancellationToken);
}

public interface IRagRepository
{
    Task<RagIngestionContext> GetIngestionContextAsync(
        Guid tenantId,
        Guid extractionRunId,
        CancellationToken cancellationToken);

    Task UpdateIngestionProgressAsync(
        Guid tenantId,
        Guid extractionRunId,
        string state,
        decimal progressPercent,
        CancellationToken cancellationToken);

    Task SaveExtractionAsync(
        RagIngestionContext context,
        IReadOnlyList<ExtractedPage> pages,
        IReadOnlyList<RagChunk> chunks,
        IReadOnlyList<ExtractedAcademicFact> facts,
        CancellationToken cancellationToken);

    Task MarkIngestionFailedAsync(
        Guid tenantId,
        Guid extractionRunId,
        string failureCode,
        string safeDetail,
        CancellationToken cancellationToken);

    Task<Guid?> GetApprovedSyllabusDocumentIdAsync(
        Guid tenantId,
        Guid courseId,
        CancellationToken cancellationToken);

    Task SaveAnswerAsync(
        AskSyllabusCommand command,
        VerifiedGroundedAnswer answer,
        RagRetrievalAudit retrievalAudit,
        CancellationToken cancellationToken);
}

public interface IChatRepository
{
    Task<ChatSessionResult> CreateSessionAsync(
        Guid tenantId,
        Guid userId,
        Guid courseId,
        CancellationToken cancellationToken);

    Task<AcceptedQuestionResult> AcceptQuestionAsync(
        Guid tenantId,
        Guid userId,
        Guid sessionId,
        Guid clientMessageId,
        string question,
        string? correlationId,
        CancellationToken cancellationToken);

    Task<ChatAnswerSnapshot> GetAnswerAsync(
        Guid tenantId,
        Guid userId,
        Guid sessionId,
        Guid assistantMessageId,
        CancellationToken cancellationToken);
}

public interface ICourseAccessAuthorizer
{
    Task EnsureStudentCanReadAsync(
        Guid tenantId,
        Guid userId,
        Guid courseId,
        Guid sessionId,
        CancellationToken cancellationToken);
}
