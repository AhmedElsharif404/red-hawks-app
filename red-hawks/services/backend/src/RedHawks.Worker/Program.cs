using Azure.Identity;
using Azure.Messaging.ServiceBus;
using Microsoft.AspNetCore.Diagnostics.HealthChecks;
using RedHawks.Infrastructure;
using RedHawks.Worker;

var builder = WebApplication.CreateBuilder(args);
builder.WebHost.ConfigureKestrel(options => options.Limits.MaxRequestBodySize = 0);
builder.Services.AddRedHawksRag(builder.Configuration);
builder.Services.AddHealthChecks()
    .AddCheck<WorkerPostgresHealthCheck>("postgres", tags: ["ready"]);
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

var app = builder.Build();
app.MapHealthChecks("/health/live", new HealthCheckOptions
{
    Predicate = _ => false
});
app.MapHealthChecks("/health/ready", new HealthCheckOptions
{
    Predicate = registration => registration.Tags.Contains("ready")
});
app.Run();
