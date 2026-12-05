using RedHawks.Application.Rag;
using RedHawks.Domain.Rag;

namespace RedHawks.Application.Tests;

public sealed class SemanticChunkerTests
{
    private static readonly Guid TenantId = Guid.Parse("10000000-0000-0000-0000-000000000001");
    private static readonly Guid CourseId = Guid.Parse("20000000-0000-0000-0000-000000000002");
    private static readonly Guid DocumentId = Guid.Parse("30000000-0000-0000-0000-000000000003");
    private static readonly Guid RunId = Guid.Parse("40000000-0000-0000-0000-000000000004");

    [Fact]
    public void Chunk_IsDeterministic_AndFlushesAtSectionBoundaries()
    {
        var chunker = CreateChunker();
        var page = new ExtractedPage(
            1,
            "syllabus",
            [
                new LayoutBlock(1, LayoutBlockKind.Heading, "Assignments", "Assignments"),
                Paragraph(1, "a1", 60),
                Paragraph(1, "a2", 60),
                Paragraph(1, "a3", 60),
                Paragraph(1, "a4", 60),
                new LayoutBlock(2, LayoutBlockKind.Heading, "Exams", "Exams"),
                Paragraph(2, "e1", 60),
                Paragraph(2, "e2", 60),
                Paragraph(2, "e3", 60)
            ],
            null,
            null);

        var first = chunker.Chunk(TenantId, CourseId, DocumentId, RunId, [page]);
        var second = chunker.Chunk(TenantId, CourseId, DocumentId, RunId, [page]);

        Assert.Equal(2, first.Count);
        Assert.Equal(first.Select(chunk => chunk.Id), second.Select(chunk => chunk.Id));
        Assert.Equal(first.Select(chunk => chunk.ContentSha256Hex), second.Select(chunk => chunk.ContentSha256Hex));
        Assert.Equal(["Assignments"], first[0].HeadingPath);
        Assert.Equal(["Exams"], first[1].HeadingPath);
        Assert.DoesNotContain("e1-", first[0].Content, StringComparison.Ordinal);
        Assert.DoesNotContain("a1-", first[1].Content, StringComparison.Ordinal);
        Assert.All(first, chunk => Assert.InRange(chunk.TokenCount, 1, 300));
    }

    [Fact]
    public void Chunk_SplitsAPathologicalLongSentence_BelowMaximum()
    {
        var chunker = CreateChunker();
        var longSentence = Words("long", 700);
        var page = new ExtractedPage(
            7,
            longSentence,
            [new LayoutBlock(7, LayoutBlockKind.Paragraph, longSentence, null)],
            null,
            null);

        var chunks = chunker.Chunk(TenantId, CourseId, DocumentId, RunId, [page]);

        Assert.True(chunks.Count >= 3);
        Assert.All(chunks, chunk =>
        {
            Assert.Equal(7, chunk.PageStart);
            Assert.Equal(7, chunk.PageEnd);
            Assert.InRange(chunk.TokenCount, 1, 300);
        });
    }

    [Fact]
    public void Chunk_PreservesTableTypeAndPageBounds()
    {
        var chunker = CreateChunker();
        var pages = new[]
        {
            new ExtractedPage(
                3,
                "grading",
                [new LayoutBlock(3, LayoutBlockKind.Table, Words("grade", 80), "Grading")],
                null,
                null),
            new ExtractedPage(
                4,
                "notes",
                [new LayoutBlock(4, LayoutBlockKind.Paragraph, Words("note", 80), null)],
                null,
                null)
        };

        var chunk = Assert.Single(chunker.Chunk(
            TenantId,
            CourseId,
            DocumentId,
            RunId,
            pages));

        Assert.Equal("table", chunk.ChunkType);
        Assert.Equal(3, chunk.PageStart);
        Assert.Equal(4, chunk.PageEnd);
    }

    private static SemanticChunker CreateChunker() => new(
        new WordTokenCounter(),
        new RagOptions
        {
            TargetChunkTokens = 256,
            MaximumChunkTokens = 300,
            OverlapTokens = 30
        });

    private static LayoutBlock Paragraph(int page, string prefix, int words) =>
        new(page, LayoutBlockKind.Paragraph, Words(prefix, words), null);

    private static string Words(string prefix, int count) =>
        string.Join(' ', Enumerable.Range(0, count).Select(index => $"{prefix}-{index}"));

    private sealed class WordTokenCounter : ITokenCounter
    {
        public int Count(string text) => text.Split(
            (char[]?)null,
            StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries).Length;
    }
}
