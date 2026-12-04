[CmdletBinding()]
param(
    [string]$PayloadPath,
    [string]$InstallRoot,
    [switch]$Quiet
)

$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.IO.Compression.FileSystem

function Get-DefaultInstallRoot {
    if ($env:CLSKILL_INSTALL_ROOT) {
        return $env:CLSKILL_INSTALL_ROOT
    }
    if ($env:HOME) {
        return (Join-Path $env:HOME "CL-Skill")
    }
    return "C:\Cadence\SPB_Data\CL-Skill"
}

function Install-Payload {
    param(
        [string]$Payload,
        [string]$DestinationRoot
    )

    if (-not (Test-Path -LiteralPath $Payload -PathType Leaf)) {
        throw "安装包数据缺失：$Payload"
    }

    $DestinationRoot = [IO.Path]::GetFullPath($DestinationRoot)
    $tempRoot = Join-Path ([IO.Path]::GetTempPath()) (
        "CL-Skill-Setup-" + [Guid]::NewGuid().ToString("N")
    )
    $payloadRoot = Join-Path $tempRoot "payload"
    New-Item -ItemType Directory -Force -Path $payloadRoot | Out-Null

    try {
        Expand-Archive -LiteralPath $Payload -DestinationPath $payloadRoot -Force

        foreach ($requiredFile in @(
            "CL-Skill_Paths.il",
            "AutoArtwork\CL-Skill_Menu.il",
            "Docs\CL-Skill_UserGuide.txt",
            "Docs\CL-Skill_UserGuide.md",
            "SilkAdjust\CL-Skill_SilkAdjust.il",
            "AlignTool\Align_Tool.zsking",
            "XnetPro\XnetPro.il",
            "DeleteXnet\DeleteXnet.il",
            "Updater\CL-Skill_Updater.ps1",
            "Updater\CL-Skill_UpdateUI.ps1",
            "Updater\CL-Skill_HelpUI.ps1"
        )) {
            if (-not (Test-Path -LiteralPath (Join-Path $payloadRoot $requiredFile) -PathType Leaf)) {
                throw "安装数据校验失败，缺少文件：$requiredFile"
            }
        }

        if (Test-Path -LiteralPath $DestinationRoot -PathType Container) {
            $backupDir = Join-Path $DestinationRoot "Backups"
            New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
            $backupStage = Join-Path $tempRoot "backup"
            New-Item -ItemType Directory -Force -Path $backupStage | Out-Null

            Get-ChildItem -LiteralPath $DestinationRoot -Force |
                Where-Object { $_.Name -notin @("Backups", "Downloads", "Logs") } |
                ForEach-Object {
                    Copy-Item -LiteralPath $_.FullName -Destination $backupStage -Recurse -Force
                }

            $oldVersion = "unknown"
            $oldVersionFile = Join-Path $DestinationRoot "Updater\version.json"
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

            if (@(Get-ChildItem -LiteralPath $backupStage -Force).Count -gt 0) {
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

        New-Item -ItemType Directory -Force -Path $DestinationRoot | Out-Null
        Get-ChildItem -LiteralPath $payloadRoot -Force | ForEach-Object {
            Copy-Item -LiteralPath $_.FullName -Destination $DestinationRoot -Recurse -Force
        }

        $pcbEnv = Split-Path -Parent $DestinationRoot
        $initFile = Join-Path $pcbEnv "allegro.ilinit"
        if (Test-Path -LiteralPath $initFile -PathType Leaf) {
            $initText = Get-Content -LiteralPath $initFile -Raw
            $skillRootForward = $DestinationRoot.Replace("\", "/").TrimEnd("/")
            $loaders = @(
                @{
                    Marker = "QuickArrangeComponents/quick_arrange_components.il"
                    Line = (
                        'errset(load("' + $skillRootForward +
                        '/QuickArrangeComponents/quick_arrange_components.il") "clskill-qac")'
                    )
                },
                @{
                    Marker = "QuickDiffpair/quick_diffpair.il"
                    Line = (
                        'errset(load("' + $skillRootForward +
                        '/QuickDiffpair/quick_diffpair.il") "clskill-qdp")'
                    )
                },
                @{
                    Marker = "Updater/CL-Skill_Update.il"
                    Line = (
                        'errset(load("' + $skillRootForward +
                        '/Updater/CL-Skill_Update.il") "clskill-update")'
                    )
                },
                @{
                    Marker = "SilkAdjust/CL-Skill_SilkAdjust.il"
                    Line = (
                        'errset(load("' + $skillRootForward +
                        '/SilkAdjust/CL-Skill_SilkAdjust.il") "clskill-autosilk")'
                    )
                },
                @{
                    Marker = "AlignTool/Align_Tool.zsking"
                    Line = (
                        'when(errset(loadi("' + $skillRootForward +
                        '/AlignTool/Align_Tool.zsking" "zsking") "clskill-aligntool")' +
                        ' CLS_AlignToolLoaded = t)'
                    )
                },
                @{
                    Marker = "XnetPro/XnetPro.il"
                    Line = (
                        'errset(load("' + $skillRootForward +
                        '/XnetPro/XnetPro.il") "clskill-xnetpro")'
                    )
                },
                @{
                    Marker = "DeleteXnet/DeleteXnet.il"
                    Line = (
                        'errset(load("' + $skillRootForward +
                        '/DeleteXnet/DeleteXnet.il") "clskill-deletexnet")'
                    )
                }
            )
            foreach ($loader in $loaders) {
                if ($initText -notmatch [regex]::Escape($loader.Marker)) {
                    [IO.File]::AppendAllText(
                        $initFile,
                        "`r`n$($loader.Line)`r`n",
                        [Text.Encoding]::ASCII
                    )
                }
            }
        }

        $installedVersion = [string](
            Get-Content -LiteralPath (Join-Path $DestinationRoot "Updater\version.json") -Raw |
                ConvertFrom-Json
        ).version
        Add-Content `
            -LiteralPath (Join-Path $DestinationRoot "Updater\setup.log") `
            -Value "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')  已安装 CL-Skill $installedVersion 到 $DestinationRoot" `
            -Encoding UTF8

        return [PSCustomObject]@{
            InstallRoot = $DestinationRoot
            Version = $installedVersion
        }
    }
    finally {
        if (Test-Path -LiteralPath $tempRoot -PathType Container) {
            Remove-Item -LiteralPath $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}

function Show-Installer {
    param(
        [string]$Payload,
        [string]$DefaultInstallRoot,
        [string]$Version
    )

    [Windows.Forms.Application]::EnableVisualStyles()

    $navy = [Drawing.Color]::FromArgb(30, 30, 30)
    $panel = [Drawing.Color]::FromArgb(37, 37, 38)
    $panelLight = [Drawing.Color]::FromArgb(45, 45, 48)
    $cyan = [Drawing.Color]::FromArgb(0, 122, 204)
    $green = [Drawing.Color]::FromArgb(78, 201, 176)
    $amber = [Drawing.Color]::FromArgb(220, 220, 170)
    $textMain = [Drawing.Color]::FromArgb(204, 204, 204)
    $textMuted = [Drawing.Color]::FromArgb(150, 150, 150)

    $form = New-Object Windows.Forms.Form
    $form.Text = "CL-Skill 安装程序"
    $form.StartPosition = "CenterScreen"
    $form.ClientSize = New-Object Drawing.Size(760, 500)
    $form.FormBorderStyle = [Windows.Forms.FormBorderStyle]::None
    $form.MaximizeBox = $false
    $form.MinimizeBox = $false
    $form.BackColor = $navy
    $form.ForeColor = $textMain
    $form.Font = New-Object Drawing.Font("Microsoft YaHei UI", 9)

    $form.Add_Paint({
        param($sender, $event)
        $g = $event.Graphics
        $g.SmoothingMode = [Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $panelBrush = New-Object Drawing.SolidBrush($panel)
        $g.FillRectangle($panelBrush, 22, 22, 716, 456)
        $panelBrush.Dispose()

        $dotBrush = New-Object Drawing.SolidBrush([Drawing.Color]::FromArgb(48, 48, 48))
        for ($x = 42; $x -lt 730; $x += 24) {
            for ($y = 42; $y -lt 470; $y += 24) {
                $g.FillEllipse($dotBrush, $x, $y, 2, 2)
            }
        }
        $dotBrush.Dispose()

        $edgePen = New-Object Drawing.Pen([Drawing.Color]::FromArgb(75, 75, 75), 1)
        $g.DrawRectangle($edgePen, 22, 22, 715, 455)
        $edgePen.Dispose()
    })

    $title = New-Object Windows.Forms.Label
    $title.Text = "CL-SKILL"
    $title.Font = New-Object Drawing.Font("Segoe UI Semibold", 27, [Drawing.FontStyle]::Bold)
    $title.ForeColor = $cyan
    $title.BackColor = [Drawing.Color]::Transparent
    $title.Location = New-Object Drawing.Point(48, 42)
    $title.Size = New-Object Drawing.Size(370, 48)
    $form.Controls.Add($title)

    $subTitle = New-Object Windows.Forms.Label
    $subTitle.Text = "ALLEGRO PCB SKILL 工具包安装程序"
    $subTitle.Font = New-Object Drawing.Font("Microsoft YaHei UI", 10)
    $subTitle.ForeColor = $textMuted
    $subTitle.BackColor = [Drawing.Color]::Transparent
    $subTitle.Location = New-Object Drawing.Point(51, 92)
    $subTitle.Size = New-Object Drawing.Size(420, 24)
    $form.Controls.Add($subTitle)

    $versionLabel = New-Object Windows.Forms.Label
    $versionLabel.Text = "版本 $Version"
    $versionLabel.Font = New-Object Drawing.Font("Consolas", 9, [Drawing.FontStyle]::Bold)
    $versionLabel.ForeColor = $green
    $versionLabel.BackColor = $panelLight
    $versionLabel.TextAlign = [Drawing.ContentAlignment]::MiddleCenter
    $versionLabel.Location = New-Object Drawing.Point(596, 48)
    $versionLabel.Size = New-Object Drawing.Size(112, 28)
    $form.Controls.Add($versionLabel)

    $closeTop = New-Object Windows.Forms.Button
    $closeTop.Text = "X"
    $closeTop.FlatStyle = [Windows.Forms.FlatStyle]::Flat
    $closeTop.FlatAppearance.BorderSize = 0
    $closeTop.BackColor = $navy
    $closeTop.ForeColor = $textMuted
    $closeTop.Font = New-Object Drawing.Font("Consolas", 11, [Drawing.FontStyle]::Bold)
    $closeTop.Location = New-Object Drawing.Point(710, 30)
    $closeTop.Size = New-Object Drawing.Size(24, 24)
    $closeTop.Cursor = [Windows.Forms.Cursors]::Hand
    $closeTop.Add_Click({ $form.Close() })
    $form.Controls.Add($closeTop)

    $divider = New-Object Windows.Forms.Panel
    $divider.BackColor = [Drawing.Color]::FromArgb(75, 75, 75)
    $divider.Location = New-Object Drawing.Point(48, 142)
    $divider.Size = New-Object Drawing.Size(660, 1)
    $form.Controls.Add($divider)

    $targetLabel = New-Object Windows.Forms.Label
    $targetLabel.Text = "安装目录"
    $targetLabel.Font = New-Object Drawing.Font("Microsoft YaHei UI", 9, [Drawing.FontStyle]::Bold)
    $targetLabel.ForeColor = $green
    $targetLabel.BackColor = [Drawing.Color]::Transparent
    $targetLabel.Location = New-Object Drawing.Point(48, 165)
    $targetLabel.Size = New-Object Drawing.Size(140, 22)
    $form.Controls.Add($targetLabel)

    $pathBox = New-Object Windows.Forms.TextBox
    $pathBox.Location = New-Object Drawing.Point(48, 192)
    $pathBox.Size = New-Object Drawing.Size(534, 30)
    $pathBox.BackColor = [Drawing.Color]::FromArgb(30, 30, 30)
    $pathBox.ForeColor = $textMain
    $pathBox.BorderStyle = [Windows.Forms.BorderStyle]::FixedSingle
    $pathBox.Font = New-Object Drawing.Font("Consolas", 10)
    $pathBox.Text = $DefaultInstallRoot
    $form.Controls.Add($pathBox)

    $browse = New-Object Windows.Forms.Button
    $browse.Text = "浏览..."
    $browse.Location = New-Object Drawing.Point(592, 190)
    $browse.Size = New-Object Drawing.Size(116, 34)
    $browse.FlatStyle = [Windows.Forms.FlatStyle]::Flat
    $browse.FlatAppearance.BorderColor = [Drawing.Color]::FromArgb(90, 90, 90)
    $browse.FlatAppearance.BorderSize = 1
    $browse.BackColor = $panelLight
    $browse.ForeColor = $textMain
    $browse.Cursor = [Windows.Forms.Cursors]::Hand
    $form.Controls.Add($browse)

    $featureLabel = New-Object Windows.Forms.Label
    $featureLabel.Text = "PCB 菜单  +  独立 SKILL 工具  +  自动初始化配置"
    $featureLabel.ForeColor = $textMuted
    $featureLabel.BackColor = [Drawing.Color]::Transparent
    $featureLabel.Location = New-Object Drawing.Point(48, 242)
    $featureLabel.Size = New-Object Drawing.Size(660, 24)
    $form.Controls.Add($featureLabel)

    $warningLabel = New-Object Windows.Forms.Label
    $warningLabel.Text = "注意：安装前请关闭 Allegro，安装完成后重新启动 Allegro。"
    $warningLabel.ForeColor = $amber
    $warningLabel.BackColor = [Drawing.Color]::Transparent
    $warningLabel.Font = New-Object Drawing.Font("Microsoft YaHei UI", 9, [Drawing.FontStyle]::Bold)
    $warningLabel.Location = New-Object Drawing.Point(48, 277)
    $warningLabel.Size = New-Object Drawing.Size(660, 24)
    $form.Controls.Add($warningLabel)

    $statusPanel = New-Object Windows.Forms.Panel
    $statusPanel.BackColor = [Drawing.Color]::FromArgb(45, 45, 48)
    $statusPanel.Location = New-Object Drawing.Point(48, 320)
    $statusPanel.Size = New-Object Drawing.Size(660, 44)
    $form.Controls.Add($statusPanel)

    $statusDot = New-Object Windows.Forms.Panel
    $statusDot.BackColor = $green
    $statusDot.Location = New-Object Drawing.Point(16, 18)
    $statusDot.Size = New-Object Drawing.Size(8, 8)
    $statusPanel.Controls.Add($statusDot)

    $status = New-Object Windows.Forms.Label
    $status.Text = "准备就绪，等待安装"
    $status.ForeColor = $textMuted
    $status.BackColor = [Drawing.Color]::Transparent
    $status.Location = New-Object Drawing.Point(38, 11)
    $status.Size = New-Object Drawing.Size(600, 24)
    $statusPanel.Controls.Add($status)

    $installButton = New-Object Windows.Forms.Button
    $installButton.Text = "开始安装"
    $installButton.Location = New-Object Drawing.Point(552, 386)
    $installButton.Size = New-Object Drawing.Size(156, 44)
    $installButton.FlatStyle = [Windows.Forms.FlatStyle]::Flat
    $installButton.FlatAppearance.BorderSize = 0
    $installButton.BackColor = $cyan
    $installButton.ForeColor = [Drawing.Color]::White
    $installButton.Font = New-Object Drawing.Font("Microsoft YaHei UI", 10, [Drawing.FontStyle]::Bold)
    $installButton.Cursor = [Windows.Forms.Cursors]::Hand
    $form.Controls.Add($installButton)

    $cancelButton = New-Object Windows.Forms.Button
    $cancelButton.Text = "取消"
    $cancelButton.Location = New-Object Drawing.Point(48, 386)
    $cancelButton.Size = New-Object Drawing.Size(100, 44)
    $cancelButton.FlatStyle = [Windows.Forms.FlatStyle]::Flat
    $cancelButton.FlatAppearance.BorderColor = [Drawing.Color]::FromArgb(75, 75, 75)
    $cancelButton.FlatAppearance.BorderSize = 1
    $cancelButton.BackColor = $panel
    $cancelButton.ForeColor = $textMuted
    $cancelButton.DialogResult = [Windows.Forms.DialogResult]::Cancel
    $form.Controls.Add($cancelButton)

    $author = New-Object Windows.Forms.Label
    $author.Text = "Design By Chen Long"
    $author.Font = New-Object Drawing.Font("Consolas", 9)
    $author.ForeColor = [Drawing.Color]::FromArgb(130, 130, 130)
    $author.BackColor = [Drawing.Color]::Transparent
    $author.Location = New-Object Drawing.Point(272, 448)
    $author.Size = New-Object Drawing.Size(250, 20)
    $author.TextAlign = [Drawing.ContentAlignment]::MiddleCenter
    $form.Controls.Add($author)

    $browse.Add_Click({
        $dialog = New-Object Windows.Forms.FolderBrowserDialog
        $dialog.Description = "请选择 CL-Skill 安装目录"
        $dialog.ShowNewFolderButton = $true
        if (Test-Path -LiteralPath $pathBox.Text -PathType Container) {
            $dialog.SelectedPath = $pathBox.Text
        }
        if ($dialog.ShowDialog($form) -eq [Windows.Forms.DialogResult]::OK) {
            $pathBox.Text = $dialog.SelectedPath
        }
    })

    $installButton.Add_Click({
        $installButton.Enabled = $false
        $browse.Enabled = $false
        $statusDot.BackColor = $amber
        $status.Text = "正在安装，请稍候..."
        $form.Cursor = [Windows.Forms.Cursors]::WaitCursor
        $form.Refresh()

        try {
            $result = Install-Payload $Payload $pathBox.Text
            $statusDot.BackColor = $green
            $status.Text = "安装完成，请重新启动 Allegro"
            [Windows.Forms.MessageBox]::Show(
                "CL-Skill $($result.Version) 安装完成。`r`n`r`n" +
                "安装目录：`r`n$($result.InstallRoot)`r`n`r`n" +
                "请重新启动 Allegro。",
                "CL-Skill 安装程序",
                [Windows.Forms.MessageBoxButtons]::OK,
                [Windows.Forms.MessageBoxIcon]::Information
            ) | Out-Null
        }
        catch {
            $statusDot.BackColor = [Drawing.Color]::FromArgb(255, 91, 91)
            $status.Text = "安装失败"
            [Windows.Forms.MessageBox]::Show(
                "安装失败：`r`n$($_.Exception.Message)",
                "CL-Skill 安装程序",
                [Windows.Forms.MessageBoxButtons]::OK,
                [Windows.Forms.MessageBoxIcon]::Error
            ) | Out-Null
        }
        finally {
            $form.Cursor = [Windows.Forms.Cursors]::Default
            $browse.Enabled = $true
            $installButton.Enabled = $true
        }
    })

    $form.AcceptButton = $installButton
    $form.CancelButton = $cancelButton
    [void]$form.ShowDialog()
}

try {
    if (-not $PayloadPath) {
        $PayloadPath = Join-Path $PSScriptRoot "payload.zip"
    }
    if (-not $InstallRoot) {
        $InstallRoot = Get-DefaultInstallRoot
    }

    $version = "1.0.0"
    $versionFile = Join-Path $PSScriptRoot "version.txt"
    if (Test-Path -LiteralPath $versionFile -PathType Leaf) {
        $version = (Get-Content -LiteralPath $versionFile -Raw).Trim()
    }

    if ($Quiet) {
        Install-Payload $PayloadPath $InstallRoot | Out-Null
        exit 0
    }

    Show-Installer $PayloadPath $InstallRoot $version
    exit 0
}
catch {
    if (-not $Quiet) {
        [Windows.Forms.MessageBox]::Show(
            "安装程序启动失败：`r`n$($_.Exception.Message)",
            "CL-Skill 安装程序",
            [Windows.Forms.MessageBoxButtons]::OK,
            [Windows.Forms.MessageBoxIcon]::Error
        ) | Out-Null
    }
    exit 1
}
