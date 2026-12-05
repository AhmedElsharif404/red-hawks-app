using Npgsql;
using RedHawks.Application.Rag;

namespace RedHawks.Infrastructure.Persistence;

public sealed class PostgresCourseAccessAuthorizer(
    NpgsqlDataSource dataSource) : ICourseAccessAuthorizer
{
    public async Task EnsureStudentCanReadAsync(
        Guid tenantId,
        Guid userId,
        Guid courseId,
        Guid sessionId,
        CancellationToken cancellationToken)
    {
        await using var connection = await dataSource.OpenConnectionAsync(cancellationToken);
        await using var transaction = await PostgresTenantSession.BeginAsync(
            connection,
            tenantId,
            userId,
            cancellationToken);
        await using var command = connection.CreateCommand();
        command.Transaction = transaction;
        command.CommandText = """
            SELECT EXISTS (
                SELECT 1
                FROM academics.enrollments e
                JOIN ai.chat_sessions s
                  ON s.tenant_id = e.tenant_id
                 AND s.course_id = e.course_id
                 AND s.user_id = e.user_id
                WHERE e.tenant_id = @tenant_id
                  AND e.course_id = @course_id
                  AND e.user_id = @user_id
                  AND e.status IN ('active', 'completed')
                  AND e.deleted_at IS NULL
                  AND s.id = @session_id
                  AND s.status = 'active'
                  AND s.deleted_at IS NULL
            )
            """;
        command.Parameters.AddWithValue("tenant_id", tenantId);
        command.Parameters.AddWithValue("course_id", courseId);
        command.Parameters.AddWithValue("user_id", userId);
        command.Parameters.AddWithValue("session_id", sessionId);
        var authorized = (bool)(await command.ExecuteScalarAsync(cancellationToken) ?? false);
        await transaction.CommitAsync(cancellationToken);
        if (!authorized)
        {
            throw new UnauthorizedAccessException("The user cannot access this course chat session.");
        }
    }
}
