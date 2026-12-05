using Azure.AI.DocumentIntelligence;
using Azure.AI.OpenAI;
using Azure.Identity;
using Azure.Core;
using Azure.Search.Documents;
using Azure.Storage.Blobs;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Npgsql;
using RedHawks.Application.Rag;
using RedHawks.Infrastructure.Configuration;
using RedHawks.Infrastructure.Persistence;
using RedHawks.Infrastructure.Rag;

namespace RedHawks.Infrastructure;

public static class DependencyInjection
{
    public static IServiceCollection AddRedHawksRag(
        this IServiceCollection services,
        IConfiguration configuration)
    {
        var azureAi = configuration
            .GetRequiredSection(AzureAiOptions.SectionName)
            .Get<AzureAiOptions>()
            ?? throw new InvalidOperationException("AzureAi configuration is required.");
        var rag = configuration
            .GetRequiredSection(RagOptions.SectionName)
            .Get<RagOptions>()
            ?? throw new InvalidOperationException("Rag configuration is required.");
        azureAi.Validate();
        rag.Validate();

        var connectionString = configuration.GetConnectionString("Postgres");
        if (string.IsNullOrWhiteSpace(connectionString))
        {
            throw new InvalidOperationException("ConnectionStrings:Postgres is required.");
        }

        var postgres = configuration
            .GetSection(PostgresOptions.SectionName)
            .Get<PostgresOptions>()
            ?? new PostgresOptions();
        postgres.Validate(connectionString);

        services.AddSingleton(azureAi);
        services.AddSingleton(rag);
        services.AddSingleton(postgres);
        services.AddSingleton(_ => new DefaultAzureCredential(
            new DefaultAzureCredentialOptions
            {
                ExcludeInteractiveBrowserCredential = true
            }));
        services.AddSingleton(serviceProvider => new AzureOpenAIClient(
            new Uri(azureAi.OpenAiEndpoint),
            serviceProvider.GetRequiredService<DefaultAzureCredential>()));
        services.AddSingleton(serviceProvider => new DocumentIntelligenceClient(
            new Uri(azureAi.DocumentIntelligenceEndpoint),
            serviceProvider.GetRequiredService<DefaultAzureCredential>()));
        services.AddSingleton(serviceProvider => new SearchClient(
            new Uri(azureAi.SearchEndpoint),
            azureAi.SearchIndexName,
            serviceProvider.GetRequiredService<DefaultAzureCredential>()));
        services.AddSingleton(serviceProvider => new BlobServiceClient(
            new Uri(azureAi.BlobServiceEndpoint),
            serviceProvider.GetRequiredService<DefaultAzureCredential>()));
        services.AddSingleton(serviceProvider =>
        {
            var dataSourceBuilder = new NpgsqlDataSourceBuilder(connectionString);
            if (postgres.UsesAzureManagedIdentity)
            {
                dataSourceBuilder.UsePeriodicPasswordProvider(
                    async (_, cancellationToken) =>
                    {
                        var token = await serviceProvider
                            .GetRequiredService<DefaultAzureCredential>()
                            .GetTokenAsync(
                                new TokenRequestContext(
                                    ["https://ossrdbms-aad.database.windows.net/.default"]),
                                cancellationToken);
                        return token.Token;
                    },
                    TimeSpan.FromMinutes(postgres.AccessTokenRefreshMinutes),
                    TimeSpan.FromSeconds(postgres.AccessTokenRetrySeconds));
            }

            return dataSourceBuilder.Build();
        });

        services.AddSingleton<ITokenCounter, OpenAiTokenCounter>();
        services.AddSingleton<SemanticChunker>();
        services.AddScoped<AzureBlobDocumentSource>();
        services.AddScoped<IDocumentSource>(provider =>
            provider.GetRequiredService<AzureBlobDocumentSource>());
        services.AddScoped<IMalwareScanGate>(provider =>
            provider.GetRequiredService<AzureBlobDocumentSource>());
        services.AddScoped<IDocumentLayoutExtractor, DocumentIntelligenceLayoutExtractor>();
        services.AddScoped<AzureOpenAiGateway>();
        services.AddScoped<IEmbeddingService>(provider =>
            provider.GetRequiredService<AzureOpenAiGateway>());
        services.AddScoped<IAcademicFactExtractor>(provider =>
            provider.GetRequiredService<AzureOpenAiGateway>());
        services.AddScoped<IAnswerGenerator>(provider =>
            provider.GetRequiredService<AzureOpenAiGateway>());
        services.AddScoped<IRagSearchIndex, AzureAiSearchIndex>();
        services.AddScoped<IRagRepository, PostgresRagRepository>();
        services.AddScoped<IChatRepository, PostgresChatRepository>();
        services.AddScoped<ICourseAccessAuthorizer, PostgresCourseAccessAuthorizer>();
        services.AddScoped<SyllabusIngestionService>();
        services.AddScoped<SyllabusQuestionService>();
        return services;
    }
}
