using RedHawks.Domain.Rag;

namespace RedHawks.Application.Rag;

public sealed class SyllabusIngestionService(
    IMalwareScanGate malwareScanGate,
    IDocumentSource documentSource,
    IDocumentLayoutExtractor layoutExtractor,
    SemanticChunker chunker,
    IEmbeddingService embeddingService,
    IAcademicFactExtractor factExtractor,
    IRagSearchIndex searchIndex,
    IRagRepository repository,
    RagOptions options)
{
    public async Task ExecuteAsync(
        Guid tenantId,
        Guid extractionRunId,
        CancellationToken cancellationToken)
    {
        var context = await repository.GetIngestionContextAsync(
            tenantId,
            extractionRunId,
            cancellationToken);

        try
        {
            await repository.UpdateIngestionProgressAsync(
                context.TenantId,
                extractionRunId,
                "scanning",
                5,
                cancellationToken);
            await malwareScanGate.EnsureCleanAsync(context.Locator, cancellationToken);

            await repository.UpdateIngestionProgressAsync(
                context.TenantId,
                extractionRunId,
                "extracting",
                15,
                cancellationToken);
            await using var pdf = await documentSource.OpenReadAsync(
                context.Locator,
                cancellationToken);
            var pages = await layoutExtractor.ExtractAsync(pdf, cancellationToken);
            if (pages.Count == 0)
            {
                throw new InvalidDataException("Document extraction returned no pages.");
            }

            await repository.UpdateIngestionProgressAsync(
                context.TenantId,
                extractionRunId,
                "chunking",
                40,
                cancellationToken);
            var chunks = chunker.Chunk(
                context.TenantId,
                context.CourseId,
                context.DocumentId,
                context.ExtractionRunId,
                pages);

            await repository.UpdateIngestionProgressAsync(
                context.TenantId,
                extractionRunId,
                "embedding",
                55,
                cancellationToken);
            var embeddedChunks = await EmbedAsync(chunks, cancellationToken);

            var facts = await factExtractor.ExtractAsync(
                new FactExtractionRequest(
                    context.TenantId,
                    context.CourseId,
                    context.DocumentId,
                    pages),
                cancellationToken);

            await repository.UpdateIngestionProgressAsync(
                context.TenantId,
                extractionRunId,
                "indexing",
                80,
                cancellationToken);
            await searchIndex.ReplaceDocumentAsync(
                context.TenantId,
                context.CourseId,
                context.DocumentId,
                embeddedChunks,
                cancellationToken);

            await repository.SaveExtractionAsync(
                context,
                pages,
                embeddedChunks,
                facts,
                cancellationToken);
            await repository.UpdateIngestionProgressAsync(
                context.TenantId,
                extractionRunId,
                "awaiting_review",
                100,
                cancellationToken);
        }
        catch (OperationCanceledException) when (cancellationToken.IsCancellationRequested)
        {
            throw;
        }
        catch (Exception exception)
        {
            await repository.MarkIngestionFailedAsync(
                context.TenantId,
                extractionRunId,
                FailureCode(exception),
                "The syllabus could not be processed. The original file is unchanged.",
                CancellationToken.None);
            throw;
        }
    }

    private async Task<IReadOnlyList<RagChunk>> EmbedAsync(
        IReadOnlyList<RagChunk> chunks,
        CancellationToken cancellationToken)
    {
        var output = new List<RagChunk>(chunks.Count);
        foreach (var batch in chunks.Chunk(options.EmbeddingBatchSize))
        {
            var embeddings = await embeddingService.EmbedAsync(
                batch.Select(chunk => chunk.Content).ToArray(),
                cancellationToken);
            if (embeddings.Count != batch.Length)
            {
                throw new InvalidDataException("Embedding count did not match chunk count.");
            }

            output.AddRange(batch.Select((chunk, index) =>
                chunk.WithEmbedding(embeddings[index])));
        }

        return output;
    }

    private static string FailureCode(Exception exception) => exception switch
    {
        InvalidDataException => "DOCUMENT_INVALID",
        UnauthorizedAccessException => "MALWARE_SCAN_REJECTED",
        TimeoutException => "DEPENDENCY_TIMEOUT",
        _ => "PROCESSING_FAILED"
    };
}
