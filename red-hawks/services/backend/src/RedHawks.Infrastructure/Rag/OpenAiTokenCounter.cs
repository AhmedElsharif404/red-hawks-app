using Microsoft.ML.Tokenizers;
using RedHawks.Application.Rag;

namespace RedHawks.Infrastructure.Rag;

public sealed class OpenAiTokenCounter : ITokenCounter
{
    private readonly Tokenizer _tokenizer = TiktokenTokenizer.CreateForModel("gpt-4o");

    public int Count(string text) => _tokenizer.CountTokens(text);
}
