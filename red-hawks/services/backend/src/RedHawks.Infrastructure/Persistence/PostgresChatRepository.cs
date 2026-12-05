using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using Npgsql;
using NpgsqlTypes;
using RedHawks.Application.Rag;
using RedHawks.Domain.Rag;

namespace RedHawks.Infrastructure.Persistence;

public sealed class PostgresChatRepository(NpgsqlDataSource dataSource) : IChatRepository
{
    private const string PendingContent = "Preparing a grounded answer from the approved syllabus.";

    public async Task<ChatSessionResult> CreateSessionAsync(
        Guid tenantId,
        Guid userId,
        Guid courseId,
        CancellationToken cancellationToken)
    {
        var id = Guid.NewGuid();
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var transaction = await PostgresTenantSession.BeginAsync(
            connection,
            tenantId,
            userId,
            cancellationToken);
        await using var command = connection.CreateCommand();
        command.Transaction = transaction;
        command.CommandText = """
            INSERT INTO ai.chat_sessions
                (id, tenant_id, user_id, course_id, status, retention_until)
            SELECT @id, @tenant_id, @user_id, @course_id, 'active',
                   clock_timestamp() + interval '365 days'
             WHERE EXISTS (
                SELECT 1
                  FROM academics.enrollments e
                 WHERE e.tenant_id = @tenant_id
                   AND e.course_id = @course_id
                   AND e.user_id = @user_id
                   AND e.status IN ('active', 'completed')
                   AND e.deleted_at IS NULL
             )
            RETURNING created_at
            """;
        command.Parameters.AddWithValue("id", id);
        command.Parameters.AddWithValue("tenant_id", tenantId);
        command.Parameters.AddWithValue("user_id", userId);
        command.Parameters.AddWithValue("course_id", courseId);
        var created = await command.ExecuteScalarAsync(cancellationToken);
        if (created is not DateTime createdAt)
        {
            throw new UnauthorizedAccessException("The user is not enrolled in this course.");
        }

        await transaction.CommitAsync(cancellationToken);
        return new ChatSessionResult(
            id,
            courseId,
            null,
            new DateTimeOffset(DateTime.SpecifyKind(createdAt, DateTimeKind.Utc)));
    }

    public async Task<AcceptedQuestionResult> AcceptQuestionAsync(
        Guid tenantId,
        Guid userId,
        Guid sessionId,
        Guid clientMessageId,
        string question,
        string? correlationId,
        CancellationToken cancellationToken)
    {
        var normalized = question.Trim();
        if (normalized.Length is < 1 or > 2_000)
        {
            throw new ArgumentOutOfRangeException(nameof(question));
        }

        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var transaction = await PostgresTenantSession.BeginAsync(
            connection,
            tenantId,
            userId,
            cancellationToken);

        Guid courseId;
        await using (var lockSession = connection.CreateCommand())
        {
            lockSession.Transaction = transaction;
            lockSession.CommandText = """
                SELECT course_id
                  FROM ai.chat_sessions
                 WHERE tenant_id = @tenant_id
                   AND id = @session_id
                   AND user_id = @user_id
                   AND status = 'active'
                   AND deleted_at IS NULL
                 FOR UPDATE
                """;
            lockSession.Parameters.AddWithValue("tenant_id", tenantId);
            lockSession.Parameters.AddWithValue("session_id", sessionId);
            lockSession.Parameters.AddWithValue("user_id", userId);
            var value = await lockSession.ExecuteScalarAsync(cancellationToken);
            courseId = value is Guid id
                ? id
                : throw new KeyNotFoundException("The active chat session was not found.");
        }

        var replay = await FindReplayAsync(
            connection,
            transaction,
            tenantId,
            sessionId,
            clientMessageId,
            cancellationToken);
        if (replay is not null)
        {
            await transaction.CommitAsync(cancellationToken);
            return replay;
        }

        var sequence = await NextSequenceAsync(
            connection,
            transaction,
            tenantId,
            sessionId,
            cancellationToken);
        var userMessageId = Guid.NewGuid();
        var assistantMessageId = Guid.NewGuid();

        await InsertMessageAsync(
            connection,
            transaction,
            userMessageId,
            tenantId,
            sessionId,
            sequence,
            clientMessageId,
            "user",
            normalized,
            "complete",
            cancellationToken);
        await InsertMessageAsync(
            connection,
            transaction,
            assistantMessageId,
            tenantId,
            sessionId,
            sequence + 1,
            null,
            "assistant",
            PendingContent,
            "pending",
            cancellationToken);

        var outboxId = Guid.NewGuid();
        var payload = JsonSerializer.Serialize(new
        {
            tenantId,
            userId,
            courseId,
            sessionId,
            userMessageId,
            assistantMessageId,
            question = normalized
        });
        await using (var outbox = connection.CreateCommand())
        {
            outbox.Transaction = transaction;
            outbox.CommandText = """
                INSERT INTO integration.outbox_messages
                    (id, tenant_id, aggregate_type, aggregate_id, event_type,
                     event_version, payload, headers, correlation_id, causation_id)
                VALUES
                    (@id, @tenant_id, 'chat_session', @aggregate_id,
                     'rag.answer.requested.v1', 1, @payload,
                     jsonb_build_object('contentType', 'application/json'),
                     @correlation_id, @causation_id)
                """;
            outbox.Parameters.AddWithValue("id", outboxId);
            outbox.Parameters.AddWithValue("tenant_id", tenantId);
            outbox.Parameters.AddWithValue("aggregate_id", sessionId);
            outbox.Parameters.AddWithValue("payload", NpgsqlDbType.Jsonb, payload);
            outbox.Parameters.AddWithValue(
                "correlation_id",
                (object?)correlationId ?? DBNull.Value);
            outbox.Parameters.AddWithValue("causation_id", userMessageId);
            await outbox.ExecuteNonQueryAsync(cancellationToken);
        }

        await using (var updateSession = connection.CreateCommand())
        {
            updateSession.Transaction = transaction;
            updateSession.CommandText = """
                UPDATE ai.chat_sessions
                   SET last_message_at = clock_timestamp()
                 WHERE tenant_id = @tenant_id AND id = @session_id
                """;
            updateSession.Parameters.AddWithValue("tenant_id", tenantId);
            updateSession.Parameters.AddWithValue("session_id", sessionId);
            await updateSession.ExecuteNonQueryAsync(cancellationToken);
        }

        await transaction.CommitAsync(cancellationToken);
        return new AcceptedQuestionResult(userMessageId, assistantMessageId, false);
    }

