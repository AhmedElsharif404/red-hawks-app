using System.Text.Json;
using Azure.Messaging.ServiceBus;
using Microsoft.Extensions.DependencyInjection;
using RedHawks.Application.Rag;

namespace RedHawks.Worker;

public sealed class RagMessageProcessor(
    ServiceBusClient serviceBusClient,
    ServiceBusOptions options,
    IServiceScopeFactory scopeFactory,
    InboxStore inboxStore,
    ILogger<RagMessageProcessor> logger) : BackgroundService
{
    private static readonly JsonSerializerOptions JsonOptions = new(JsonSerializerDefaults.Web);
    private ServiceBusProcessor? _processor;

    protected override async Task ExecuteAsync(CancellationToken stoppingToken)
    {
        _processor = serviceBusClient.CreateProcessor(
            options.TopicName,
            options.SubscriptionName,
            new ServiceBusProcessorOptions
            {
                AutoCompleteMessages = false,
                MaxConcurrentCalls = options.MaxConcurrentCalls,
                MaxAutoLockRenewalDuration = TimeSpan.FromMinutes(10),
                PrefetchCount = options.MaxConcurrentCalls * 2
            });
        _processor.ProcessMessageAsync += ProcessAsync;
        _processor.ProcessErrorAsync += ErrorAsync;
        await _processor.StartProcessingAsync(stoppingToken);
        try
        {
            await Task.Delay(Timeout.InfiniteTimeSpan, stoppingToken);
        }
        catch (OperationCanceledException) when (stoppingToken.IsCancellationRequested)
        {
            // Normal host shutdown.
        }
        finally
        {
            await _processor.StopProcessingAsync(CancellationToken.None);
        }
    }

    public override async Task StopAsync(CancellationToken cancellationToken)
    {
        if (_processor is not null)
        {
            await _processor.DisposeAsync();
        }

        await base.StopAsync(cancellationToken);
    }

    private async Task ProcessAsync(ProcessMessageEventArgs args)
    {
        if (!Guid.TryParse(args.Message.MessageId, out var messageId))
        {
            await args.DeadLetterMessageAsync(
                args.Message,
                "INVALID_MESSAGE_ID",
                "MessageId must be a UUID.");
            return;
        }

        var tenantId = ReadTenantId(args.Message);
        if (!await inboxStore.TryBeginAsync(
                messageId,
                tenantId,
                args.Message.Subject,
                args.CancellationToken))
        {
            await args.CompleteMessageAsync(args.Message, args.CancellationToken);
            return;
        }

        try
        {
            await using var scope = scopeFactory.CreateAsyncScope();
            switch (args.Message.Subject)
            {
                case "rag.answer.requested.v1":
                {
                    var command = Deserialize<AskSyllabusCommand>(args.Message);
                    if (tenantId is null || command.TenantId != tenantId)
                    {
                        throw new InvalidDataException("Message tenant does not match its payload.");
                    }

                    await scope.ServiceProvider
                        .GetRequiredService<SyllabusQuestionService>()
                        .AskAsync(command, args.CancellationToken);
                    break;
                }
                case "syllabus.extraction.requested.v1":
                {
                    var command = Deserialize<ExtractionRequested>(args.Message);
                    if (tenantId is null || command.TenantId != tenantId)
                    {
                        throw new InvalidDataException("Message tenant does not match its payload.");
                    }

                    await scope.ServiceProvider
                        .GetRequiredService<SyllabusIngestionService>()
                        .ExecuteAsync(
                            command.TenantId,
                            command.ExtractionRunId,
                            args.CancellationToken);
                    break;
                }
                default:
                    await args.DeadLetterMessageAsync(
                        args.Message,
                        "UNSUPPORTED_EVENT_TYPE",
                        "The RAG worker does not support this event type.",
                        args.CancellationToken);
                    await inboxStore.FailAsync(
                        messageId,
                        "UNSUPPORTED_EVENT_TYPE",
                        args.CancellationToken);
                    return;
            }

            await inboxStore.CompleteAsync(messageId, args.CancellationToken);
            await args.CompleteMessageAsync(args.Message, args.CancellationToken);
        }
        catch (JsonException exception)
        {
            logger.LogWarning(
                exception,
                "Dead-lettering malformed RAG message {MessageId}",
                messageId);
            await inboxStore.FailAsync(messageId, "INVALID_PAYLOAD", args.CancellationToken);
            await args.DeadLetterMessageAsync(
                args.Message,
                "INVALID_PAYLOAD",
                "The message payload is not valid.",
                args.CancellationToken);
        }
        catch (Exception exception) when (!args.CancellationToken.IsCancellationRequested)
        {
            logger.LogError(
                exception,
                "RAG message {MessageId} failed on delivery {DeliveryCount}",
                messageId,
                args.Message.DeliveryCount);
            await inboxStore.FailAsync(messageId, "PROCESSING_FAILED", args.CancellationToken);
            if (args.Message.DeliveryCount >= 5)
            {
                await args.DeadLetterMessageAsync(
                    args.Message,
                    "PROCESSING_FAILED",
                    "Processing failed after the maximum delivery attempts.",
                    args.CancellationToken);
            }
            else
            {
                await args.AbandonMessageAsync(
                    args.Message,
                    cancellationToken: args.CancellationToken);
            }
        }
    }

    private Task ErrorAsync(ProcessErrorEventArgs args)
    {
        logger.LogError(
            args.Exception,
            "Service Bus processor error in {ErrorSource} for {EntityPath}",
            args.ErrorSource,
            args.EntityPath);
        return Task.CompletedTask;
    }

    private static Guid? ReadTenantId(ServiceBusReceivedMessage message)
    {
        if (!message.ApplicationProperties.TryGetValue("tenantId", out var value) ||
            !Guid.TryParse(Convert.ToString(value), out var tenantId))
        {
            return null;
        }

        return tenantId;
    }

    private static T Deserialize<T>(ServiceBusReceivedMessage message) =>
        message.Body.ToObjectFromJson<T>(JsonOptions)
        ?? throw new JsonException("The message payload was empty.");

    private sealed record ExtractionRequested(Guid TenantId, Guid ExtractionRunId);
}
