# CL-Skill V2.02

发布文件：

```text
CL-Skill-Setup-V2.02.exe
```

SHA256：

```text
E2C40269B7D5760145CBAC4D1F52267F54CC0031F34F2341076C18E5614521DD
```

## 本次更新

- `Output Tools` 移动到 `CL-Skill` 菜单下。
- 二级菜单为 `Assembly_Outline Data`。
- 输出位号图、坐标文件、ADT/ADB DXF 时自动添加 PCB 文件名前缀。
- `Assembly_Outline Data` 不再执行 Auto Artwork。
- `Assembly_Outline Data` 不再执行 Auto Adjust Silkscreen。
- 仅创建贴片资料和板框资料输出所需的 Film。
- Drill Output 保持彻底移除。
- 安装程序、清单、帮助、授权界面和程序版本统一为 `V2.02`。

## 输出示例

```text
02_贴片文件/
  <board>_坐标文件.xlsx
  <board>_位号图.pdf
  钢网文件/
    *.art
03_板框文件/
  <board>_ADT.dxf
  <board>_ADB.dxf
```
