using System.Text.Json;

namespace RedHawks.Application.Tests;

public sealed class SearchIndexContractTests
{
    [Fact]
    public void SearchIndex_ContainsRequiredSecurityAndRetrievalFields()
    {
        using var stream = typeof(SearchIndexContractTests).Assembly.GetManifestResourceStream(
            "RedHawks.Search.syllabus-chunks.index.json");
        Assert.NotNull(stream);
        using var document = JsonDocument.Parse(stream);
        var root = document.RootElement;
        var fields = root.GetProperty("fields")
            .EnumerateArray()
            .ToDictionary(
                field => field.GetProperty("name").GetString()!,
                StringComparer.Ordinal);

        foreach (var required in new[]
        {
            "id", "tenantId", "courseId", "documentId", "chunkId",
            "pageStart", "pageEnd", "title", "headingPath", "content",
            "contentVector", "isActive"
        })
        {
            Assert.Contains(required, fields.Keys);
        }

        Assert.True(fields["id"].GetProperty("key").GetBoolean());
        Assert.True(fields["tenantId"].GetProperty("filterable").GetBoolean());
        Assert.True(fields["courseId"].GetProperty("filterable").GetBoolean());
        Assert.True(fields["documentId"].GetProperty("filterable").GetBoolean());
        Assert.True(fields["isActive"].GetProperty("filterable").GetBoolean());
        Assert.Equal(1536, fields["contentVector"].GetProperty("dimensions").GetInt32());
        Assert.False(fields["contentVector"].GetProperty("retrievable").GetBoolean());
        Assert.False(fields["contentVector"].GetProperty("stored").GetBoolean());
        Assert.Equal(
            "syllabus-hnsw-profile",
            fields["contentVector"].GetProperty("vectorSearchProfile").GetString());
    }

    [Fact]
    public void SearchIndex_UsesCosineHnswAndSemanticContentConfiguration()
    {
        using var stream = typeof(SearchIndexContractTests).Assembly.GetManifestResourceStream(
            "RedHawks.Search.syllabus-chunks.index.json");
        Assert.NotNull(stream);
        using var document = JsonDocument.Parse(stream);
        var root = document.RootElement;
        var algorithm = root.GetProperty("vectorSearch")
            .GetProperty("algorithms")[0];
        var semantic = root.GetProperty("semantic");

        Assert.Equal("hnsw", algorithm.GetProperty("kind").GetString());
        Assert.Equal(
            "cosine",
            algorithm.GetProperty("hnswParameters").GetProperty("metric").GetString());
        Assert.Equal(
            "syllabus-semantic",
            semantic.GetProperty("defaultConfiguration").GetString());
        Assert.Equal(
            "content",
            semantic.GetProperty("configurations")[0]
                .GetProperty("prioritizedFields")
                .GetProperty("prioritizedContentFields")[0]
                .GetProperty("fieldName")
                .GetString());
    }
}
