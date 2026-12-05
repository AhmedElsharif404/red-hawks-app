using System.Security.Claims;
using System.Threading.RateLimiting;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.Diagnostics.HealthChecks;
using Microsoft.AspNetCore.HttpOverrides;
using Microsoft.AspNetCore.RateLimiting;
using Microsoft.IdentityModel.Tokens;
using RedHawks.Api;
using RedHawks.Infrastructure;

var builder = WebApplication.CreateBuilder(args);
builder.WebHost.ConfigureKestrel(options =>
    options.Limits.MaxRequestBodySize = 1_048_576);
builder.Services.AddProblemDetails();
builder.Services.AddExceptionHandler<ApiExceptionHandler>();
builder.Services.AddOpenApi();
builder.Services.AddRedHawksRag(builder.Configuration);
builder.Services.AddHealthChecks()
    .AddCheck<PostgresHealthCheck>("postgres", tags: ["ready"]);

var identityOptions = builder.Configuration
    .GetRequiredSection(IdentityOptions.SectionName)
    .Get<IdentityOptions>()
    ?? throw new InvalidOperationException("Identity configuration is required.");
identityOptions.Validate();
builder.Services.AddSingleton(identityOptions);
builder.Services
    .AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(options =>
    {
        options.Authority = identityOptions.Authority;
        options.Audience = identityOptions.Audience;
        options.RequireHttpsMetadata = true;
        options.MapInboundClaims = false;
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuer = true,
            ValidateAudience = true,
            ValidateLifetime = true,
            ValidateIssuerSigningKey = true,
            ClockSkew = TimeSpan.FromMinutes(2),
            NameClaimType = "name",
            RoleClaimType = "roles"
        };
        options.Events = new JwtBearerEvents
        {
            OnTokenValidated = context =>
            {
                if (!RequestIdentity.TryCreate(
                        context.Principal,
                        identityOptions,
                        out _))
                {
                    context.Fail("Required Red Hawks identity claims are missing or invalid.");
                }

                return Task.CompletedTask;
            }
        };
    });
builder.Services.AddAuthorizationBuilder()
    .AddPolicy(AuthorizationPolicies.Student, policy => policy
        .RequireAuthenticatedUser()
        .RequireAssertion(context => HasScope(
            context.User,
            identityOptions.RequiredScope)));
builder.Services.AddRateLimiter(options =>
{
    options.RejectionStatusCode = StatusCodes.Status429TooManyRequests;
    options.OnRejected = async (context, cancellationToken) =>
    {
        context.HttpContext.Response.ContentType = "application/problem+json";
        context.HttpContext.Response.Headers.RetryAfter = "60";
        await context.HttpContext.Response.WriteAsJsonAsync(
            new
            {
                type = "https://httpstatuses.com/429",
                title = "Too many requests",
                status = StatusCodes.Status429TooManyRequests,
                detail = "The AI request limit was reached. Wait before trying again.",
                traceId = context.HttpContext.TraceIdentifier
            },
            cancellationToken);
    };
    options.AddPolicy(RateLimitPolicies.AiChat, context =>
        RateLimitPartition.GetSlidingWindowLimiter(
            PartitionKey(context.User, identityOptions, context),
            _ => new SlidingWindowRateLimiterOptions
            {
                PermitLimit = 20,
                Window = TimeSpan.FromMinutes(1),
                SegmentsPerWindow = 4,
                QueueLimit = 0,
                AutoReplenishment = true
            }));
});

var app = builder.Build();
if (app.Environment.IsDevelopment())
{
    app.MapOpenApi();
}
else
{
    app.UseHsts();
}

app.UseForwardedHeaders(new ForwardedHeadersOptions
{
    ForwardedHeaders = ForwardedHeaders.XForwardedFor | ForwardedHeaders.XForwardedProto,
    ForwardLimit = 1
});
app.UseExceptionHandler();
app.UseHttpsRedirection();
app.Use(SecurityHeaders.ApplyAsync);
app.UseAuthentication();
app.UseAuthorization();
app.UseRateLimiter();

app.MapHealthChecks("/health/live", new HealthCheckOptions
{
    Predicate = _ => false
}).AllowAnonymous();
app.MapHealthChecks("/health/ready", new HealthCheckOptions
{
    Predicate = registration => registration.Tags.Contains("ready")
}).AllowAnonymous();
app.MapChatEndpoints();

app.Run();

static bool HasScope(ClaimsPrincipal principal, string requiredScope) =>
    principal.FindAll("scp")
        .SelectMany(claim => claim.Value.Split(' ', StringSplitOptions.RemoveEmptyEntries))
        .Contains(requiredScope, StringComparer.Ordinal);

static string PartitionKey(
    ClaimsPrincipal principal,
    IdentityOptions options,
    HttpContext context)
{
    var tenant = principal.FindFirstValue(options.TenantIdClaim);
    var user = principal.FindFirstValue(options.UserIdClaim);
    return tenant is not null && user is not null
        ? $"{tenant}:{user}"
        : context.Connection.RemoteIpAddress?.ToString() ?? "anonymous";
}

public partial class Program;
