namespace RedHawks.Application.Rag;

public sealed class RagOptions
{
    public const string SectionName = "Rag";

    public int TargetChunkTokens { get; init; } = 800;
    public int MaximumChunkTokens { get; init; } = 1_000;
    public int OverlapTokens { get; init; } = 120;
    public int EmbeddingBatchSize { get; init; } = 16;
    public int SearchCandidateCount { get; init; } = 50;
    public int SearchResultCount { get; init; } = 12;
    public int EvidenceTokenBudget { get; init; } = 6_000;
    public double MinimumRerankerScore { get; init; } = 1.5;

    public void Validate()
    {
        if (TargetChunkTokens is < 256 or > 1_500)
        {
            throw new InvalidOperationException("Rag:TargetChunkTokens must be between 256 and 1500.");
        }

        if (MaximumChunkTokens < TargetChunkTokens || MaximumChunkTokens > 2_000)
        {
            throw new InvalidOperationException("Rag:MaximumChunkTokens must be between the target and 2000.");
        }

        if (OverlapTokens is < 0 or > 300 || OverlapTokens >= TargetChunkTokens)
        {
            throw new InvalidOperationException("Rag:OverlapTokens must be smaller than the target and no more than 300.");
        }

        if (SearchResultCount is < 3 or > 20 || SearchCandidateCount < SearchResultCount)
        {
            throw new InvalidOperationException("Rag search candidate/result counts are invalid.");
        }

        if (SearchCandidateCount > 1_000 || EmbeddingBatchSize is < 1 or > 64)
        {
            throw new InvalidOperationException("Rag search candidate count or embedding batch size is invalid.");
        }

        if (EvidenceTokenBudget is < 1_500 or > 12_000)
        {
            throw new InvalidOperationException("Rag:EvidenceTokenBudget must be between 1500 and 12000.");
        }

        if (MinimumRerankerScore is < 0 or > 4)
        {
            throw new InvalidOperationException("Rag:MinimumRerankerScore must be between 0 and 4.");
        }
    }
}
