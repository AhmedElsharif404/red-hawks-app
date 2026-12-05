[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)]
    [ValidatePattern('^https://[a-z0-9-]+\.search\.windows\.net/?$')]
    [string] $SearchEndpoint,

    [string] $IndexFile = (Join-Path $PSScriptRoot '..\search\syllabus-chunks.index.json')
)

$ErrorActionPreference = 'Stop'
$resolvedIndexFile = (Resolve-Path -LiteralPath $IndexFile).Path
$definition = Get-Content -Raw -LiteralPath $resolvedIndexFile | ConvertFrom-Json
if ([string]::IsNullOrWhiteSpace($definition.name)) {
    throw 'The search index definition does not contain a name.'
}

$endpoint = $SearchEndpoint.TrimEnd('/')
$uri = "$endpoint/indexes/$($definition.name)?api-version=2025-09-01"
if (-not $PSCmdlet.ShouldProcess($uri, 'Create or update Azure AI Search index')) {
    return
}

$accessToken = az account get-access-token `
    --resource 'https://search.azure.com' `
    --query accessToken `
    --output tsv
if ([string]::IsNullOrWhiteSpace($accessToken)) {
    throw 'Azure CLI did not return an Azure AI Search access token.'
}

try {
    $headers = @{
        Authorization = "Bearer $accessToken"
        'Content-Type' = 'application/json'
        'x-ms-client-request-id' = [guid]::NewGuid().ToString('D')
    }
    Invoke-RestMethod `
        -Method Put `
        -Uri $uri `
        -Headers $headers `
        -InFile $resolvedIndexFile | Select-Object name, etag
}
finally {
    $accessToken = $null
}
