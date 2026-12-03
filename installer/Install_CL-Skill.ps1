[CmdletBinding()]
param(
    [string]$PayloadPath,
    [string]$InstallRoot,
    [switch]$Quiet
)

$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.IO.Compression.FileSystem

function Show-SetupMessage {
    param(
        [string]$Message,
        [string]$Title = "CL-Skill Setup",
        [string]$Icon = "Information"
    )
    if ($Quiet) {
        Write-Host $Message
        return
    }
    $iconValue = [Windows.Forms.MessageBoxIcon]::$Icon
    [Windows.Forms.MessageBox]::Show(
        $Message,
        $Title,
        [Windows.Forms.MessageBoxButtons]::OK,
        $iconValue
    ) | Out-Null
}

try {
    if (-not $PayloadPath) {
        $PayloadPath = Join-Path $PSScriptRoot "payload.zip"
    }
    if (-not (Test-Path -LiteralPath $PayloadPath -PathType Leaf)) {
        throw "Installer payload is missing: $PayloadPath"
    }

    if (-not $InstallRoot) {
        $InstallRoot = $env:CLSKILL_INSTALL_ROOT
    }
    if (-not $InstallRoot) {
        if ($env:HOME) {
            $InstallRoot = Join-Path $env:HOME "CL-Skill"
        }
        else {
            $InstallRoot = "C:\Cadence\SPB_Data\CL-Skill"
        }
    }
    $InstallRoot = [IO.Path]::GetFullPath($InstallRoot)

    if (-not $Quiet) {
        $answer = [Windows.Forms.MessageBox]::Show(
            "Close Allegro before continuing.`r`n`r`nInstall to:`r`n$InstallRoot",
            "CL-Skill Setup",
            [Windows.Forms.MessageBoxButtons]::YesNo,
            [Windows.Forms.MessageBoxIcon]::Warning
        )
        if ($answer -ne [Windows.Forms.DialogResult]::Yes) {
            exit 0
        }
    }

    $tempRoot = Join-Path ([IO.Path]::GetTempPath()) (
        "CL-Skill-Setup-" + [Guid]::NewGuid().ToString("N")
    )
    $payloadRoot = Join-Path $tempRoot "payload"
    New-Item -ItemType Directory -Force -Path $payloadRoot | Out-Null

    try {
        Expand-Archive -LiteralPath $PayloadPath -DestinationPath $payloadRoot -Force

        foreach ($requiredFile in @(
            "CL-Skill_Paths.il",
            "AutoArtwork\CL-Skill_Menu.il",
            "Updater\CL-Skill_Updater.ps1"
        )) {
            if (-not (Test-Path -LiteralPath (Join-Path $payloadRoot $requiredFile) -PathType Leaf)) {
                throw "Payload validation failed. Missing: $requiredFile"
            }
        }

        if (Test-Path -LiteralPath $InstallRoot -PathType Container) {
            $backupDir = Join-Path $InstallRoot "Backups"
            New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
            $backupStage = Join-Path $tempRoot "backup"
            New-Item -ItemType Directory -Force -Path $backupStage | Out-Null
            Get-ChildItem -LiteralPath $InstallRoot -Force |
                Where-Object { $_.Name -notin @("Backups", "Downloads", "Logs") } |
                ForEach-Object {
                    Copy-Item -LiteralPath $_.FullName -Destination $backupStage -Recurse -Force
                }

            $oldVersion = "unknown"
            $oldVersionFile = Join-Path $InstallRoot "Updater\version.json"
            if (Test-Path -LiteralPath $oldVersionFile -PathType Leaf) {
                try {
                    $oldVersion = [string](
                        Get-Content -LiteralPath $oldVersionFile -Raw | ConvertFrom-Json
                    ).version
                }
                catch {
                    $oldVersion = "unknown"
                }
            }

            $backupItems = @(Get-ChildItem -LiteralPath $backupStage -Force)
            if ($backupItems.Count -gt 0) {
                $backupPath = Join-Path $backupDir (
                    "CL-Skill-$oldVersion-" + (Get-Date -Format "yyyyMMdd-HHmmss") + ".zip"
                )
                [IO.Compression.ZipFile]::CreateFromDirectory(
                    $backupStage,
                    $backupPath,
                    [IO.Compression.CompressionLevel]::Optimal,
                    $false
                )
            }
        }

        New-Item -ItemType Directory -Force -Path $InstallRoot | Out-Null
        Get-ChildItem -LiteralPath $payloadRoot -Force | ForEach-Object {
            Copy-Item -LiteralPath $_.FullName -Destination $InstallRoot -Recurse -Force
        }

        $pcbEnv = Split-Path -Parent $InstallRoot
        $initFile = Join-Path $pcbEnv "allegro.ilinit"
        $updateLoader = 'errset(load("C:/Cadence/SPB_Data/CL-Skill/Updater/CL-Skill_Update.il") "clskill-update")'
        if (Test-Path -LiteralPath $initFile -PathType Leaf) {
            $initText = Get-Content -LiteralPath $initFile -Raw
            if ($initText -notmatch [regex]::Escape("Updater/CL-Skill_Update.il")) {
                [IO.File]::AppendAllText(
                    $initFile,
                    "`r`n$updateLoader`r`n",
                    [Text.Encoding]::ASCII
                )
            }
        }

        $installedVersion = [string](
            Get-Content -LiteralPath (Join-Path $InstallRoot "Updater\version.json") -Raw |
                ConvertFrom-Json
        ).version
        $logPath = Join-Path $InstallRoot "Updater\setup.log"
        Add-Content `
            -LiteralPath $logPath `
            -Value "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')  Installed CL-Skill $installedVersion to $InstallRoot" `
            -Encoding UTF8

        Show-SetupMessage (
            "CL-Skill $installedVersion installed successfully.`r`n`r`n" +
            "Restart Allegro to load the new version."
        )
        exit 0
    }
    finally {
        if (Test-Path -LiteralPath $tempRoot -PathType Container) {
            Remove-Item -LiteralPath $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}
catch {
    Show-SetupMessage "Installation failed:`r`n$($_.Exception.Message)" "CL-Skill Setup" "Error"
    exit 1
}
