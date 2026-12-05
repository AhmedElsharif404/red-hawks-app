using System.Security.Cryptography;
using Azure.Storage.Blobs;
using RedHawks.Application.Rag;
using RedHawks.Domain.Rag;
using RedHawks.Infrastructure.Configuration;

namespace RedHawks.Infrastructure.Rag;

public sealed class AzureBlobDocumentSource(
    BlobServiceClient blobServiceClient,
    AzureAiOptions options) : IDocumentSource, IMalwareScanGate
{
    private const int MaximumDocumentBytes = 25 * 1024 * 1024;

    public async Task EnsureCleanAsync(
        DocumentLocator locator,
        CancellationToken cancellationToken)
    {
        var tags = await Blob(locator).GetTagsAsync(cancellationToken: cancellationToken);
        if (!tags.Value.Tags.TryGetValue(
                options.MalwareTagName,
                out var verdict) ||
            !string.Equals(
                verdict,
                options.CleanMalwareTagValue,
                StringComparison.OrdinalIgnoreCase))
        {
            throw new UnauthorizedAccessException("Blob malware scan has not produced a clean verdict.");
        }
    }

    public async Task<Stream> OpenReadAsync(
        DocumentLocator locator,
        CancellationToken cancellationToken)
    {
        var response = await Blob(locator).DownloadContentAsync(cancellationToken);
        var bytes = response.Value.Content.ToArray();
        if (bytes.Length is 0 or > MaximumDocumentBytes)
        {
            throw new InvalidDataException("Document size is outside the permitted range.");
        }

        var actual = Convert.ToHexStringLower(SHA256.HashData(bytes));
        if (!CryptographicOperations.FixedTimeEquals(
                Convert.FromHexString(actual),
                Convert.FromHexString(locator.ExpectedSha256Hex)))
        {
            throw new InvalidDataException("Document SHA-256 did not match the upload manifest.");
        }

        return new MemoryStream(bytes, writable: false);
    }

    private BlobClient Blob(DocumentLocator locator) =>
        blobServiceClient
            .GetBlobContainerClient(locator.Container)
            .GetBlobClient(locator.BlobName);
}
