using Npgsql;

namespace RedHawks.Worker;

public sealed class InboxStore(NpgsqlDataSource dataSource)
{
    private const string ConsumerName = "rag-worker-v1";

    public async Task<bool> TryBeginAsync(
        Guid messageId,
        Guid? tenantId,
        string eventType,
        CancellationToken cancellationToken)
    {
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var command = connection.CreateCommand();
        command.CommandText = """
            INSERT INTO integration.inbox_messages
                (consumer_name, message_id, tenant_id, event_type, expires_at)
            VALUES
                (@consumer, @message_id, @tenant_id, @event_type,
                 clock_timestamp() + interval '30 days')
            ON CONFLICT (consumer_name, message_id) DO UPDATE
                SET received_at = clock_timestamp(),
                    result = 'processing',
                    attempt_count = LEAST(integration.inbox_messages.attempt_count + 1, 100),
                    processed_at = NULL,
                    last_error_code = NULL,
                    expires_at = clock_timestamp() + interval '30 days'
              WHERE integration.inbox_messages.result <> 'completed'
            RETURNING true
            """;
        command.Parameters.AddWithValue("consumer", ConsumerName);
        command.Parameters.AddWithValue("message_id", messageId);
        command.Parameters.AddWithValue("tenant_id", (object?)tenantId ?? DBNull.Value);
        command.Parameters.AddWithValue("event_type", eventType);
        return await command.ExecuteScalarAsync(cancellationToken) is true;
    }

    public Task CompleteAsync(Guid messageId, CancellationToken cancellationToken) =>
        FinishAsync(messageId, "completed", null, cancellationToken);

    public Task FailAsync(
        Guid messageId,
        string errorCode,
        CancellationToken cancellationToken) =>
        FinishAsync(messageId, "failed", errorCode, cancellationToken);

    private async Task FinishAsync(
        Guid messageId,
        string result,
        string? errorCode,
        CancellationToken cancellationToken)
    {
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var command = connection.CreateCommand();
        command.CommandText = """
            UPDATE integration.inbox_messages
               SET result = @result,
                   processed_at = clock_timestamp(),
                   last_error_code = @error_code
             WHERE consumer_name = @consumer AND message_id = @message_id
            """;
        command.Parameters.AddWithValue("result", result);
        command.Parameters.AddWithValue("error_code", (object?)errorCode ?? DBNull.Value);
        command.Parameters.AddWithValue("consumer", ConsumerName);
        command.Parameters.AddWithValue("message_id", messageId);
        await command.ExecuteNonQueryAsync(cancellationToken);
    }
}
