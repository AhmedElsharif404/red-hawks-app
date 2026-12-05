using System.Security.Cryptography;
using System.Text;

namespace RedHawks.Domain.Rag;

public enum LayoutBlockKind
{
    Title,
    Heading,
    Paragraph,
    List,
    Table
}

public enum GroundingStatus
{
    Grounded,
    InsufficientEvidence,
    ConflictingEvidence,
    NotApplicable
}

public enum AcademicFactType
{
    Assignment,
    Exam,
    DueDate,
    GradingPolicy,
    OfficeHours
}

public sealed record DocumentLocator(
    Guid TenantId,
    Guid DocumentId,
    string Container,
    string BlobName,
    string ExpectedSha256Hex);

public sealed record LayoutBlock(
    int PageNumber,
    LayoutBlockKind Kind,
    string Text,
    string? Heading);

public sealed record ExtractedPage(
    int PageNumber,
    string Text,
    IReadOnlyList<LayoutBlock> Blocks,
    decimal? WidthPoints,
    decimal? HeightPoints);

public sealed record RagChunk(
    Guid Id,
    Guid TenantId,
    Guid CourseId,
    Guid DocumentId,
    Guid ExtractionRunId,
    int Ordinal,
    string ChunkType,
    int PageStart,
    int PageEnd,
    IReadOnlyList<string> HeadingPath,
    string Content,
    int TokenCount,
    string ContentSha256Hex,
    string SearchDocumentKey,
    IReadOnlyList<float>? Embedding = null)
{
    public RagChunk WithEmbedding(IReadOnlyList<float> embedding) => this with
    {
        Embedding = embedding
    };
}

public sealed record ExtractedAcademicFact(
    Guid Id,
    AcademicFactType Type,
    string NaturalKey,
    string ValueJson,
    decimal Confidence,
    int SourcePageStart,
    int SourcePageEnd,
    string SourceText);

public sealed record EvidenceChunk(
    string SearchDocumentKey,
    Guid DocumentId,
    int PageStart,
    int PageEnd,
    string Content,
    double Score,
    double? RerankerScore);

public sealed record AnswerCitation(
    string CitationId,
    string SearchDocumentKey,
    Guid DocumentId,
    int Page,
    string Label);

public sealed record GroundedAnswerDraft(
    string Answer,
    GroundingStatus GroundingStatus,
    IReadOnlyList<AnswerCitation> Citations,
    IReadOnlyList<string> UnsupportedClaims);

public sealed record VerifiedGroundedAnswer(
    string Answer,
    GroundingStatus GroundingStatus,
    IReadOnlyList<AnswerCitation> Citations,
    string PromptVersion,
    string ModelDeployment);

public static class RagIdentity
{
    public static Guid DeterministicChunkId(
        Guid tenantId,
        Guid documentId,
        Guid extractionRunId,
        int ordinal,
        string content)
    {
        var canonical = string.Create(
            System.Globalization.CultureInfo.InvariantCulture,
            $"{tenantId:N}:{documentId:N}:{extractionRunId:N}:{ordinal}:{content}");
        var hash = SHA256.HashData(Encoding.UTF8.GetBytes(canonical));
        hash[6] = (byte)((hash[6] & 0x0F) | 0x50);
        hash[8] = (byte)((hash[8] & 0x3F) | 0x80);
        return new Guid(hash.AsSpan(0, 16));
    }

    public static string Sha256Hex(string value) =>
        Convert.ToHexStringLower(SHA256.HashData(Encoding.UTF8.GetBytes(value)));

    public static string SearchKey(Guid value) =>
        Convert.ToBase64String(value.ToByteArray())
            .TrimEnd('=')
            .Replace('+', '-')
            .Replace('/', '_');
}
