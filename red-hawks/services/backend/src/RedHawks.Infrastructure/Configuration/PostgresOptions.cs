namespace RedHawks.Infrastructure.Configuration;

public sealed class PostgresOptions
{
    public const string SectionName = "Postgres";
    public const string AzureManagedIdentityMode = "AzureManagedIdentity";
    public const string PasswordMode = "Password";

    public string AuthenticationMode { get; init; } = PasswordMode;
    public int AccessTokenRefreshMinutes { get; init; } = 45;
    public int AccessTokenRetrySeconds { get; init; } = 10;

    public bool UsesAzureManagedIdentity =>
        string.Equals(AuthenticationMode, AzureManagedIdentityMode, StringComparison.Ordinal);

    public void Validate(string connectionString)
    {
        if (!string.Equals(AuthenticationMode, PasswordMode, StringComparison.Ordinal) &&
            !UsesAzureManagedIdentity)
        {
            throw new InvalidOperationException(
                "Postgres:AuthenticationMode must be Password or AzureManagedIdentity.");
        }

        if (AccessTokenRefreshMinutes is < 5 or > 55)
        {
            throw new InvalidOperationException(
                "Postgres:AccessTokenRefreshMinutes must be between 5 and 55.");
        }

        if (AccessTokenRetrySeconds is < 1 or > 300)
        {
            throw new InvalidOperationException(
                "Postgres:AccessTokenRetrySeconds must be between 1 and 300.");
        }

        if (UsesAzureManagedIdentity)
        {
            var builder = new Npgsql.NpgsqlConnectionStringBuilder(connectionString);
            if (!string.IsNullOrEmpty(builder.Password))
            {
                throw new InvalidOperationException(
                    "Managed-identity PostgreSQL connection strings must not contain a password.");
            }

            if (string.IsNullOrWhiteSpace(builder.Username) ||
                builder.SslMode is Npgsql.SslMode.Disable or Npgsql.SslMode.Allow or Npgsql.SslMode.Prefer)
            {
                throw new InvalidOperationException(
                    "Managed-identity PostgreSQL requires a username and SSL Mode=Require or VerifyFull.");
            }
        }
    }
}
