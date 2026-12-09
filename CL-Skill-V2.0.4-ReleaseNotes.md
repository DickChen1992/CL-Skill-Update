# CL-Skill V2.0.4

发布文件：

```text
CL-Skill-Setup-V2.0.4.exe
```

SHA256：

```text
E03B47F581B9D3C8290D7D7FC0D2D1EF01148D98D385FBCE0FE5AADC0B413C61
```

## 本次修复

- 修复 ProductionData 在加密安装环境下错误回退到 `pcbenv/ProductionData` 的问题。
- ProductionData 现在通过实际的 `CLS_ProductionData_Helper.ps1` 检测安装根目录。
- 帮助文档改为明文 `CL-Skill_UserGuide.md.txt`，避免被 `%TSD-Header-###%` 容器封装。
- 帮助入口改为 Allegro 内部原生文本窗口，不再启动外部 HelpUI。
- 帮助正文直接包含在加密 SKILL 中，运行时只使用自动清理的临时显示文件。
- 升级时自动删除旧的外部 HelpUI 和受保护 `.md` 帮助文件。
- 帮助主界面改为 Allegro 原生 Form，分区显示重点工具、快捷命令和维护排错。
- 顶部重点和快捷方式使用粗体显示。
- 中央使用可滚动只读文本框显示完整中文手册，避免固定坐标文字重叠。
- 修复 Allegro 16.6 `gets` 参数顺序导致的帮助读取错误。
- 完整中文手册包含所有工具的用途、操作步骤、输出目录、推荐流程和常见问题。
- 保留 V2.0.3 的 SKILL 源码加密、运行时受保护加载和升级清理能力。
- 新增 ProductionData Helper 路径和明文帮助文档回归检查。

## 说明

V2.0.4 更新清单内部版本为 `2.04`，旧版 `2.02` 和 `2.03` 均可正确识别本次升级。
