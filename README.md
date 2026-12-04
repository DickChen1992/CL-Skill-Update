# CL-Skill

完整用户手册：[Docs/CL-Skill_UserGuide.txt](Docs/CL-Skill_UserGuide.txt)

详细 Markdown 手册：[Docs/CL-Skill_UserGuide.md](Docs/CL-Skill_UserGuide.md)

手册包含全部菜单命令、快捷键、操作流程、在线升级和故障排查说明。
在 Allegro 中可通过 `CL-Skill > Other > Help` 或快捷键 `hp` 打开。

当前快捷入口：

| 快捷键 | 功能 |
| --- | --- |
| `al` | Align Tool |
| `cx` | Creat Xnet |
| `dx` | Delete Xnet |
| `sk` | Auto Adjust Silkscreen |
| `ud` | Update |
| `bd` | Baidu Pan Download |
| `hp` | Help |

# CL-Skill GitHub 在线升级

本目录可以直接推送到 GitHub。升级包放在 `packages`，版本清单是
`manifest.json`。CL-Skill 会自动解析清单中的相对包地址，因此不再依赖本地服务器。

## 推送到 GitHub

1. 在 GitHub 创建公开仓库，例如 `CL-Skill-Update`。
2. 在本目录初始化并推送：

```powershell
git init -b main
git add .
git commit -m "Initial CL-Skill update repository"
git remote add origin https://github.com/<账号>/<仓库>.git
git push -u origin main
```

3. 配置客户机从 GitHub 读取清单：

```powershell
.\Configure_GitHub.ps1 `
  -RepositoryUrl "https://github.com/<账号>/<仓库>.git" `
  -Mode JsDelivr
```

默认使用 jsDelivr 读取 GitHub 仓库，兼顾国内网络访问速度和缓存刷新：

`https://cdn.jsdelivr.net/gh/<账号>/<仓库>@main/manifest.json`

也可以改用 GitHub Contents API：

```powershell
.\Configure_GitHub.ps1 `
  -RepositoryUrl "https://github.com/<账号>/<仓库>.git" `
  -Mode Api
```

也可以使用 GitHub Pages：

```powershell
.\Configure_GitHub.ps1 `
  -RepositoryUrl "https://github.com/<账号>/<仓库>.git" `
  -Mode Pages `
  -PagesUrl "https://<账号>.github.io/<仓库>/"
```

也可以直接使用 GitHub Raw：

```powershell
.\Configure_GitHub.ps1 `
  -RepositoryUrl "https://github.com/<账号>/<仓库>.git" `
  -Mode Raw
```

Raw 的地址为：

`https://raw.githubusercontent.com/<账号>/<仓库>/main/manifest.json`

## 发布新版本

在 PowerShell 中执行：

```powershell
.\Build_Installer.ps1 -Version 1.0.2 -Notes "本次更新说明"
git add .
git commit -m "Release 1.0.2"
git push
```

推送后重新进入 Allegro，点击
`CL-Skill > Other > Update > Check for Updates`。如果已是最新版会直接
弹窗提示；发现新版本会打开下载窗口，将 EXE 下载到 `CL-Skill\Downloads`，
校验通过后不会自动执行。

## 本地测试备用方案

## 本地测试

1. 双击 `Start_UpdateServer.cmd`。
2. 保持服务器窗口运行。
3. 启动 Allegro，点击
   `CL-Skill > Other > Update > Check and Install Online`。
4. 本地默认清单地址为 `http://127.0.0.1:8765/manifest.json`。

脚本会：

1. 从 `C:\Cadence\SPB_Data\CL-Skill` 收集插件文件。
2. 排除 `Updater`、`Logs` 和 `Backups`。
3. 生成 `packages\CL-Skill-版本号.zip`。
4. 计算 SHA256。
5. 更新 `manifest.json`。

正式部署时，将整个目录上传到公司 HTTP/HTTPS 静态文件服务器，
然后修改客户机上的：

`C:\Cadence\SPB_Data\CL-Skill\Updater\config.json`

将 `manifestUrl` 改为正式清单地址。

## 更新原则

- 只有远端版本高于本地版本时才安装。
- 每次安装前自动备份到 CL-Skill 的 `Backups` 目录。
- 下载包必须通过 SHA256 校验。
- 更新完成后需要重启 Allegro。
