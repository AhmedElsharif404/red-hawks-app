using System.Security.Cryptography;
using System.Text;
using Npgsql;
using NpgsqlTypes;
using RedHawks.Application.Rag;
using RedHawks.Domain.Rag;
using RedHawks.Infrastructure.Configuration;

namespace RedHawks.Infrastructure.Persistence;

public sealed class PostgresRagRepository(
    NpgsqlDataSource dataSource,
    AzureAiOptions azureOptions) : IRagRepository
{
    public async Task<RagIngestionContext> GetIngestionContextAsync(
        Guid tenantId,
        Guid extractionRunId,
        CancellationToken cancellationToken)
    {
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var transaction = await PostgresTenantSession.BeginAsync(
            connection,
            tenantId,
            null,
            cancellationToken);
        await using var command = connection.CreateCommand();
        command.Transaction = transaction;
        command.CommandText = """
            SELECT er.tenant_id,
                   s.course_id,
                   er.document_id,
                   er.id,
                   d.storage_container,
                   d.storage_blob_name,
                   encode(d.sha256, 'hex')
            FROM documents.extraction_runs er
            JOIN documents.documents d
              ON d.tenant_id = er.tenant_id AND d.id = er.document_id
            JOIN documents.syllabi s
              ON s.tenant_id = er.tenant_id AND s.document_id = er.document_id
            WHERE er.tenant_id = @tenant_id
              AND er.id = @run_id
              AND d.deleted_at IS NULL
              AND s.deleted_at IS NULL
            FOR UPDATE OF er
            """;
        command.Parameters.AddWithValue("tenant_id", tenantId);
        command.Parameters.AddWithValue("run_id", extractionRunId);
        await using var reader = await command.ExecuteReaderAsync(cancellationToken);
        if (!await reader.ReadAsync(cancellationToken))
        {
            throw new KeyNotFoundException("The extraction run was not found for this tenant.");
        }

        var context = new RagIngestionContext(
            reader.GetGuid(0),
            reader.GetGuid(1),
            reader.GetGuid(2),
            reader.GetGuid(3),
            new DocumentLocator(
                reader.GetGuid(0),
                reader.GetGuid(2),
                reader.GetString(4),
                reader.GetString(5),
                reader.GetString(6)));
        await reader.CloseAsync();
        await transaction.CommitAsync(cancellationToken);
        return context;
    }

    public async Task UpdateIngestionProgressAsync(
        Guid tenantId,
        Guid extractionRunId,
        string state,
        decimal progressPercent,
        CancellationToken cancellationToken)
    {
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var transaction = await PostgresTenantSession.BeginAsync(
            connection,
            tenantId,
            null,
            cancellationToken);
        await using var command = connection.CreateCommand();
        command.Transaction = transaction;
        command.CommandText = """
            UPDATE documents.extraction_runs
               SET status = @status,
                   progress_percent = @progress,
                   started_at = COALESCE(started_at, clock_timestamp()),
                   completed_at = CASE WHEN @status IN ('completed', 'failed', 'cancelled')
                                       THEN clock_timestamp() ELSE completed_at END
             WHERE tenant_id = @tenant_id AND id = @run_id
            """;
        command.Parameters.AddWithValue("status", state);
        command.Parameters.AddWithValue("progress", Math.Clamp(progressPercent, 0, 100));
        command.Parameters.AddWithValue("tenant_id", tenantId);
        command.Parameters.AddWithValue("run_id", extractionRunId);
        if (await command.ExecuteNonQueryAsync(cancellationToken) != 1)
        {
            throw new InvalidOperationException("The extraction run was not updated.");
        }

        await transaction.CommitAsync(cancellationToken);
    }

    public async Task SaveExtractionAsync(
        RagIngestionContext context,
        IReadOnlyList<ExtractedPage> pages,
        IReadOnlyList<RagChunk> chunks,
        IReadOnlyList<ExtractedAcademicFact> facts,
        CancellationToken cancellationToken)
    {
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var transaction = await PostgresTenantSession.BeginAsync(
            connection,
            context.TenantId,
            null,
            cancellationToken);

        await ExecuteAsync(connection, transaction, """
            DELETE FROM documents.extracted_facts
             WHERE tenant_id = @tenant_id AND extraction_run_id = @run_id;
            DELETE FROM documents.document_chunks
             WHERE tenant_id = @tenant_id AND extraction_run_id = @run_id;
            DELETE FROM documents.document_pages
             WHERE tenant_id = @tenant_id AND document_id = @document_id;
            """, context, cancellationToken);

        foreach (var page in pages)
        {
            await using var command = connection.CreateCommand();
            command.Transaction = transaction;
            command.CommandText = """
                INSERT INTO documents.document_pages
                    (id, tenant_id, document_id, page_number, extracted_text,
                     text_sha256, width_points, height_points, layout_data)
                VALUES
                    (@id, @tenant_id, @document_id, @page_number, @text,
                     @text_sha256, @width, @height, '{}'::jsonb)
                """;
            command.Parameters.AddWithValue("id", Guid.NewGuid());
            command.Parameters.AddWithValue("tenant_id", context.TenantId);
            command.Parameters.AddWithValue("document_id", context.DocumentId);
            command.Parameters.AddWithValue("page_number", page.PageNumber);
            command.Parameters.AddWithValue("text", page.Text);
            command.Parameters.AddWithValue("text_sha256", SHA256.HashData(Encoding.UTF8.GetBytes(page.Text)));
            command.Parameters.AddWithValue("width", (object?)page.WidthPoints ?? DBNull.Value);
            command.Parameters.AddWithValue("height", (object?)page.HeightPoints ?? DBNull.Value);
            await command.ExecuteNonQueryAsync(cancellationToken);
        }

        foreach (var chunk in chunks)
        {
            await using var command = connection.CreateCommand();
            command.Transaction = transaction;
            command.CommandText = """
                INSERT INTO documents.document_chunks
                    (id, tenant_id, document_id, extraction_run_id, ordinal,
                     chunk_type, page_start, page_end, heading_path, content,
                     token_count, content_sha256, embedding_model,
                     embedding_dimensions, search_index_name, search_document_key,
                     indexed_at, acl_scope)
                VALUES
                    (@id, @tenant_id, @document_id, @run_id, @ordinal,
                     @chunk_type, @page_start, @page_end, @heading_path, @content,
                     @token_count, @content_sha256, @embedding_model,
                     @embedding_dimensions, @search_index_name, @search_key,
                     clock_timestamp(), jsonb_build_object('courseId', @course_id::text))
                """;
            command.Parameters.AddWithValue("id", chunk.Id);
            command.Parameters.AddWithValue("tenant_id", context.TenantId);
            command.Parameters.AddWithValue("document_id", context.DocumentId);
            command.Parameters.AddWithValue("run_id", context.ExtractionRunId);
            command.Parameters.AddWithValue("ordinal", chunk.Ordinal);
            command.Parameters.AddWithValue("chunk_type", chunk.ChunkType);
            command.Parameters.AddWithValue("page_start", chunk.PageStart);
            command.Parameters.AddWithValue("page_end", chunk.PageEnd);
            command.Parameters.AddWithValue("heading_path", NpgsqlDbType.Array | NpgsqlDbType.Text, chunk.HeadingPath.ToArray());
            command.Parameters.AddWithValue("content", chunk.Content);
            command.Parameters.AddWithValue("token_count", chunk.TokenCount);
            command.Parameters.AddWithValue("content_sha256", Convert.FromHexString(chunk.ContentSha256Hex));
            command.Parameters.AddWithValue("embedding_model", azureOptions.EmbeddingDeployment);
            command.Parameters.AddWithValue("embedding_dimensions", azureOptions.EmbeddingDimensions);
            command.Parameters.AddWithValue("search_index_name", azureOptions.SearchIndexName);
            command.Parameters.AddWithValue("search_key", chunk.SearchDocumentKey);
            command.Parameters.AddWithValue("course_id", context.CourseId);
            await command.ExecuteNonQueryAsync(cancellationToken);
        }

        foreach (var fact in facts)
        {
            await using var command = connection.CreateCommand();
            command.Transaction = transaction;
            command.CommandText = """
                INSERT INTO documents.extracted_facts
                    (id, tenant_id, document_id, extraction_run_id, fact_type,
                     natural_key, value, confidence, review_status,
                     source_page_start, source_page_end, source_text,
                     source_text_sha256, bounding_regions)
                VALUES
                    (@id, @tenant_id, @document_id, @run_id, @fact_type,
                     @natural_key, @value, @confidence, 'pending',
                     @page_start, @page_end, @source_text,
                     @source_text_sha256, '[]'::jsonb)
                """;
            command.Parameters.AddWithValue("id", fact.Id);
            command.Parameters.AddWithValue("tenant_id", context.TenantId);
            command.Parameters.AddWithValue("document_id", context.DocumentId);
            command.Parameters.AddWithValue("run_id", context.ExtractionRunId);
            command.Parameters.AddWithValue("fact_type", FactType(fact.Type));
            command.Parameters.AddWithValue("natural_key", fact.NaturalKey);
            command.Parameters.AddWithValue("value", NpgsqlDbType.Jsonb, fact.ValueJson);
            command.Parameters.AddWithValue("confidence", fact.Confidence);
            command.Parameters.AddWithValue("page_start", fact.SourcePageStart);
            command.Parameters.AddWithValue("page_end", fact.SourcePageEnd);
            command.Parameters.AddWithValue("source_text", fact.SourceText);
            command.Parameters.AddWithValue("source_text_sha256", SHA256.HashData(Encoding.UTF8.GetBytes(fact.SourceText)));
            await command.ExecuteNonQueryAsync(cancellationToken);
        }

        await using (var command = connection.CreateCommand())
        {
            command.Transaction = transaction;
            command.CommandText = """
                UPDATE documents.documents
                   SET status = 'awaiting_review',
                       page_count = @page_count,
                       processed_at = clock_timestamp()
                 WHERE tenant_id = @tenant_id AND id = @document_id;
                UPDATE documents.syllabi
                   SET status = 'awaiting_review'
                 WHERE tenant_id = @tenant_id AND document_id = @document_id;
                """;
            command.Parameters.AddWithValue("page_count", pages.Count);
            command.Parameters.AddWithValue("tenant_id", context.TenantId);
            command.Parameters.AddWithValue("document_id", context.DocumentId);
            await command.ExecuteNonQueryAsync(cancellationToken);
        }

        await transaction.CommitAsync(cancellationToken);
    }

    public async Task MarkIngestionFailedAsync(
        Guid tenantId,
        Guid extractionRunId,
        string failureCode,
        string safeDetail,
        CancellationToken cancellationToken)
    {
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var transaction = await PostgresTenantSession.BeginAsync(
            connection,
            tenantId,
            null,
            cancellationToken);
        await using var command = connection.CreateCommand();
        command.Transaction = transaction;
        command.CommandText = """
            UPDATE documents.extraction_runs
               SET status = 'failed',
                   progress_percent = 100,
                   failure_code = @failure_code,
                   failure_detail_safe = @safe_detail,
                   completed_at = clock_timestamp()
             WHERE tenant_id = @tenant_id AND id = @run_id
            """;
        command.Parameters.AddWithValue("failure_code", failureCode);
        command.Parameters.AddWithValue("safe_detail", safeDetail);
        command.Parameters.AddWithValue("tenant_id", tenantId);
        command.Parameters.AddWithValue("run_id", extractionRunId);
        await command.ExecuteNonQueryAsync(cancellationToken);
        await transaction.CommitAsync(cancellationToken);
    }

    public async Task<Guid?> GetApprovedSyllabusDocumentIdAsync(
        Guid tenantId,
        Guid courseId,
        CancellationToken cancellationToken)
    {
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var transaction = await PostgresTenantSession.BeginAsync(
            connection,
            tenantId,
            null,
            cancellationToken);
        await using var command = connection.CreateCommand();
        command.Transaction = transaction;
        command.CommandText = """
            SELECT document_id
              FROM documents.syllabi
             WHERE tenant_id = @tenant_id
               AND course_id = @course_id
               AND status = 'approved'
               AND is_current
               AND deleted_at IS NULL
             LIMIT 1
            """;
        command.Parameters.AddWithValue("tenant_id", tenantId);
        command.Parameters.AddWithValue("course_id", courseId);
        var value = await command.ExecuteScalarAsync(cancellationToken);
        await transaction.CommitAsync(cancellationToken);
        return value is Guid documentId ? documentId : null;
    }

    public async Task SaveAnswerAsync(
        AskSyllabusCommand command,
        VerifiedGroundedAnswer answer,
        RagRetrievalAudit retrievalAudit,
        CancellationToken cancellationToken)
    {
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var transaction = await PostgresTenantSession.BeginAsync(
            connection,
            command.TenantId,
            command.UserId,
            cancellationToken);
        await using (var update = connection.CreateCommand())
        {
            update.Transaction = transaction;
            update.CommandText = """
                UPDATE ai.chat_messages m
                   SET content = @content,
                       content_sha256 = @content_sha256,
                       status = @status,
                       grounding_status = @grounding_status,
                       model_deployment = @model_deployment,
                       prompt_version = @prompt_version,
                       temperature = 0,
                       completed_at = clock_timestamp()
                  FROM ai.chat_sessions s
                 WHERE m.tenant_id = @tenant_id
                   AND m.id = @message_id
                   AND m.session_id = @session_id
                   AND m.role = 'assistant'
                   AND s.tenant_id = m.tenant_id
                   AND s.id = m.session_id
                   AND s.user_id = @user_id
                   AND s.course_id = @course_id
                   AND m.status IN ('pending', 'streaming')
                """;
            update.Parameters.AddWithValue("content", answer.Answer);
            update.Parameters.AddWithValue("content_sha256", SHA256.HashData(Encoding.UTF8.GetBytes(answer.Answer)));
            update.Parameters.AddWithValue("status", answer.GroundingStatus == GroundingStatus.Grounded ? "complete" : "refused");
            update.Parameters.AddWithValue("grounding_status", Grounding(answer.GroundingStatus));
            update.Parameters.AddWithValue("model_deployment", answer.ModelDeployment);
            update.Parameters.AddWithValue("prompt_version", answer.PromptVersion);
            update.Parameters.AddWithValue("tenant_id", command.TenantId);
            update.Parameters.AddWithValue("message_id", command.AssistantMessageId);
            update.Parameters.AddWithValue("session_id", command.SessionId);
            update.Parameters.AddWithValue("user_id", command.UserId);
            update.Parameters.AddWithValue("course_id", command.CourseId);
            if (await update.ExecuteNonQueryAsync(cancellationToken) != 1)
            {
                await transaction.RollbackAsync(cancellationToken);
                if (await IsTerminalAnswerAsync(command, cancellationToken))
                {
                    return;
                }

                throw new InvalidOperationException("The assistant message placeholder was not updated.");
            }
        }

        var selectedChunkIds = new List<Guid>();
        var selectedScores = new List<decimal>();
        foreach (var evidence in retrievalAudit.SelectedEvidence)
        {
            await using var resolve = connection.CreateCommand();
            resolve.Transaction = transaction;
            resolve.CommandText = """
                SELECT id
                  FROM documents.document_chunks
                 WHERE tenant_id = @tenant_id
                   AND document_id = @document_id
                   AND search_document_key = @search_key
                   AND deleted_at IS NULL
                """;
            resolve.Parameters.AddWithValue("tenant_id", command.TenantId);
            resolve.Parameters.AddWithValue("document_id", evidence.DocumentId);
            resolve.Parameters.AddWithValue("search_key", evidence.SearchDocumentKey);
            var chunkId = await resolve.ExecuteScalarAsync(cancellationToken);
            if (chunkId is not Guid resolvedChunkId)
            {
                throw new InvalidDataException("Selected retrieval evidence did not resolve to a stored chunk.");
            }

            selectedChunkIds.Add(resolvedChunkId);
            selectedScores.Add(Convert.ToDecimal(evidence.RerankerScore ?? evidence.Score));
        }

        await using (var trace = connection.CreateCommand())
        {
            trace.Transaction = transaction;
            trace.CommandText = """
                INSERT INTO ai.retrieval_traces
                    (id, tenant_id, message_id, query_sha256, query_rewrite_version,
                     search_index_name, filter_sha256, candidate_count,
                     selected_chunk_ids, selected_scores, retrieval_latency_ms)
                VALUES
                    (@id, @tenant_id, @message_id, @query_sha256, @rewrite_version,
                     @search_index_name, @filter_sha256, @candidate_count,
                     @chunk_ids, @scores, @latency_ms)
                """;
            var filter = string.Create(
                System.Globalization.CultureInfo.InvariantCulture,
                $"tenant={command.TenantId:N};course={command.CourseId:N};document={retrievalAudit.DocumentId?.ToString("N") ?? "none"}");
            trace.Parameters.AddWithValue("id", Guid.NewGuid());
            trace.Parameters.AddWithValue("tenant_id", command.TenantId);
            trace.Parameters.AddWithValue("message_id", command.AssistantMessageId);
            trace.Parameters.AddWithValue(
                "query_sha256",
                SHA256.HashData(Encoding.UTF8.GetBytes(retrievalAudit.Question)));
            trace.Parameters.AddWithValue("rewrite_version", retrievalAudit.QueryRewriteVersion);
            trace.Parameters.AddWithValue("search_index_name", azureOptions.SearchIndexName);
            trace.Parameters.AddWithValue(
                "filter_sha256",
                SHA256.HashData(Encoding.UTF8.GetBytes(filter)));
            trace.Parameters.AddWithValue("candidate_count", retrievalAudit.CandidateCount);
            trace.Parameters.AddWithValue(
                "chunk_ids",
                NpgsqlDbType.Array | NpgsqlDbType.Uuid,
                selectedChunkIds.ToArray());
            trace.Parameters.AddWithValue(
                "scores",
                NpgsqlDbType.Array | NpgsqlDbType.Numeric,
                selectedScores.ToArray());
            trace.Parameters.AddWithValue("latency_ms", retrievalAudit.RetrievalLatencyMilliseconds);
            await trace.ExecuteNonQueryAsync(cancellationToken);
        }

        for (var index = 0; index < answer.Citations.Count; index++)
        {
            var citation = answer.Citations[index];
            await using var insert = connection.CreateCommand();
            insert.Transaction = transaction;
            insert.CommandText = """
                INSERT INTO ai.message_citations
                    (id, tenant_id, message_id, document_id, chunk_id,
                     citation_label, page_start, page_end, ordinal)
                SELECT @id, @tenant_id, @message_id, @document_id, c.id,
                       @label, @page, @page, @ordinal
                  FROM documents.document_chunks c
                 WHERE c.tenant_id = @tenant_id
                   AND c.document_id = @document_id
                   AND c.search_document_key = @search_key
                   AND c.deleted_at IS NULL
                """;
            insert.Parameters.AddWithValue("id", Guid.NewGuid());
            insert.Parameters.AddWithValue("tenant_id", command.TenantId);
            insert.Parameters.AddWithValue("message_id", command.AssistantMessageId);
            insert.Parameters.AddWithValue("document_id", citation.DocumentId);
            insert.Parameters.AddWithValue("label", citation.Label);
            insert.Parameters.AddWithValue("page", citation.Page);
            insert.Parameters.AddWithValue("ordinal", index);
            insert.Parameters.AddWithValue("search_key", citation.SearchDocumentKey);
            if (await insert.ExecuteNonQueryAsync(cancellationToken) != 1)
            {
                throw new InvalidDataException("A verified citation did not resolve to a stored chunk.");
            }
        }

        await using (var updateSession = connection.CreateCommand())
        {
            updateSession.Transaction = transaction;
            updateSession.CommandText = """
                UPDATE ai.chat_sessions
                   SET last_message_at = clock_timestamp()
                 WHERE tenant_id = @tenant_id AND id = @session_id
                """;
            updateSession.Parameters.AddWithValue("tenant_id", command.TenantId);
            updateSession.Parameters.AddWithValue("session_id", command.SessionId);
            await updateSession.ExecuteNonQueryAsync(cancellationToken);
        }

        await transaction.CommitAsync(cancellationToken);
    }

    private async Task<bool> IsTerminalAnswerAsync(
        AskSyllabusCommand command,
        CancellationToken cancellationToken)
    {
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var transaction = await PostgresTenantSession.BeginAsync(
            connection,
            command.TenantId,
            command.UserId,
            cancellationToken);
        await using var query = connection.CreateCommand();
        query.Transaction = transaction;
        query.CommandText = """
            SELECT EXISTS (
                SELECT 1
                  FROM ai.chat_messages m
                  JOIN ai.chat_sessions s
                    ON s.tenant_id = m.tenant_id AND s.id = m.session_id
                 WHERE m.tenant_id = @tenant_id
                   AND m.id = @message_id
                   AND m.session_id = @session_id
                   AND s.user_id = @user_id
                   AND s.course_id = @course_id
                   AND m.status IN ('complete', 'refused')
            )
            """;
        query.Parameters.AddWithValue("tenant_id", command.TenantId);
        query.Parameters.AddWithValue("message_id", command.AssistantMessageId);
        query.Parameters.AddWithValue("session_id", command.SessionId);
        query.Parameters.AddWithValue("user_id", command.UserId);
        query.Parameters.AddWithValue("course_id", command.CourseId);
        var result = (bool)(await query.ExecuteScalarAsync(cancellationToken) ?? false);
        await transaction.CommitAsync(cancellationToken);
        return result;
    }

    private static async Task ExecuteAsync(
        NpgsqlConnection connection,
        NpgsqlTransaction transaction,
        string sql,
        RagIngestionContext context,
        CancellationToken cancellationToken)
    {
        await using var command = connection.CreateCommand();
        command.Transaction = transaction;
        command.CommandText = sql;
        command.Parameters.AddWithValue("tenant_id", context.TenantId);
        command.Parameters.AddWithValue("run_id", context.ExtractionRunId);
        command.Parameters.AddWithValue("document_id", context.DocumentId);
        await command.ExecuteNonQueryAsync(cancellationToken);
    }

    private static string FactType(AcademicFactType type) => type switch
    {
        AcademicFactType.Assignment => "assignment",
        AcademicFactType.Exam => "exam",
        AcademicFactType.DueDate => "due_date",
        AcademicFactType.GradingPolicy => "grading_policy",
        AcademicFactType.OfficeHours => "office_hours",
        _ => throw new ArgumentOutOfRangeException(nameof(type))
    };

    private static string Grounding(GroundingStatus status) => status switch
    {
        GroundingStatus.Grounded => "grounded",
        GroundingStatus.InsufficientEvidence => "insufficient_evidence",
        GroundingStatus.ConflictingEvidence => "conflicting_evidence",
        GroundingStatus.NotApplicable => "not_applicable",
        _ => throw new ArgumentOutOfRangeException(nameof(status))
    };
}
