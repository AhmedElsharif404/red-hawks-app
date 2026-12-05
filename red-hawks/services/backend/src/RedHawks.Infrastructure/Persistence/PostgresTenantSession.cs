using Npgsql;

namespace RedHawks.Infrastructure.Persistence;

internal static class PostgresTenantSession
{
    public static async Task<NpgsqlTransaction> BeginAsync(
        NpgsqlConnection connection,
        Guid tenantId,
        Guid? userId,
        CancellationToken cancellationToken)
    {
        var transaction = await connection.BeginTransactionAsync(cancellationToken);
        await using var command = connection.CreateCommand();
        command.Transaction = transaction;
        command.CommandText = """
            SELECT set_config('app.tenant_id', @tenant_id, true),
                   set_config('app.user_id', @user_id, true),
                   set_config('app.correlation_id', @correlation_id, true)
            """;
        command.Parameters.AddWithValue("tenant_id", tenantId.ToString("D"));
        command.Parameters.AddWithValue("user_id", userId?.ToString("D") ?? string.Empty);
        command.Parameters.AddWithValue("correlation_id", Guid.NewGuid().ToString("D"));
        await command.ExecuteNonQueryAsync(cancellationToken);
        return transaction;
    }
}