    public async Task<ChatAnswerSnapshot> GetAnswerAsync(
        Guid tenantId,
        Guid userId,
        Guid sessionId,
        Guid assistantMessageId,
        CancellationToken cancellationToken)
    {
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var transaction = await PostgresTenantSession.BeginAsync(
            connection,
            tenantId,
            userId,
            cancellationToken);
        string status;
        string content;
        GroundingStatus? grounding;
        string? failureCode;
        string? safeDetail;
        await using (var message = connection.CreateCommand())
        {
            message.Transaction = transaction;
            message.CommandText = """
                SELECT m.status, m.content, m.grounding_status,
                       m.failure_code, m.failure_detail_safe
                  FROM ai.chat_messages m
                  JOIN ai.chat_sessions s
                    ON s.tenant_id = m.tenant_id AND s.id = m.session_id
                 WHERE m.tenant_id = @tenant_id
                   AND m.id = @message_id
                   AND m.session_id = @session_id
                   AND m.role = 'assistant'
                   AND m.deleted_at IS NULL
                   AND s.user_id = @user_id
                   AND s.deleted_at IS NULL
                """;
            message.Parameters.AddWithValue("tenant_id", tenantId);
            message.Parameters.AddWithValue("message_id", assistantMessageId);
            message.Parameters.AddWithValue("session_id", sessionId);
            message.Parameters.AddWithValue("user_id", userId);
            await using var reader = await message.ExecuteReaderAsync(cancellationToken);
            if (!await reader.ReadAsync(cancellationToken))
            {
                throw new KeyNotFoundException("The assistant message was not found.");
            }

            status = reader.GetString(0);
            content = reader.GetString(1);
            grounding = reader.IsDBNull(2) ? null : ParseGrounding(reader.GetString(2));
            failureCode = reader.IsDBNull(3) ? null : reader.GetString(3);
            safeDetail = reader.IsDBNull(4) ? null : reader.GetString(4);
        }

        var citations = new List<AnswerCitation>();
        await using (var queryCitations = connection.CreateCommand())
        {
            queryCitations.Transaction = transaction;
            queryCitations.CommandText = """
                SELECT mc.id::text, dc.search_document_key, mc.document_id,
                       mc.page_start, mc.citation_label
                  FROM ai.message_citations mc
                  JOIN documents.document_chunks dc
                    ON dc.tenant_id = mc.tenant_id AND dc.id = mc.chunk_id
                 WHERE mc.tenant_id = @tenant_id
                   AND mc.message_id = @message_id
                 ORDER BY mc.ordinal
                """;
            queryCitations.Parameters.AddWithValue("tenant_id", tenantId);
            queryCitations.Parameters.AddWithValue("message_id", assistantMessageId);
            await using var reader = await queryCitations.ExecuteReaderAsync(cancellationToken);
            while (await reader.ReadAsync(cancellationToken))
            {
                citations.Add(new AnswerCitation(
                    reader.GetString(0),
                    reader.GetString(1),
                    reader.GetGuid(2),
                    reader.GetInt32(3),
                    reader.GetString(4)));
            }
        }

        await transaction.CommitAsync(cancellationToken);
        return new ChatAnswerSnapshot(
            assistantMessageId,
            status,
            content,
            grounding,
            citations,
            failureCode,
            safeDetail);
    }

