using Azure;
using Azure.AI.DocumentIntelligence;
using RedHawks.Application.Rag;
using RedHawks.Domain.Rag;

namespace RedHawks.Infrastructure.Rag;

public sealed class DocumentIntelligenceLayoutExtractor(
    DocumentIntelligenceClient client) : IDocumentLayoutExtractor
{
    public async Task<IReadOnlyList<ExtractedPage>> ExtractAsync(
        Stream pdf,
        CancellationToken cancellationToken)
    {
        using var memory = new MemoryStream();
        await pdf.CopyToAsync(memory, cancellationToken);
        var operation = await client.AnalyzeDocumentAsync(
            WaitUntil.Completed,
            "prebuilt-layout",
            BinaryData.FromBytes(memory.ToArray()),
            cancellationToken);
        var result = operation.Value;

        var paragraphBlocks = result.Paragraphs
            .Select(paragraph => new
            {
                Paragraph = paragraph,
                Page = paragraph.BoundingRegions.FirstOrDefault().PageNumber
            })
            .Where(item => item.Page > 0)
            .GroupBy(item => item.Page)
            .ToDictionary(group => group.Key, group => group.Select(item => Block(item.Paragraph)).ToArray());

        return result.Pages
            .OrderBy(page => page.PageNumber)
            .Select(page =>
            {
                var lines = string.Join("\n", page.Lines.Select(line => line.Content));
                var blocks = paragraphBlocks.TryGetValue(page.PageNumber, out var values)
                    ? values
                    : [new LayoutBlock(page.PageNumber, LayoutBlockKind.Paragraph, lines, null)];
                return new ExtractedPage(
                    page.PageNumber,
                    lines,
                    blocks.Select(block => block with { PageNumber = page.PageNumber }).ToArray(),
                    (decimal?)page.Width,
                    (decimal?)page.Height);
            })
            .ToArray();
    }

    private static LayoutBlock Block(DocumentParagraph paragraph)
    {
        var kind = paragraph.Role switch
        {
            { } role when role == ParagraphRole.Title => LayoutBlockKind.Title,
            { } role when role == ParagraphRole.SectionHeading => LayoutBlockKind.Heading,
            _ => LayoutBlockKind.Paragraph
        };
        return new LayoutBlock(
            0,
            kind,
            paragraph.Content,
            kind is LayoutBlockKind.Title or LayoutBlockKind.Heading
                ? paragraph.Content
                : null);
    }
}
