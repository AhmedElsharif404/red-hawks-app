namespace RedHawks.Api;

public static class SecurityHeaders
{
    public static async Task ApplyAsync(HttpContext context, RequestDelegate next)
    {
        context.Response.OnStarting(() =>
        {
            context.Response.Headers.XContentTypeOptions = "nosniff";
            context.Response.Headers.XFrameOptions = "DENY";
            context.Response.Headers["Referrer-Policy"] = "no-referrer";
            context.Response.Headers["Content-Security-Policy"] =
                "default-src 'none'; frame-ancestors 'none'; base-uri 'none'";
            context.Response.Headers.Append(
                "Permissions-Policy",
                "camera=(), microphone=(), geolocation=(), payment=()");
            context.Response.Headers.CacheControl = "no-store";
            context.Response.Headers.Pragma = "no-cache";
            context.Response.Headers.Append("X-Correlation-ID", context.TraceIdentifier);
            return Task.CompletedTask;
        });
        await next(context);
    }
}
