[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$RepositoryUrl,
    [ValidateSet("Pages", "Raw", "Api", "JsDelivr")]
    [string]$Mode = "Pages",
    [string]$Branch = "main",
    [string]$PagesUrl
)

$ErrorActionPreference = "Stop"
$repositoryRoot = $PSScriptRoot
$configPath = "C:\Cadence\SPB_Data\CL-Skill\Updater\config.json"

if (-not (Test-Path -LiteralPath $configPath -PathType Leaf)) {
    throw "Updater configuration does not exist: $configPath"
}

$match = [regex]::Match(
    $RepositoryUrl,
    "^(?:https://github\.com/|git@github\.com:)(?<owner>[^/]+)/(?<repo>[^/]+?)(?:\.git)?/?$",
    [Text.RegularExpressions.RegexOptions]::IgnoreCase
)
if (-not $match.Success) {
    throw "Unsupported GitHub repository URL: $RepositoryUrl"
}

$owner = $match.Groups["owner"].Value
$repo = $match.Groups["repo"].Value
$webBase = "https://github.com/$owner/$repo"

switch ($Mode) {
    "Api" {
        $manifestUrl = "https://api.github.com/repos/$owner/$repo/contents/manifest.json?ref=$Branch"
        $fallbackManifestUrl = "https://raw.githubusercontent.com/$owner/$repo/$Branch/manifest.json"
    }
    "Raw" {
        $manifestUrl = "https://raw.githubusercontent.com/$owner/$repo/$Branch/manifest.json"
        $fallbackManifestUrl = "https://cdn.jsdelivr.net/gh/$owner/$repo@$Branch/manifest.json"
    }
    "Pages" {
        if (-not $PagesUrl) {
            $PagesUrl = "https://$owner.github.io/$repo/"
        }
        $manifestUrl = ([Uri]::new($PagesUrl, "manifest.json")).AbsoluteUri
        $fallbackManifestUrl = "https://raw.githubusercontent.com/$owner/$repo/$Branch/manifest.json"
    }
    "JsDelivr" {
        $manifestUrl = "https://cdn.jsdelivr.net/gh/$owner/$repo@$Branch/manifest.json"
        $fallbackManifestUrl = "https://raw.githubusercontent.com/$owner/$repo/$Branch/manifest.json"
    }
}

$config = Get-Content -LiteralPath $configPath -Raw | ConvertFrom-Json
$config.manifestUrl = $manifestUrl
$config | Add-Member -NotePropertyName manifestFallbackUrl -NotePropertyValue $fallbackManifestUrl -Force
$configText = $config | ConvertTo-Json
$backupPath = "$configPath.bak-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
Copy-Item -LiteralPath $configPath -Destination $backupPath -Force
[IO.File]::WriteAllText(
    $configPath,
    $configText,
    (New-Object Text.UTF8Encoding($false))
)

Push-Location $repositoryRoot
try {
    $existingRemote = git config --get remote.origin.url
    if ($LASTEXITCODE -eq 0 -and $existingRemote) {
        git remote set-url origin $RepositoryUrl
    }
    else {
        git remote add origin $RepositoryUrl
    }
}
finally {
    Pop-Location
}

Write-Host "GitHub repository: $webBase"
Write-Host "Update source: $manifestUrl"
Write-Host "Configuration backup: $backupPath"
Write-Host ""
Write-Host "Next steps:"
Write-Host "  git add ."
Write-Host "  git commit -m `"Update CL-Skill release manifest`""
Write-Host "  git push -u origin $Branch"
