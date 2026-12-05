namespace RedHawks.Worker;

public sealed class ServiceBusOptions
{
    public const string SectionName = "ServiceBus";

    public required string FullyQualifiedNamespace { get; init; }
    public string TopicName { get; init; } = "domain-events";
    public string SubscriptionName { get; init; } = "rag-worker";
    public int MaxConcurrentCalls { get; init; } = 8;

    public void Validate()
    {
        if (string.IsNullOrWhiteSpace(FullyQualifiedNamespace) ||
            !FullyQualifiedNamespace.EndsWith(
                ".servicebus.windows.net",
                StringComparison.OrdinalIgnoreCase))
        {
            throw new InvalidOperationException(
                "ServiceBus:FullyQualifiedNamespace must be an Azure Service Bus namespace hostname.");
        }

        if (string.IsNullOrWhiteSpace(TopicName) ||
            string.IsNullOrWhiteSpace(SubscriptionName) ||
            MaxConcurrentCalls is < 1 or > 64)
        {
            throw new InvalidOperationException("Service Bus topic, subscription, or concurrency is invalid.");
        }
    }
}