    private static async Task<AcceptedQuestionResult?> FindReplayAsync(
        NpgsqlConnection connection,
        NpgsqlTransaction transaction,
        Guid tenantId,
        Guid sessionId,
        Guid clientMessageId,
        CancellationToken cancellationToken)
    {
        await using var command = connection.CreateCommand();
        command.Transaction = transaction;
        command.CommandText = """
            SELECT user_message.id, assistant_message.id
              FROM ai.chat_messages user_message
              JOIN ai.chat_messages assistant_message
                ON assistant_message.tenant_id = user_message.tenant_id
               AND assistant_message.session_id = user_message.session_id
               AND assistant_message.sequence_number = user_message.sequence_number + 1
               AND assistant_message.role = 'assistant'
             WHERE user_message.tenant_id = @tenant_id
               AND user_message.session_id = @session_id
               AND user_message.client_message_id = @client_message_id
               AND user_message.role = 'user'
               AND user_message.deleted_at IS NULL
               AND assistant_message.deleted_at IS NULL
            """;
        command.Parameters.AddWithValue("tenant_id", tenantId);
        command.Parameters.AddWithValue("session_id", sessionId);
        command.Parameters.AddWithValue("client_message_id", clientMessageId);
        await using var reader = await command.ExecuteReaderAsync(cancellationToken);
        return await reader.ReadAsync(cancellationToken)
            ? new AcceptedQuestionResult(reader.GetGuid(0), reader.GetGuid(1), true)
            : null;
    }

    private static async Task<int> NextSequenceAsync(
        NpgsqlConnection connection,
        NpgsqlTransaction transaction,
        Guid tenantId,
        Guid sessionId,
        CancellationToken cancellationToken)
    {
        await using var command = connection.CreateCommand();
        command.Transaction = transaction;
        command.CommandText = """
            SELECT COALESCE(MAX(sequence_number), 0) + 1
              FROM ai.chat_messages
             WHERE tenant_id = @tenant_id AND session_id = @session_id
            """;
        command.Parameters.AddWithValue("tenant_id", tenantId);
        command.Parameters.AddWithValue("session_id", sessionId);
        return (int)(await command.ExecuteScalarAsync(cancellationToken) ?? 1);
    }

    private static async Task InsertMessageAsync(
        NpgsqlConnection connection,
        NpgsqlTransaction transaction,
        Guid id,
        Guid tenantId,
        Guid sessionId,
        int sequence,
        Guid? clientMessageId,
        string role,
        string content,
        string status,
        CancellationToken cancellationToken)
    {
        await using var command = connection.CreateCommand();
        command.Transaction = transaction;
        command.CommandText = """
            INSERT INTO ai.chat_messages
                (id, tenant_id, session_id, sequence_number, client_message_id,
                 role, content, content_sha256, status, completed_at)
            VALUES
                (@id, @tenant_id, @session_id, @sequence, @client_message_id,
                 @role, @content, @content_sha256, @status,
                 CASE WHEN @status = 'complete' THEN clock_timestamp() ELSE NULL END)
            """;
        command.Parameters.AddWithValue("id", id);
        command.Parameters.AddWithValue("tenant_id", tenantId);
        command.Parameters.AddWithValue("session_id", sessionId);
        command.Parameters.AddWithValue("sequence", sequence);
        command.Parameters.AddWithValue(
            "client_message_id",
            (object?)clientMessageId ?? DBNull.Value);
        command.Parameters.AddWithValue("role", role);
        command.Parameters.AddWithValue("content", content);
        command.Parameters.AddWithValue(
            "content_sha256",
            SHA256.HashData(Encoding.UTF8.GetBytes(content)));
        command.Parameters.AddWithValue("status", status);
        await command.ExecuteNonQueryAsync(cancellationToken);
    }

    private static GroundingStatus ParseGrounding(string value) => value switch
    {
        "grounded" => GroundingStatus.Grounded,
        "conflicting_evidence" => GroundingStatus.ConflictingEvidence,
        "not_applicable" => GroundingStatus.NotApplicable,
        _ => GroundingStatus.InsufficientEvidence
    };
}
