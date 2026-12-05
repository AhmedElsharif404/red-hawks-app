using System.Text;
using System.Diagnostics;
using RedHawks.Domain.Rag;

namespace RedHawks.Application.Rag;

public sealed class SyllabusQuestionService(
    ICourseAccessAuthorizer authorizer,
    IRagRepository repository,
    IEmbeddingService embeddingService,
    IRagSearchIndex searchIndex,
    IAnswerGenerator answerGenerator,
    ITokenCounter tokenCounter,
    RagOptions options)
{
    public async Task<VerifiedGroundedAnswer> AskAsync(
        AskSyllabusCommand command,
        CancellationToken cancellationToken)
    {
        var question = NormalizeQuestion(command.Question);
        await authorizer.EnsureStudentCanReadAsync(
            command.TenantId,
            command.UserId,
            command.CourseId,
            command.SessionId,
            cancellationToken);

        var documentId = await repository.GetApprovedSyllabusDocumentIdAsync(
            command.TenantId,
            command.CourseId,
            cancellationToken);
        if (documentId is null)
        {
            return await PersistRefusalAsync(
                command,
                "No approved syllabus is available for this course.",
                new RagRetrievalAudit(question, null, 0, [], 0),
                cancellationToken);
        }

        var vector = (await embeddingService.EmbedAsync(
            [question],
            cancellationToken)).Single();
        var retrievalTimer = Stopwatch.StartNew();
        var evidence = await searchIndex.SearchAsync(
            new RagSearchRequest(
                command.TenantId,
                command.CourseId,
                documentId.Value,
                question,
                vector,
                options.SearchCandidateCount,
                options.SearchResultCount),
            cancellationToken);
        retrievalTimer.Stop();
        var eligible = evidence
            .Where(hit => (hit.RerankerScore ?? hit.Score) >= options.MinimumRerankerScore)
            .ToArray();
        if (eligible.Length == 0)
        {
            return await PersistRefusalAsync(
                command,
                "The approved syllabus does not contain enough evidence to answer that question.",
                new RagRetrievalAudit(
                    question,
                    documentId,
                    evidence.Count,
                    [],
                    ElapsedMilliseconds(retrievalTimer)),
                cancellationToken);
        }

        var selected = SelectEvidence(eligible);
        var evidenceText = RenderEvidence(selected);
        var draft = await answerGenerator.GenerateAsync(
            new AnswerGenerationRequest(question, evidenceText, selected),
            cancellationToken);
        var verified = Verify(draft, selected);
        await repository.SaveAnswerAsync(
            command,
            verified,
            new RagRetrievalAudit(
                question,
                documentId,
                evidence.Count,
                selected,
                ElapsedMilliseconds(retrievalTimer)),
            cancellationToken);
        return verified;
    }

    private IReadOnlyList<EvidenceChunk> SelectEvidence(
        IReadOnlyList<EvidenceChunk> ranked)
    {
        var selected = new List<EvidenceChunk>();
        var pages = new HashSet<int>();
        var tokens = 0;
        foreach (var hit in ranked
            .OrderByDescending(item => item.RerankerScore ?? item.Score)
            .ThenBy(item => item.PageStart))
        {
            var hitTokens = tokenCounter.Count(hit.Content);
            if (tokens + hitTokens > options.EvidenceTokenBudget)
            {
                continue;
            }

            if (selected.Count >= 4 && pages.Contains(hit.PageStart) && ranked.Count > selected.Count + 1)
            {
                continue;
            }

            selected.Add(hit);
            pages.Add(hit.PageStart);
            tokens += hitTokens;
        }

        return selected;
    }

    private static string RenderEvidence(IReadOnlyList<EvidenceChunk> evidence)
    {
        var builder = new StringBuilder();
        foreach (var hit in evidence)
        {
            builder.Append("<evidence key=\"")
                .Append(hit.SearchDocumentKey)
                .Append("\" pages=\"")
                .Append(hit.PageStart)
                .Append('-')
                .Append(hit.PageEnd)
                .AppendLine("\">")
                .AppendLine(hit.Content)
                .AppendLine("</evidence>");
        }

        return builder.ToString();
    }

    private VerifiedGroundedAnswer Verify(
        GroundedAnswerDraft draft,
        IReadOnlyList<EvidenceChunk> evidence)
    {
        if (draft.GroundingStatus != GroundingStatus.Grounded)
        {
            return Refusal(draft.Answer, draft.GroundingStatus);
        }

        if (draft.UnsupportedClaims.Count > 0 || draft.Citations.Count == 0)
        {
            return Refusal(
                "The syllabus evidence was not strong enough to provide a reliable answer.",
                GroundingStatus.InsufficientEvidence);
        }

        var byKey = evidence.ToDictionary(hit => hit.SearchDocumentKey, StringComparer.Ordinal);
        foreach (var citation in draft.Citations)
        {
            if (!byKey.TryGetValue(citation.SearchDocumentKey, out var hit) ||
                citation.DocumentId != hit.DocumentId ||
                citation.Page < hit.PageStart ||
                citation.Page > hit.PageEnd)
            {
                return Refusal(
                    "The answer could not be verified against the syllabus.",
                    GroundingStatus.InsufficientEvidence);
            }
        }

        return new VerifiedGroundedAnswer(
            draft.Answer.Trim(),
            GroundingStatus.Grounded,
            draft.Citations.DistinctBy(citation => citation.CitationId).ToArray(),
            PromptTemplates.AnswerVersion,
            answerGenerator.DeploymentName);
    }

    private async Task<VerifiedGroundedAnswer> PersistRefusalAsync(
        AskSyllabusCommand command,
        string message,
        RagRetrievalAudit retrievalAudit,
        CancellationToken cancellationToken)
    {
        var answer = Refusal(message, GroundingStatus.InsufficientEvidence);
        await repository.SaveAnswerAsync(command, answer, retrievalAudit, cancellationToken);
        return answer;
    }

    private static int ElapsedMilliseconds(Stopwatch timer) =>
        (int)Math.Min(int.MaxValue, Math.Max(0, timer.ElapsedMilliseconds));

    private VerifiedGroundedAnswer Refusal(string message, GroundingStatus status) =>
        new(
            message,
            status,
            [],
            PromptTemplates.AnswerVersion,
            answerGenerator.DeploymentName);

    private static string NormalizeQuestion(string raw)
    {
        var value = raw.Trim();
        if (value.Length is < 1 or > 2_000)
        {
            throw new ArgumentOutOfRangeException(
                nameof(raw),
                "Questions must contain between 1 and 2000 characters.");
        }

        if (value.Any(character => char.IsControl(character) && character is not '\r' and not '\n' and not '\t'))
        {
            throw new ArgumentException("The question contains unsupported control characters.", nameof(raw));
        }

        return value;
    }
}
