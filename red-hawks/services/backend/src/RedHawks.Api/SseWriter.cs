using System.Text.Json;
using RedHawks.Domain.Rag;

namespace RedHawks.Api;

public static class SseWriter
{
    private static readonly JsonSerializerOptions JsonOptions = new(JsonSerializerDefaults.Web);

    public static async Task WriteAsync<T>(
        HttpResponse response,
        string eventName,
        string eventId,
        T value,
        CancellationToken cancellationToken)
    {
        var json = JsonSerializer.Serialize(value, JsonOptions);
        await response.WriteAsync($"id: {eventId}\n", cancellationToken);
        await response.WriteAsync($"event: {eventName}\n", cancellationToken);
        await response.WriteAsync($"data: {json}\n\n", cancellationToken);
        await response.Body.FlushAsync(cancellationToken);
    }

    public static string Grounding(GroundingStatus? status) => status switch
    {
        GroundingStatus.Grounded => "grounded",
        GroundingStatus.ConflictingEvidence => "conflicting_evidence",
        GroundingStatus.NotApplicable => "not_applicable",
        _ => "insufficient_evidence"
    };
}
