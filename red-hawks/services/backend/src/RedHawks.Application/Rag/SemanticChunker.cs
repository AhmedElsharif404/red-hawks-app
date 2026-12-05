using System.Text;
using RedHawks.Domain.Rag;

namespace RedHawks.Application.Rag;

public sealed class SemanticChunker(ITokenCounter tokenCounter, RagOptions options)
{
    private readonly ITokenCounter _tokenCounter = tokenCounter;
    private readonly RagOptions _options = options;

    public IReadOnlyList<RagChunk> Chunk(
        Guid tenantId,
        Guid courseId,
        Guid documentId,
        Guid extractionRunId,
        IReadOnlyList<ExtractedPage> pages)
    {
        ArgumentOutOfRangeException.ThrowIfZero(pages.Count);
        _options.Validate();

        var atoms = pages
            .OrderBy(page => page.PageNumber)
            .SelectMany(page => page.Blocks.Count == 0
                ? [new LayoutBlock(page.PageNumber, LayoutBlockKind.Paragraph, page.Text, null)]
                : page.Blocks)
            .Where(block => !string.IsNullOrWhiteSpace(block.Text))
            .SelectMany(SplitOversizedBlock)
            .ToList();

        var chunks = new List<RagChunk>();
        var buffer = new List<LayoutBlock>();
        var activeHeadings = new List<string>();

        foreach (var atom in atoms)
        {
            if (atom.Kind is LayoutBlockKind.Title or LayoutBlockKind.Heading)
            {
                if (!string.IsNullOrWhiteSpace(atom.Heading ?? atom.Text))
                {
                    activeHeadings = [atom.Heading ?? atom.Text.Trim()];
                }

                continue;
            }

            var projected = Render(buffer.Append(atom), activeHeadings);
            if (buffer.Count > 0 && _tokenCounter.Count(projected) > _options.TargetChunkTokens)
            {
                chunks.Add(BuildChunk(
                    tenantId,
                    courseId,
                    documentId,
                    extractionRunId,
                    chunks.Count,
                    buffer,
                    activeHeadings));
                buffer = OverlapTail(buffer);
            }

            buffer.Add(atom);
        }

        if (buffer.Count > 0)
        {
            chunks.Add(BuildChunk(
                tenantId,
                courseId,
                documentId,
                extractionRunId,
                chunks.Count,
                buffer,
                activeHeadings));
        }

        return chunks;
    }

    private IEnumerable<LayoutBlock> SplitOversizedBlock(LayoutBlock block)
    {
        if (_tokenCounter.Count(block.Text) <= _options.MaximumChunkTokens)
        {
            yield return block;
            yield break;
        }

        var sentences = block.Text.Split(
            ['.', '!', '?', '\n'],
            StringSplitOptions.TrimEntries | StringSplitOptions.RemoveEmptyEntries);
        var builder = new StringBuilder();
        foreach (var sentence in sentences)
        {
            var candidate = builder.Length == 0 ? sentence : $"{builder} {sentence}";
            if (builder.Length > 0 && _tokenCounter.Count(candidate) > _options.MaximumChunkTokens)
            {
                yield return block with { Text = builder.ToString() };
                builder.Clear();
            }

            builder.Append(sentence).Append('.');
        }

        if (builder.Length > 0)
        {
            yield return block with { Text = builder.ToString() };
        }
    }

    private List<LayoutBlock> OverlapTail(IReadOnlyList<LayoutBlock> source)
    {
        var tail = new List<LayoutBlock>();
        var tokenCount = 0;
        for (var index = source.Count - 1; index >= 0; index--)
        {
            var next = _tokenCounter.Count(source[index].Text);
            if (tail.Count > 0 && tokenCount + next > _options.OverlapTokens)
            {
                break;
            }

            tail.Insert(0, source[index]);
            tokenCount += next;
        }

        return tail;
    }

    private RagChunk BuildChunk(
        Guid tenantId,
        Guid courseId,
        Guid documentId,
        Guid extractionRunId,
        int ordinal,
        IReadOnlyList<LayoutBlock> blocks,
        IReadOnlyList<string> headings)
    {
        var content = Render(blocks, headings);
        var id = RagIdentity.DeterministicChunkId(
            tenantId,
            documentId,
            extractionRunId,
            ordinal,
            content);
        return new RagChunk(
            id,
            tenantId,
            courseId,
            documentId,
            extractionRunId,
            ordinal,
            blocks.Any(block => block.Kind == LayoutBlockKind.Table) ? "table" : "passage",
            blocks.Min(block => block.PageNumber),
            blocks.Max(block => block.PageNumber),
            headings.ToArray(),
            content,
            _tokenCounter.Count(content),
            RagIdentity.Sha256Hex(content),
            RagIdentity.SearchKey(id));
    }

    private static string Render(
        IEnumerable<LayoutBlock> blocks,
        IReadOnlyList<string> headings)
    {
        var body = string.Join("\n\n", blocks.Select(block => block.Text.Trim()));
        return headings.Count == 0
            ? body
            : $"Section: {string.Join(" > ", headings)}\n\n{body}";
    }
}
