using Azure.Identity;
using Azure.Messaging.ServiceBus;
using RedHawks.Infrastructure;
using RedHawks.Worker;

var builder = Host.CreateApplicationBuilder(args);
builder.Services.AddRedHawksRag(builder.Configuration);
var messaging = builder.Configuration
    .GetRequiredSection(ServiceBusOptions.SectionName)
    .Get<ServiceBusOptions>()
    ?? throw new InvalidOperationException("ServiceBus configuration is required.");
messaging.Validate();
builder.Services.AddSingleton(messaging);
builder.Services.AddSingleton(serviceProvider => new ServiceBusClient(
    messaging.FullyQualifiedNamespace,
    serviceProvider.GetRequiredService<DefaultAzureCredential>(),
    new ServiceBusClientOptions
    {
        TransportType = ServiceBusTransportType.AmqpWebSockets
    }));
builder.Services.AddSingleton<InboxStore>();
builder.Services.AddHostedService<OutboxPublisher>();
builder.Services.AddHostedService<RagMessageProcessor>();

var host = builder.Build();
host.Run();
