using Azure.Search.Documents;
using Azure.Search.Documents.Models;
using RedHawks.Application.Rag;
using RedHawks.Domain.Rag;
using RedHawks.Infrastructure.Configuration;

namespace RedHawks.Infrastructure.Rag;

public sealed class AzureAiSearchIndex(
    SearchClient searchClient,
    AzureAiOptions options) : IRagSearchIndex
{
    public async Task ReplaceDocumentAsync(
        Guid tenantId,
        Guid courseId,
        Guid documentId,
        IReadOnlyList<RagChunk> chunks,
        CancellationToken cancellationToken)
    {
        var filter = ScopeFilter(tenantId, courseId, documentId);
        var existingKeys = new List<string>();
        var existing = await searchClient.SearchAsync<SearchDocument>(
            "*",
            new SearchOptions
            {
                Filter = filter,
                Size = 1_000,
                Select = { "id" }
            },
            cancellationToken);
        await foreach (var result in existing.Value.GetResultsAsync())
        {
            existingKeys.Add(result.Document.GetString("id"));
        }

        foreach (var batch in existingKeys.Chunk(1_000))
        {
            await searchClient.IndexDocumentsAsync(
                IndexDocumentsBatch.Delete("id", batch),
                new IndexDocumentsOptions { ThrowOnAnyError = true },
                cancellationToken);
        }

        foreach (var batch in chunks.Chunk(500))
        {
            var documents = batch.Select(chunk => new SearchDocument
            {
                ["id"] = chunk.SearchDocumentKey,
                ["tenantId"] = chunk.TenantId.ToString("D"),
                ["courseId"] = chunk.CourseId.ToString("D"),
                ["documentId"] = chunk.DocumentId.ToString("D"),
                ["chunkId"] = chunk.Id.ToString("D"),
                ["pageStart"] = chunk.PageStart,
                ["pageEnd"] = chunk.PageEnd,
                ["title"] = chunk.HeadingPath.LastOrDefault() ??
                    $"Syllabus pages {chunk.PageStart}-{chunk.PageEnd}",
                ["headingPath"] = chunk.HeadingPath,
                ["content"] = chunk.Content,
                ["contentVector"] = chunk.Embedding ??
                    throw new InvalidDataException("A chunk is missing its embedding."),
                ["isActive"] = true
            });
            await searchClient.IndexDocumentsAsync(
                IndexDocumentsBatch.MergeOrUpload(documents),
                new IndexDocumentsOptions { ThrowOnAnyError = true },
                cancellationToken);
        }
    }

    public async Task<IReadOnlyList<EvidenceChunk>> SearchAsync(
        RagSearchRequest request,
        CancellationToken cancellationToken)
    {
        var vectorQuery = new VectorizedQuery(request.QueryVector.ToArray())
        {
            KNearestNeighborsCount = request.CandidateCount
        };
        vectorQuery.Fields.Add("contentVector");

        var searchOptions = new SearchOptions
        {
            Filter = ScopeFilter(request.TenantId, request.CourseId, request.DocumentId) +
                " and isActive eq true",
            Size = request.ResultCount,
            QueryType = SearchQueryType.Semantic,
            SemanticSearch = new SemanticSearchOptions
            {
                SemanticConfigurationName = options.SearchSemanticConfiguration
            },
            VectorSearch = new VectorSearchOptions()
        };
        searchOptions.VectorSearch.Queries.Add(vectorQuery);
        foreach (var field in new[]
        {
            "id", "documentId", "pageStart", "pageEnd", "content"
        })
        {
            searchOptions.Select.Add(field);
        }

        var response = await searchClient.SearchAsync<SearchDocument>(
            request.QueryText,
            searchOptions,
            cancellationToken);
        var output = new List<EvidenceChunk>();
        await foreach (var result in response.Value.GetResultsAsync())
        {
            output.Add(new EvidenceChunk(
                result.Document.GetString("id"),
                Guid.Parse(result.Document.GetString("documentId")),
                result.Document.GetInt32("pageStart") ??
                    throw new InvalidDataException("Search result is missing pageStart."),
                result.Document.GetInt32("pageEnd") ??
                    throw new InvalidDataException("Search result is missing pageEnd."),
                result.Document.GetString("content"),
                result.Score ?? 0,
                result.SemanticSearch?.RerankerScore));
        }

        return output;
    }

    private static string ScopeFilter(Guid tenantId, Guid courseId, Guid documentId) =>
        $"tenantId eq '{tenantId:D}' and courseId eq '{courseId:D}' and documentId eq '{documentId:D}'";
}
