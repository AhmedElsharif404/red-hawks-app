var builder = WebApplication.CreateBuilder(args);

// Prompt 4 resume point: replace this bootstrap with the authenticated RAG
// endpoints documented in HANDOVER.md. The previous template is intentionally
// kept buildable in this checkpoint because the API edit was interrupted.
var app = builder.Build();

app.UseHttpsRedirection();
app.MapGet("/health/live", () => Results.Ok(new { status = "healthy" }));

app.Run();

public partial class Program;

