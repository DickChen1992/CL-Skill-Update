# CL-Skill V2.1.0

发布文件：

```text
CL-Skill-Setup-V2.1.0.exe
```

SHA256：

```text
45E6F644D2DFE6CD38F29FDA12ED4A30A5C79F80CBBA80093DC57C2ED03364FB
```

本次更新：

- CM Setup 集成 Match Group Create、Delete 和 Delete All。
- Batch Diffpair 新增 Delete All。
- Xnet 新增 Delete All。
- 所有 Delete All 操作均需要两次确认。
- 差分对全局删除会跳过信号模型生成的差分对。
- Xnet 全局删除会移除全部 Xnet 定义并重建连接。
- Match Group 支持点选、框选、选中高亮、Done 后命名和自动删除高亮。
- Signal、Batch、Xnet、Match Group 四排按钮统一左右边界。
- 独立 Xnet 菜单和 `cx`/`dx` 快捷键继续移除。
- Quick Match Group 随安装包进行 Cadence 原生 SKILL 加密。

兼容性：

- Allegro PCB Editor 16.6。
- 升级清单内部版本为 `2.10`。

验证：

- 本地构建和完整安装测试已通过。
- 菜单解析、授权、加密负载、CM Setup、Xnet、Match Group 和升级版本测试通过。
