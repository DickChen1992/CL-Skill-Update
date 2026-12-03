[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Version,
    [string]$Notes = "",
    [string]$SourceRoot = "C:\Cadence\SPB_Data\CL-Skill",
    [switch]$Force
)

$ErrorActionPreference = "Stop"
$serverRoot = $PSScriptRoot
$packageDir = Join-Path $serverRoot "packages"
$packageName = "CL-Skill-$Version.zip"
$packagePath = Join-Path $packageDir $packageName

if (-not (Test-Path -LiteralPath $SourceRoot -PathType Container)) {
    throw "Source root does not exist: $SourceRoot"
}
if ((Test-Path -LiteralPath $packagePath) -and -not $Force) {
    throw "Package already exists: $packagePath. Use -Force to replace it."
}

New-Item -ItemType Directory -Force -Path $packageDir | Out-Null
$tempRoot = Join-Path ([IO.Path]::GetTempPath()) ("CL-Skill-Publish-" + [Guid]::NewGuid().ToString("N"))
$payloadRoot = Join-Path $tempRoot "payload"

try {
    New-Item -ItemType Directory -Force -Path $payloadRoot | Out-Null
    Get-ChildItem -LiteralPath $SourceRoot -Force |
        Where-Object { $_.Name -notin @("Updater", "Logs", "Backups") } |
        ForEach-Object {
            Copy-Item -LiteralPath $_.FullName -Destination $payloadRoot -Recurse -Force
        }

    # Keep the updater core local, but distribute menu command changes online.
    $updaterMenuSource = Join-Path $SourceRoot "Updater\CL-Skill_Update.il"
    if (Test-Path -LiteralPath $updaterMenuSource -PathType Leaf) {
        $updaterPayloadRoot = Join-Path $payloadRoot "Updater"
        New-Item -ItemType Directory -Force -Path $updaterPayloadRoot | Out-Null
        Copy-Item `
            -LiteralPath $updaterMenuSource `
            -Destination (Join-Path $updaterPayloadRoot "CL-Skill_Update.il") `
            -Force
    }

    Add-Type -AssemblyName System.IO.Compression.FileSystem
    if (Test-Path -LiteralPath $packagePath) {
        Remove-Item -LiteralPath $packagePath -Force
    }
    [IO.Compression.ZipFile]::CreateFromDirectory(
        $payloadRoot,
        $packagePath,
        [IO.Compression.CompressionLevel]::Optimal,
        $false
    )

    $hash = (Get-FileHash -LiteralPath $packagePath -Algorithm SHA256).Hash
    $manifest = [ordered]@{
        product = "CL-Skill"
        latestVersion = $Version
        packageUrl = "packages/$packageName"
        sha256 = $hash
        publishedAt = (Get-Date).ToString("o")
        notes = $Notes
    }
    $manifestPath = Join-Path $serverRoot "manifest.json"
    $manifestText = $manifest | ConvertTo-Json
    [IO.File]::WriteAllText(
        $manifestPath,
        $manifestText,
        (New-Object Text.UTF8Encoding($false))
    )

    Write-Host "Published: $packagePath"
    Write-Host "SHA256: $hash"
    Write-Host "Manifest: $manifestPath"
}
finally {
    if (Test-Path -LiteralPath $tempRoot -PathType Container) {
        $resolvedTemp = [IO.Path]::GetFullPath($tempRoot)
        $systemTemp = [IO.Path]::GetFullPath([IO.Path]::GetTempPath())
        if (
            $resolvedTemp.StartsWith($systemTemp, [StringComparison]::OrdinalIgnoreCase) -and
            $resolvedTemp -ne $systemTemp
        ) {
            Remove-Item -LiteralPath $resolvedTemp -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}
