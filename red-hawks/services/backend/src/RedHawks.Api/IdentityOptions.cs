using System.Security.Claims;

namespace RedHawks.Api;

public sealed class IdentityOptions
{
    public const string SectionName = "Identity";

    public required string Authority { get; init; }
    public required string Audience { get; init; }
    public string TenantIdClaim { get; init; } = "rh_tenant_id";
    public string UserIdClaim { get; init; } = "rh_user_id";
    public string RequiredScope { get; init; } = "redhawks.access";

    public void Validate()
    {
        if (!Uri.TryCreate(Authority, UriKind.Absolute, out var authority) ||
            authority.Scheme != Uri.UriSchemeHttps)
        {
            throw new InvalidOperationException("Identity:Authority must be an absolute HTTPS URI.");
        }

        if (string.IsNullOrWhiteSpace(Audience) ||
            string.IsNullOrWhiteSpace(TenantIdClaim) ||
            string.IsNullOrWhiteSpace(UserIdClaim) ||
            string.IsNullOrWhiteSpace(RequiredScope))
        {
            throw new InvalidOperationException("Identity audience, claim names, and required scope are required.");
        }
    }
}

public sealed record RequestIdentity(Guid TenantId, Guid UserId)
{
    public static RequestIdentity Create(
        ClaimsPrincipal principal,
        IdentityOptions options) =>
        TryCreate(principal, options, out var identity)
            ? identity!
            : throw new UnauthorizedAccessException("The authenticated identity is incomplete.");

    public static bool TryCreate(
        ClaimsPrincipal? principal,
        IdentityOptions options,
        out RequestIdentity? identity)
    {
        identity = null;
        if (principal?.Identity?.IsAuthenticated != true ||
            !Guid.TryParse(principal.FindFirstValue(options.TenantIdClaim), out var tenantId) ||
            !Guid.TryParse(principal.FindFirstValue(options.UserIdClaim), out var userId) ||
            tenantId == Guid.Empty ||
            userId == Guid.Empty)
        {
            return false;
        }

        identity = new RequestIdentity(tenantId, userId);
        return true;
    }
}

public static class AuthorizationPolicies
{
    public const string Student = "student";
}

public static class RateLimitPolicies
{
    public const string AiChat = "ai-chat";
}
