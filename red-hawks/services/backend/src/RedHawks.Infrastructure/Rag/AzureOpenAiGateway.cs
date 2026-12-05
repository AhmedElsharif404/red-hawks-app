using System.Text.Json;
using Azure.AI.OpenAI;
using OpenAI.Chat;
using OpenAI.Embeddings;
using RedHawks.Application.Rag;
using RedHawks.Domain.Rag;
using RedHawks.Infrastructure.Configuration;

namespace RedHawks.Infrastructure.Rag;

public sealed class AzureOpenAiGateway :
    IEmbeddingService,
    IAcademicFactExtractor,
    IAnswerGenerator
{
    private static readonly JsonSerializerOptions JsonOptions = new(JsonSerializerDefaults.Web);

    private const string AnswerSchema = """
        {
          "type":"object",
          "properties":{
            "answer":{"type":"string"},
            "groundingStatus":{"type":"string","enum":["grounded","insufficient_evidence","conflicting_evidence","not_applicable"]},
            "citations":{"type":"array","items":{"type":"object","properties":{
              "citationId":{"type":"string"},
              "searchDocumentKey":{"type":"string"},
              "documentId":{"type":"string","format":"uuid"},
              "page":{"type":"integer","minimum":1},
              "label":{"type":"string"}
            },"required":["citationId","searchDocumentKey","documentId","page","label"],"additionalProperties":false}},
            "unsupportedClaims":{"type":"array","items":{"type":"string"}}
          },
          "required":["answer","groundingStatus","citations","unsupportedClaims"],
          "additionalProperties":false
        }
        """;

    private const string FactsSchema = """
        {
          "type":"object",
          "properties":{"facts":{"type":"array","items":{"type":"object","properties":{
            "type":{"type":"string","enum":["assignment","exam","due_date","grading_policy","office_hours"]},
            "naturalKey":{"type":"string"},
            "valueJson":{"type":"string"},
            "confidence":{"type":"number","minimum":0,"maximum":1},
            "sourcePageStart":{"type":"integer","minimum":1},
            "sourcePageEnd":{"type":"integer","minimum":1},
            "sourceText":{"type":"string"}
          },"required":["type","naturalKey","valueJson","confidence","sourcePageStart","sourcePageEnd","sourceText"],"additionalProperties":false}}},
          "required":["facts"],
          "additionalProperties":false
        }
        """;

    private readonly ChatClient _chatClient;
    private readonly EmbeddingClient _embeddingClient;
    private readonly ITokenCounter _tokenCounter;
    private readonly AzureAiOptions _options;

    public AzureOpenAiGateway(
        AzureOpenAIClient client,
        ITokenCounter tokenCounter,
        AzureAiOptions options)
    {
        _chatClient = client.GetChatClient(options.ChatDeployment);
        _embeddingClient = client.GetEmbeddingClient(options.EmbeddingDeployment);
        _tokenCounter = tokenCounter;
        _options = options;
    }

    public string DeploymentName => _options.ChatDeployment;

    public async Task<IReadOnlyList<IReadOnlyList<float>>> EmbedAsync(
        IReadOnlyList<string> inputs,
        CancellationToken cancellationToken)
    {
        if (inputs.Count is 0 or > 64)
        {
            throw new ArgumentOutOfRangeException(nameof(inputs));
        }

        var response = await _embeddingClient.GenerateEmbeddingsAsync(
            inputs,
            new EmbeddingGenerationOptions { Dimensions = _options.EmbeddingDimensions },
            cancellationToken);
        return response.Value
            .Select(embedding => (IReadOnlyList<float>)embedding.ToFloats().ToArray())
            .ToArray();
    }

    public async Task<GroundedAnswerDraft> GenerateAsync(
        AnswerGenerationRequest request,
        CancellationToken cancellationToken)
    {
        var userPrompt = $"""
            <student_question>
            {request.Question}
            </student_question>
            <authorized_syllabus_evidence>
            {request.Evidence}
            </authorized_syllabus_evidence>
            """;
        var json = await CompleteStructuredAsync(
            PromptTemplates.AnswerSystem,
            userPrompt,
            "syllabus_answer",
            AnswerSchema,
            1_500,
            cancellationToken);
        var payload = JsonSerializer.Deserialize<AnswerPayload>(json, JsonOptions)
            ?? throw new InvalidDataException("Answer model returned an empty payload.");
        return new GroundedAnswerDraft(
            payload.Answer,
            ParseGrounding(payload.GroundingStatus),
            payload.Citations
                .Select(citation => new AnswerCitation(
                    citation.CitationId,
                    citation.SearchDocumentKey,
                    citation.DocumentId,
                    citation.Page,
                    citation.Label))
                .ToArray(),
            payload.UnsupportedClaims);
    }

    public async Task<IReadOnlyList<ExtractedAcademicFact>> ExtractAsync(
        FactExtractionRequest request,
        CancellationToken cancellationToken)
    {
        var output = new List<ExtractedAcademicFact>();
        foreach (var batch in PageBatches(request.Pages, 18_000))
        {
            var evidence = string.Join(
                "\n\n",
                batch.Select(page => $"<page number=\"{page.PageNumber}\">\n{page.Text}\n</page>"));
            var json = await CompleteStructuredAsync(
                PromptTemplates.FactExtractionSystem,
                evidence,
                "syllabus_facts",
                FactsSchema,
                4_000,
                cancellationToken);
            var payload = JsonSerializer.Deserialize<FactsPayload>(json, JsonOptions)
                ?? throw new InvalidDataException("Fact extraction model returned an empty payload.");
            output.AddRange(payload.Facts.Select(ToFact));
        }

        return output
            .Where(fact => fact.SourcePageEnd >= fact.SourcePageStart)
            .GroupBy(fact => (fact.Type, fact.NaturalKey), FactKeyComparer.Instance)
            .Select(group => group.OrderByDescending(fact => fact.Confidence).First())
            .ToArray();
    }

    private async Task<string> CompleteStructuredAsync(
        string systemPrompt,
        string userPrompt,
        string schemaName,
        string schema,
        int maximumOutputTokens,
        CancellationToken cancellationToken)
    {
        var options = new ChatCompletionOptions
        {
            MaxOutputTokenCount = maximumOutputTokens,
            Temperature = 0,
            ResponseFormat = ChatResponseFormat.CreateJsonSchemaFormat(
                schemaName,
                BinaryData.FromString(schema),
                jsonSchemaIsStrict: true)
        };
        var completion = await _chatClient.CompleteChatAsync(
            [new SystemChatMessage(systemPrompt), new UserChatMessage(userPrompt)],
            options,
            cancellationToken);
        var text = completion.Value.Content.FirstOrDefault()?.Text;
        return string.IsNullOrWhiteSpace(text)
            ? throw new InvalidDataException("Azure OpenAI returned no structured content.")
            : text;
    }

    private IEnumerable<IReadOnlyList<ExtractedPage>> PageBatches(
        IReadOnlyList<ExtractedPage> pages,
        int tokenBudget)
    {
        var batch = new List<ExtractedPage>();
        var tokens = 0;
        foreach (var page in pages.OrderBy(page => page.PageNumber))
        {
            var pageTokens = _tokenCounter.Count(page.Text);
            if (batch.Count > 0 && tokens + pageTokens > tokenBudget)
            {
                yield return batch.ToArray();
                batch.Clear();
                tokens = 0;
            }

            batch.Add(page);
            tokens += pageTokens;
        }

        if (batch.Count > 0)
        {
            yield return batch;
        }
    }

    private static ExtractedAcademicFact ToFact(FactPayload payload)
    {
        using var value = JsonDocument.Parse(payload.ValueJson);
        if (value.RootElement.ValueKind != JsonValueKind.Object)
        {
            throw new InvalidDataException("Extracted fact valueJson must contain a JSON object.");
        }

        return new ExtractedAcademicFact(
        Guid.NewGuid(),
        payload.Type switch
        {
            "assignment" => AcademicFactType.Assignment,
            "exam" => AcademicFactType.Exam,
            "due_date" => AcademicFactType.DueDate,
            "grading_policy" => AcademicFactType.GradingPolicy,
            "office_hours" => AcademicFactType.OfficeHours,
            _ => throw new InvalidDataException("Unknown academic fact type.")
        },
        payload.NaturalKey.Trim(),
        value.RootElement.GetRawText(),
        Math.Clamp(payload.Confidence, 0, 1),
        payload.SourcePageStart,
        payload.SourcePageEnd,
        payload.SourceText.Trim());
    }

    private static GroundingStatus ParseGrounding(string value) => value switch
    {
        "grounded" => GroundingStatus.Grounded,
        "conflicting_evidence" => GroundingStatus.ConflictingEvidence,
        "not_applicable" => GroundingStatus.NotApplicable,
        _ => GroundingStatus.InsufficientEvidence
    };

    private sealed record AnswerPayload(
        string Answer,
        string GroundingStatus,
        IReadOnlyList<CitationPayload> Citations,
        IReadOnlyList<string> UnsupportedClaims);

    private sealed record CitationPayload(
        string CitationId,
        string SearchDocumentKey,
        Guid DocumentId,
        int Page,
        string Label);

    private sealed record FactsPayload(IReadOnlyList<FactPayload> Facts);

    private sealed record FactPayload(
        string Type,
        string NaturalKey,
        string ValueJson,
        decimal Confidence,
        int SourcePageStart,
        int SourcePageEnd,
        string SourceText);

    private sealed class FactKeyComparer : IEqualityComparer<(AcademicFactType Type, string NaturalKey)>
    {
        public static FactKeyComparer Instance { get; } = new();

        public bool Equals(
            (AcademicFactType Type, string NaturalKey) x,
            (AcademicFactType Type, string NaturalKey) y) =>
            x.Type == y.Type &&
            string.Equals(x.NaturalKey, y.NaturalKey, StringComparison.OrdinalIgnoreCase);

        public int GetHashCode((AcademicFactType Type, string NaturalKey) obj) =>
            HashCode.Combine(
                obj.Type,
                StringComparer.OrdinalIgnoreCase.GetHashCode(obj.NaturalKey));
    }
}
