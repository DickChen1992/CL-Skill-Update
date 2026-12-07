[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Version,
    [string]$Notes = "",
    [string]$SourceRoot = "C:\Cadence\SPB_Data\CL-Skill"
)

$ErrorActionPreference = "Stop"
$serverRoot = $PSScriptRoot
$packageDir = Join-Path $serverRoot "packages"
$installerSourceDir = Join-Path $serverRoot "installer"
$installerName = "CL-Skill-Setup-$Version.exe"
$installerPath = Join-Path $packageDir $installerName
$iexpressPath = Join-Path $env:WINDIR "System32\iexpress.exe"

if ($Version -notmatch "^\d+\.\d+\.\d+$") {
    throw "Version must use the format x.y.z."
}
if (-not (Test-Path -LiteralPath $SourceRoot -PathType Container)) {
    throw "Source root does not exist: $SourceRoot"
}
if (-not (Test-Path -LiteralPath $iexpressPath -PathType Leaf)) {
    throw "IExpress is not available: $iexpressPath"
}

New-Item -ItemType Directory -Force -Path $packageDir | Out-Null
$tempRoot = Join-Path ([IO.Path]::GetTempPath()) (
    "CL-Skill-Installer-Build-" + [Guid]::NewGuid().ToString("N")
)
$payloadRoot = Join-Path $tempRoot "payload"
$buildRoot = Join-Path $tempRoot "build"

try {
    New-Item -ItemType Directory -Force -Path $payloadRoot | Out-Null
    New-Item -ItemType Directory -Force -Path $buildRoot | Out-Null

    Get-ChildItem -LiteralPath $SourceRoot -Force |
        Where-Object { $_.Name -notin @("Backups", "Downloads", "Logs") } |
        ForEach-Object {
            Copy-Item -LiteralPath $_.FullName -Destination $payloadRoot -Recurse -Force
        }

    $stagedVersionPath = Join-Path $payloadRoot "Updater\version.json"
    $versionData = [ordered]@{
        product = "CL-Skill"
        version = $Version
        builtAt = (Get-Date).ToString("o")
    }
    $versionData | ConvertTo-Json | Set-Content -LiteralPath $stagedVersionPath -Encoding UTF8

    $payloadZip = Join-Path $buildRoot "payload.zip"
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    [IO.Compression.ZipFile]::CreateFromDirectory(
        $payloadRoot,
        $payloadZip,
        [IO.Compression.CompressionLevel]::Optimal,
        $false
    )

    Copy-Item -LiteralPath (Join-Path $installerSourceDir "install.cmd") -Destination $buildRoot
    Copy-Item -LiteralPath (Join-Path $installerSourceDir "Install_CL-Skill.ps1") -Destination $buildRoot
    [IO.File]::WriteAllText(
        (Join-Path $buildRoot "version.txt"),
        $Version,
        (New-Object Text.UTF8Encoding($false))
    )

    $sedPath = Join-Path $buildRoot "setup.sed"
    $sed = @"
[Version]
Class=IEXPRESS
SEDVersion=3

[Options]
PackagePurpose=InstallApp
ShowInstallProgramWindow=0
HideExtractAnimation=1
UseLongFileName=1
InsideCabFile=0
SecurityPackageName=
CabinetNameTemplate=CL-Skill_%RANDOM%.CAB
CabinetInf=CL-Skill_%RANDOM%.INF
TargetName=$installerPath
FriendlyName=CL-Skill Setup $Version
AppLaunched=install.cmd
PostInstallCmd=<None>
AdminQuietInstCmd=
UserQuietInstCmd=
SourceFiles=SourceFiles

[Strings]
FILE0=install.cmd
FILE1=Install_CL-Skill.ps1
FILE2=payload.zip
FILE3=version.txt

[SourceFiles]
SourceFiles0=$buildRoot\

[SourceFiles0]
%FILE0%=
%FILE1%=
%FILE2%=
%FILE3%=
"@
    [IO.File]::WriteAllText($sedPath, $sed, (New-Object Text.UTF8Encoding($false)))

    if (Test-Path -LiteralPath $installerPath) {
        Remove-Item -LiteralPath $installerPath -Force
    }
    $process = Start-Process `
        -FilePath $iexpressPath `
        -ArgumentList @("/N", "/Q", $sedPath) `
        -WindowStyle Hidden `
        -Wait `
        -PassThru
    if ($process.ExitCode -ne 0) {
        throw "IExpress failed with exit code $($process.ExitCode)."
    }
    if (-not (Test-Path -LiteralPath $installerPath -PathType Leaf)) {
        throw "Installer was not created: $installerPath"
    }

    $hash = (Get-FileHash -LiteralPath $installerPath -Algorithm SHA256).Hash
    $origin = git config --get remote.origin.url
    $owner = $null
    $repo = $null
    if ($origin -match "github\.com[/:](?<owner>[^/]+)/(?<repo>[^/]+?)(?:\.git)?$") {
        $owner = $Matches["owner"]
        $repo = $Matches["repo"]
    }

    $packageUrls = New-Object System.Collections.Generic.List[string]
    if ($owner -and $repo) {
        $cacheKey = $hash.ToLowerInvariant()
        $rawUrl = (
            "https://raw.githubusercontent.com/$owner/$repo/main/" +
            "packages/$installerName`?v=$cacheKey"
        )
        $releaseUrl = (
            "https://github.com/$owner/$repo/releases/download/v$Version/" +
            "$installerName`?v=$cacheKey"
        )
        $pageUrl = (
            "https://$($owner.ToLower()).github.io/$repo/packages/" +
            "$installerName`?v=$cacheKey"
        )
        $packageUrls.Add($rawUrl)
        $packageUrls.Add($releaseUrl)
        $packageUrls.Add($pageUrl)
        $packageUrls.Add(
            "https://cdn.jsdelivr.net/gh/$owner/$repo@main/" +
            "packages/$installerName`?v=$cacheKey"
        )
        $packageUrl = $rawUrl
    }
    else {
        $packageUrl = "packages/$installerName"
        $packageUrls.Add($packageUrl)
    }

    $manifest = [ordered]@{
        product = "CL-Skill"
        latestVersion = $Version
        packageUrl = $packageUrl
        packageUrls = @($packageUrls)
        sha256 = $hash
        publishedAt = (Get-Date).ToString("o")
        notes = $Notes
    }
    $manifestPath = Join-Path $serverRoot "manifest.json"
    [IO.File]::WriteAllText(
        $manifestPath,
        ($manifest | ConvertTo-Json),
        (New-Object Text.UTF8Encoding($false))
    )

    Write-Host "Installer: $installerPath"
    Write-Host "Size: $((Get-Item -LiteralPath $installerPath).Length)"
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
