using RedHawks.Infrastructure.Configuration;

namespace RedHawks.Application.Tests;

public sealed class PostgresOptionsTests
{
    [Fact]
    public void Managed_identity_accepts_passwordless_tls_connection()
    {
        var options = new PostgresOptions
        {
            AuthenticationMode = PostgresOptions.AzureManagedIdentityMode
        };

        options.Validate(
            "Host=server.postgres.database.azure.com;Database=redhawks;" +
            "Username=red-hawks-api;SSL Mode=VerifyFull");
    }

    [Fact]
    public void Managed_identity_rejects_password_in_connection_string()
    {
        var options = new PostgresOptions
        {
            AuthenticationMode = PostgresOptions.AzureManagedIdentityMode
        };

        var action = () => options.Validate(
            "Host=server.postgres.database.azure.com;Database=redhawks;" +
            "Username=red-hawks-api;Password=not-a-real-secret;SSL Mode=VerifyFull");

        Assert.Throws<InvalidOperationException>(action);
    }

    [Fact]
    public void Managed_identity_rejects_optional_tls()
    {
        var options = new PostgresOptions
        {
            AuthenticationMode = PostgresOptions.AzureManagedIdentityMode
        };

        var action = () => options.Validate(
            "Host=server.postgres.database.azure.com;Database=redhawks;" +
            "Username=red-hawks-api;SSL Mode=Prefer");

        Assert.Throws<InvalidOperationException>(action);
    }

    [Fact]
    public void Unknown_authentication_mode_is_rejected()
    {
        var options = new PostgresOptions { AuthenticationMode = "Unknown" };

        var action = () => options.Validate(
            "Host=localhost;Database=redhawks;Username=redhawks;Password=local-only");

        Assert.Throws<InvalidOperationException>(action);
    }
}
