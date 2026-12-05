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
                    buffer.Clear();
                }

                if (!string.IsNullOrWhiteSpace(atom.Heading ?? atom.Text))
                {
                    activeHeadings = [NormalizeHeading(atom.Heading ?? atom.Text)];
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
                if (buffer.Count > 0 &&
                    _tokenCounter.Count(Render(buffer.Append(atom), activeHeadings)) >
                    _options.MaximumChunkTokens)
                {
                    buffer.Clear();
                }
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
        var bodyLimit = Math.Max(
            _options.TargetChunkTokens,
            _options.MaximumChunkTokens - 128);
        if (_tokenCounter.Count(block.Text) <= bodyLimit)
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
            foreach (var segment in SplitLongSentence(sentence, bodyLimit))
            {
                var candidate = builder.Length == 0 ? segment : $"{builder} {segment}";
                if (builder.Length > 0 && _tokenCounter.Count(candidate) > bodyLimit)
                {
                    yield return block with { Text = builder.ToString() };
                    builder.Clear();
                }

                builder.Append(segment).Append('.');
            }
        }

        if (builder.Length > 0)
        {
            yield return block with { Text = builder.ToString() };
        }
    }

    private List<LayoutBlock> OverlapTail(IReadOnlyList<LayoutBlock> source)
    {
        var tail = new List<LayoutBlock>();
        if (_options.OverlapTokens == 0)
        {
            return tail;
        }

        var tokenCount = 0;
        for (var index = source.Count - 1; index >= 0; index--)
        {
            var next = _tokenCounter.Count(source[index].Text);
            if (tokenCount + next > _options.OverlapTokens)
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
        var tokenCount = _tokenCounter.Count(content);
        if (tokenCount > _options.MaximumChunkTokens)
        {
            throw new InvalidDataException(
                $"Chunk {ordinal} contains {tokenCount} tokens, exceeding the configured maximum.");
        }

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
            tokenCount,
            RagIdentity.Sha256Hex(content),
            RagIdentity.SearchKey(id));
    }

    private IEnumerable<string> SplitLongSentence(string sentence, int tokenLimit)
    {
        if (_tokenCounter.Count(sentence) <= tokenLimit)
        {
            yield return sentence;
            yield break;
        }

        var words = sentence.Split(
            (char[]?)null,
            StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
        var builder = new StringBuilder();
        foreach (var word in words)
        {
            var candidate = builder.Length == 0 ? word : $"{builder} {word}";
            if (builder.Length > 0 && _tokenCounter.Count(candidate) > tokenLimit)
            {
                yield return builder.ToString();
                builder.Clear();
            }

            builder.Append(word).Append(' ');
        }

        if (builder.Length > 0)
        {
            yield return builder.ToString().TrimEnd();
        }
    }

    private static string NormalizeHeading(string value)
    {
        var normalized = string.Join(
            ' ',
            value.Split(
                (char[]?)null,
                StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries));
        return normalized.Length <= 500 ? normalized : normalized[..500];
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
