using Azure.Messaging.ServiceBus;
using Npgsql;

namespace RedHawks.Worker;

public sealed class OutboxPublisher(
    NpgsqlDataSource dataSource,
    ServiceBusClient serviceBusClient,
    ServiceBusOptions options,
    ILogger<OutboxPublisher> logger) : BackgroundService
{
    private readonly string _owner = $"{Environment.MachineName}:{Guid.NewGuid():N}";

    protected override async Task ExecuteAsync(CancellationToken stoppingToken)
    {
        await using var sender = serviceBusClient.CreateSender(options.TopicName);
        using var timer = new PeriodicTimer(TimeSpan.FromSeconds(1));
        while (!stoppingToken.IsCancellationRequested)
        {
            var claimed = await ClaimAsync(stoppingToken);
            foreach (var message in claimed)
            {
                try
                {
                    var outgoing = new ServiceBusMessage(BinaryData.FromString(message.Payload))
                    {
                        MessageId = message.Id.ToString("D"),
                        Subject = message.EventType,
                        ContentType = "application/json",
                        CorrelationId = message.CorrelationId,
                        ApplicationProperties =
                        {
                            ["tenantId"] = message.TenantId?.ToString("D") ?? string.Empty,
                            ["eventVersion"] = message.EventVersion
                        }
                    };
                    await sender.SendMessageAsync(outgoing, stoppingToken);
                    await MarkPublishedAsync(message.Id, stoppingToken);
                }
                catch (Exception exception) when (!stoppingToken.IsCancellationRequested)
                {
                    logger.LogError(
                        exception,
                        "Failed to publish outbox message {OutboxMessageId} of type {EventType}",
                        message.Id,
                        message.EventType);
                    await ReleaseAsync(message.Id, "SERVICE_BUS_PUBLISH_FAILED", stoppingToken);
                }
            }

            if (claimed.Count == 0)
            {
                await timer.WaitForNextTickAsync(stoppingToken);
            }
        }
    }

    private async Task<IReadOnlyList<OutboxRecord>> ClaimAsync(
        CancellationToken cancellationToken)
    {
        var output = new List<OutboxRecord>();
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var transaction = await connection.BeginTransactionAsync(cancellationToken);
        await using var command = connection.CreateCommand();
        command.Transaction = transaction;
        command.CommandText = """
            WITH candidates AS (
                SELECT id
                  FROM integration.outbox_messages
                 WHERE published_at IS NULL
                   AND dead_lettered_at IS NULL
                   AND available_at <= clock_timestamp()
                   AND (locked_until IS NULL OR locked_until < clock_timestamp())
                 ORDER BY occurred_at, id
                 FOR UPDATE SKIP LOCKED
                 LIMIT 50
            )
            UPDATE integration.outbox_messages o
               SET locked_until = clock_timestamp() + interval '60 seconds',
                   lock_owner = @owner
              FROM candidates c
             WHERE o.id = c.id
            RETURNING o.id, o.tenant_id, o.event_type, o.event_version,
                      o.payload::text, o.correlation_id
            """;
        command.Parameters.AddWithValue("owner", _owner);
        await using var reader = await command.ExecuteReaderAsync(cancellationToken);
        while (await reader.ReadAsync(cancellationToken))
        {
            output.Add(new OutboxRecord(
                reader.GetGuid(0),
                reader.IsDBNull(1) ? null : reader.GetGuid(1),
                reader.GetString(2),
                reader.GetInt32(3),
                reader.GetString(4),
                reader.IsDBNull(5) ? null : reader.GetString(5)));
        }

        await reader.CloseAsync();
        await transaction.CommitAsync(cancellationToken);
        return output;
    }

    private async Task MarkPublishedAsync(Guid id, CancellationToken cancellationToken)
    {
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var command = connection.CreateCommand();
        command.CommandText = """
            UPDATE integration.outbox_messages
               SET published_at = clock_timestamp(),
                   locked_until = NULL,
                   lock_owner = NULL,
                   last_error_code = NULL,
                   last_error_safe = NULL
             WHERE id = @id AND lock_owner = @owner
            """;
        command.Parameters.AddWithValue("id", id);
        command.Parameters.AddWithValue("owner", _owner);
        await command.ExecuteNonQueryAsync(cancellationToken);
    }

    private async Task ReleaseAsync(
        Guid id,
        string errorCode,
        CancellationToken cancellationToken)
    {
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var command = connection.CreateCommand();
        command.CommandText = """
            UPDATE integration.outbox_messages
               SET attempt_count = LEAST(attempt_count + 1, 100),
                   available_at = clock_timestamp() +
                       make_interval(secs => LEAST(300, power(2, LEAST(attempt_count, 8))::integer)),
                   locked_until = NULL,
                   lock_owner = NULL,
                   last_error_code = @error_code,
                   last_error_safe = 'The event broker was temporarily unavailable.',
                   dead_lettered_at = CASE
                       WHEN attempt_count + 1 >= 12 THEN clock_timestamp()
                       ELSE dead_lettered_at
                   END
             WHERE id = @id AND lock_owner = @owner
            """;
        command.Parameters.AddWithValue("id", id);
        command.Parameters.AddWithValue("owner", _owner);
        command.Parameters.AddWithValue("error_code", errorCode);
        await command.ExecuteNonQueryAsync(cancellationToken);
    }

    private sealed record OutboxRecord(
        Guid Id,
        Guid? TenantId,
        string EventType,
        int EventVersion,
        string Payload,
        string? CorrelationId);
}
