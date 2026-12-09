# CL-Skill V2.0.4

发布文件：

```text
CL-Skill-Setup-V2.0.4.exe
```

SHA256：

```text
7437CDF109EC56AAE0CB5D80F0F12E676F0948E2784871013AE0B3AA9A9A97E5
```

## 本次修复

- 修复 ProductionData 在加密安装环境下错误回退到 `pcbenv/ProductionData` 的问题。
- ProductionData 现在通过实际的 `CLS_ProductionData_Helper.ps1` 检测安装根目录。
- 帮助文档改为明文 `CL-Skill_UserGuide.md.txt`，避免被 `%TSD-Header-###%` 容器封装。
- 帮助入口改为 Allegro 内部原生文本窗口，不再启动外部 HelpUI。
- 帮助正文直接包含在加密 SKILL 中，运行时只使用自动清理的临时显示文件。
- 升级时自动删除旧的外部 HelpUI 和受保护 `.md` 帮助文件。
- 保留 V2.0.3 的 SKILL 源码加密、运行时受保护加载和升级清理能力。
- 新增 ProductionData Helper 路径和明文帮助文档回归检查。

## 说明

V2.0.4 更新清单内部版本为 `2.04`，旧版 `2.02` 和 `2.03` 均可正确识别本次升级。
