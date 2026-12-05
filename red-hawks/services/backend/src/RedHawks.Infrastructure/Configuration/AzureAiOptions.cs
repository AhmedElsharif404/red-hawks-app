namespace RedHawks.Infrastructure.Configuration;

public sealed class AzureAiOptions
{
    public const string SectionName = "AzureAi";

    public required string OpenAiEndpoint { get; init; }
    public required string ChatDeployment { get; init; }
    public required string EmbeddingDeployment { get; init; }
    public int EmbeddingDimensions { get; init; } = 1_536;
    public required string DocumentIntelligenceEndpoint { get; init; }
    public required string SearchEndpoint { get; init; }
    public required string SearchIndexName { get; init; }
    public string SearchSemanticConfiguration { get; init; } = "syllabus-semantic";
    public required string BlobServiceEndpoint { get; init; }
    public string MalwareTagName { get; init; } = "Malware Scanning scan result";
    public string CleanMalwareTagValue { get; init; } = "No threats found";

    public void Validate()
    {
        ValidateHttps(OpenAiEndpoint, nameof(OpenAiEndpoint));
        ValidateHttps(DocumentIntelligenceEndpoint, nameof(DocumentIntelligenceEndpoint));
        ValidateHttps(SearchEndpoint, nameof(SearchEndpoint));
        ValidateHttps(BlobServiceEndpoint, nameof(BlobServiceEndpoint));
        if (string.IsNullOrWhiteSpace(ChatDeployment) ||
            string.IsNullOrWhiteSpace(EmbeddingDeployment) ||
            string.IsNullOrWhiteSpace(SearchIndexName))
        {
            throw new InvalidOperationException("Azure AI deployment and index names are required.");
        }

        if (EmbeddingDimensions is < 256 or > 3_072)
        {
            throw new InvalidOperationException("AzureAi:EmbeddingDimensions must be between 256 and 3072.");
        }
    }

    private static void ValidateHttps(string value, string name)
    {
        if (!Uri.TryCreate(value, UriKind.Absolute, out var uri) || uri.Scheme != Uri.UriSchemeHttps)
        {
            throw new InvalidOperationException($"AzureAi:{name} must be an absolute HTTPS URI.");
        }
    }
}
