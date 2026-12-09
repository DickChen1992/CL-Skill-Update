# CL-Skill V2.0.4

发布文件：

```text
CL-Skill-Setup-V2.0.4.exe
```

SHA256：

```text
3813F069EE2A8C905D5F62C929592059FAD21B43F00EBC07399DFF8F8638C4C5
```

## 本次修复

- 修复 ProductionData 在加密安装环境下错误回退到 `pcbenv/ProductionData` 的问题。
- ProductionData 现在通过实际的 `CLS_ProductionData_Helper.ps1` 检测安装根目录。
- 帮助文档改为明文 `CL-Skill_UserGuide.md.txt`，避免被 `%TSD-Header-###%` 容器封装。
- 恢复独立 HelpUI 窗口，避免 Allegro 内部 Form 的排版限制。
- HelpUI 读取明文 GBK `.dat` 资源，不读取 Markdown/TXT，也不受原文档加密容器影响。
- 帮助窗口使用清晰的标题区、可滚动中文正文和独立关闭按钮。
- 中文手册包含工具用途、操作步骤、输出目录、推荐流程和常见问题。
- 完整中文手册包含所有工具的用途、操作步骤、输出目录、推荐流程和常见问题。
- 保留 V2.0.3 的 SKILL 源码加密、运行时受保护加载和升级清理能力。
- 新增 ProductionData Helper 路径和明文帮助文档回归检查。

## 说明

V2.0.4 更新清单内部版本为 `2.04`，旧版 `2.02` 和 `2.03` 均可正确识别本次升级。
