# CL-Skill 详细使用手册

适用环境：Allegro PCB Editor 16.6  
适用版本：CL-Skill V2.0.5 及以上  
菜单位置：`CL-Skill`

> 安装、升级或新增 Skill 后，请完全退出 Allegro 再重新启动，使菜单、快捷键和命令重新加载。

## 目录

1. [快速开始](#快速开始)
2. [快捷键与命令总表](#快捷键与命令总表)
3. [Auto Artwork](#1-auto-artwork)
4. [Paste Color](#2-paste-color)
5. [Align Tool](#3-align-tool)
6. [Copy Color](#4-copy-color)
7. [Place Chinese Text](#5-place-chinese-text)
8. [Cline to Shape](#6-cline-to-shape)
9. [Auto Place Via](#7-auto-place-via)
10. [Cline Cut](#8-cline-cut)
11. [Create Outline Shape](#9-create-outline-shape)
12. [Create Panel Artwork](#10-create-panel-artwork)
13. [Quick Cline Window](#11-quick-cline-window)
14. [Creat Xnet](#12-creat-xnet)
15. [Delete Xnet](#13-delete-xnet)
16. [Quick Arrange Comp](#14-quick-arrange-comp)
17. [Quick Create Dpair](#15-quick-create-dpair)
18. [Auto Adjust Silkscreen](#16-auto-adjust-silkscreen)
19. [Rename Pin Number](#17-rename-pin-number)
20. [Update](#18-update)
21. [Help](#19-help)
22. [Uninstall CL-Skill](#20-uninstall-cl-skill)
23. [Output Tools](#output-tools)
24. [高级命令与故障排查](#高级命令与故障排查)

---

## 快速开始

### 推荐操作顺序

1. 打开 Allegro PCB Editor。
2. 打开需要处理的 `.brd` 或封装 `.dra` 文件。
3. 在画布中直接输入快捷键，或在命令栏输入完整命令。
4. 按 Allegro 底栏、弹出菜单或表单提示完成选择。
5. 执行批量修改前先备份设计。
6. 安装或升级 CL-Skill 后重启 Allegro。

### 快捷键输入规则

- 快捷键不需要按 Enter。
- 快捷键统一使用小写字母。
- 在 Allegro 命令栏中也可以输入表中列出的完整命令。
- 快捷入口可以被其他 Skill 或个人函数键覆盖；冲突时修改
  `CL-Skill\Shortcuts\CL-Skill_Shortcuts.il`。

### 主要安装路径

```text
C:\Cadence\SPB_Data\CL-Skill
C:\Cadence\SPB_Data\pcbenv\allegro.ilinit
C:\Cadence\SPB_Data\pcbenv\PanelLib
```

### 自动加载保护

菜单加载时会检查 Xnet、Delete Xnet、Quick Arrange、Quick Dpair 和
Auto Adjust Silkscreen 的底层函数。发现缺失时会自动补加载对应文件，
避免出现 `Command not found`。

---

## 快捷键与命令总表

| 快捷键 | 菜单名称 | 主要命令 | 作用 |
| --- | --- | --- | --- |
| `aw` | Board Initial Tools > Auto Artwork | `CLS_AutoArtwork` / `Autoart` | 重建 PCB 光绘 Film |
| `pd` | CL-Skill > Output Tools > Assembly_Outline Data | `CLS_ProductionData` | 输出贴片资料和板框资料 |
| `pc` | Board Initial Tools > Paste Color | `CLS_PasteColor` / `colorpaste` | 应用当前加载的颜色方案 |
| `al` | Other > Align Tool | `CLS_AlignTool` / `zmalign` | 启动对象对齐工具 |
| `cy` | Other > Copy Color | `colorcopy` | 导出当前设计的颜色配置 |
| `ct` | Layout Tools > Place Chinese Text | `acn` | 放置中文文字 |
| `pp` | Layout Tools > Cline to Shape | `c2s` | 将 Cline 转换为 Shape |
| `av` | Layout Tools > Auto Place Via | `zadv` | 自动放置过孔 |
| `xc` | Layout Tools > Cline Cut | `cline_segs_cut` | 切割 Cline |
| `os` | Layout Tools > Create Outline Shape | `outline_shape_create` | 创建板框 Shape |
| `pa` | Output Tools > Create Panel Artwork | `CLS_CreatePanelArtwork` | 创建拼板 Artwork |
| `qw` | Layout Tools > Quick Cline Window | `qcw` | 根据 Cline 创建阻焊开窗 |
| `cx` | Layout Tools > Creat Xnet | `CLS_OpenCreatXnet` | 连续创建 Xnet |
| `dx` | Layout Tools > Delete Xnet | `CLS_OpenDeleteXnet` | 连续删除 Xnet |
| `qr` | Layout Tools > Quick Arrange Comp | `CLS_OpenQuickArrange` | 快速分组排列元件 |
| `qd` | Layout Tools > Quick Create Dpair | `CLS_OpenQuickDpair` | 快速创建差分对 |
| `sk` | Board Initial Tools > Auto Adjust Silkscreen | `CLS_OpenAutoSilk` | 统一并居中丝印字符 |
| `rp` | Rename Pin Number | `CLS_RenamePinNumber` / `rpn` | 重命名封装引脚号 |
| `ud` | Update | `CLS_OpenUpdate` | 检查并下载在线升级包 |
| `la` | Get License / Activation | `CLS_OpenActivation` | 查看机器码并激活软件 |
| `hp` | Help | `CLS_Help` | 打开用户手册 |
| `un` | Uninstall CL-Skill | `CLS_Uninstall` | 卸载 CL-Skill |

---

## 安装与授权

**安装窗口：** 显示机器码、激活码输入框和“激活”按钮  
**安装授权：** CL-Skill 安装窗口  
**快捷键：** `la`

CL-Skill 在安装阶段完成授权。未激活时，安装器不会部署 CL-Skill 源文件。

### 首次安装

1. 打开 CL-Skill 安装程序。
2. 安装窗口自动显示本机机器码，点击“复制机器码”。
3. 打开 `keygen\CL-Skill_Keygen_V1.01.exe`，选择 `CL-Skill`，粘贴机器码并生成激活码。
4. 将激活码粘贴回安装窗口，点击“激活”。
5. 只有激活成功后，“开始安装”按钮才会启用。
6. 点击“开始安装”；安装完成后重新启动 Allegro。

### 正常启动

- Allegro 启动时不会自动弹出授权窗口。
- PCB 文件会正常打开，授权检查不会阻塞文件加载。
- 安装时已经激活的电脑会直接显示完整 CL-Skill 菜单。
- 如果授权文件丢失，CL-Skill 菜单只显示 `Get License`；点击后可重新激活，其他工具在激活成功后立即出现。

### 产品隔离

激活密钥的签名内容包含产品标识 `CLSKILL` 和授权版本 `CL1`。因此：

- 同一台电脑在不同软件中会显示不同机器码。
- 即使输入相同机器码，不同软件生成的密钥也不同。
- 其他软件的密钥不能激活 CL-Skill，CL-Skill 密钥也不能用于其他软件。

授权文件优先保存在 `CL-Skill\License\license.json`；如果安装目录不可写，
则保存到当前用户的 `%LOCALAPPDATA%\CL-Skill\license.json`。更换主板、
系统 MachineGuid 或系统盘后，机器码会变化，需要重新申请激活码。

---
## 1. Auto Artwork

**菜单：** `CL-Skill > Board Initial Tools > Auto Artwork`  
**快捷键：** `aw`  
**命令：** `CLS_AutoArtwork` 或 `Autoart`

### 用途

自动重建 PCB 的光绘 Film 定义，适合需要快速建立标准 Gerber Film 的普通 PCB。

### 执行前检查

1. 备份当前 `.brd`。
2. 确认 `BOARD GEOMETRY/OUTLINE` 板框完整、闭合。
3. 确认 NC Drill 已生成。
4. 工具会检查 NC Legend 层；未生成 NC Drill 时提示：

   ```text
   Please NC DRILL First
   ```

5. 确认当前设计的层叠与设计规则已经设置完成。

### 操作步骤

1. 打开 PCB。
2. 生成 NC Drill 数据。
3. 输入 `aw` 或点击 `Auto Artwork`。
4. 等待 Film 创建完成。
5. 打开 `Setup > Artwork` 检查 Film 列表。
6. 逐项检查 Film 包含的层、格式、单位和输出目录。

### 会自动创建的主要内容

- 每个 Etch 层的独立 Film，前缀为 `01_`、`02_` 等。
- `DRILL`
- `PASTEMASK_TOP` / `PASTEMASK_BOTTOM`
- `SST_VAL` / `SSB_VAL`
- `SST_REF` / `SSB_REF`
- `SOLDERMASK_TOP` / `SOLDERMASK_BOTTOM`
- `SILKSCREEN_TOP` / `SILKSCREEN_BOTTOM`
- `ADT` / `ADB`
- `ALL`

### 重要注意

- 工具会先删除当前设计中已有的 Artwork Film，再重新创建 Film。
- 执行过程中会切换层可见性。执行完成后应检查颜色和可见层是否符合当前操作习惯。
- 如果 Film 名称已被其他流程使用，应先确认是否可以替换。
- 这不是通用拼板工具；拼板请使用 Create Panel Artwork。

---

## 2. Paste Color

**菜单：** `CL-Skill > Board Initial Tools > Paste Color`  
**快捷键：** `pc`  
**命令：** `CLS_PasteColor` 或 `colorpaste`

### 用途

将当前已加载的图层颜色方案应用到当前 PCB，不修改 PCB 几何。

### 操作步骤

1. 打开目标 PCB。
2. 输入 `pc`。
3. 工具设置调色板和常用 Class/Subclass 颜色。
4. 调用 `axlVisibleUpdate` 刷新画面。
5. 检查丝印、阻焊、钻孔、DRC 和 Etch 层颜色是否清晰。

### 说明

- CL-Skill 默认加载 `PasteColor\MyColor.il` 中自带的颜色方案。
- 如果先手动加载了 Copy Color 生成的 `MyColor.il`，`colorpaste` 命令会被新文件重新定义，之后 `pc` 使用新方案。
- 当前设计中不存在的层会被自动跳过。
- 颜色配置一般随设计或个人环境保存，正式交付前应确认是否修改了团队标准。

---

## 3. Align Tool

**菜单：** `CL-Skill > Other > Align Tool`  
**快捷键：** `al`  
**命令：** `CLS_AlignTool`；底层命令 `zmalign`

### 用途

用于元件、文字或其他可选对象的边缘对齐、中心对齐和间距分布。适合批量整理器件、丝印、结构件和测试点。

### 操作步骤

1. 打开 PCB。
2. 先选中需要处理的对象，或启动工具后按界面提示选择。
3. 输入 `al`。
4. 在 Align Tool 表单中选择对齐方式，例如：
   - 左侧对齐
   - 右侧对齐
   - 顶部对齐
   - 底部对齐
   - 水平中心对齐
   - 垂直中心对齐
   - 水平/垂直等间距分布
5. 选择基准对象或基准边。
6. 点击执行、Apply 或 Done。
7. 检查移动结果，必要时使用 Allegro Undo。

### 注意

- 不同版本的 Align Tool 表单按钮可能略有差异，以界面提示为准。
- 固定对象、锁定对象或不可移动对象可能导致对齐失败。
- 执行前建议备份或保存设计，并确认参考元件选择正确。
- 直接输入 `zmalign` 也可以启动同一个工具。

---

## 4. Copy Color

**菜单：** `CL-Skill > Other > Copy Color`  
**快捷键：** `cy`  
**命令：** `colorcopy`

### 用途

读取当前 Allegro 调色板和常用 Class/Subclass 颜色，生成可重复使用的 `MyColor.il` 颜色脚本。

### 操作步骤

1. 打开颜色配置正确的源 PCB。
2. 输入 `cy`。
3. 工具在当前 Allegro 工作目录生成：

   ```text
   ./MyColor.il
   ```

4. 在 Allegro 命令栏中查看完成提示。
5. 将生成的 `MyColor.il` 保留在安全位置。

### 在另一个设计中应用

在目标设计中执行：

```skill
load("完整路径/MyColor.il")
colorpaste
```

命令加载后，CL-Skill 的 `pc` 也会调用新加载的 `colorpaste`。

### 注意

- `./MyColor.il` 是相对路径，通常位于 Allegro 当前工作目录。
- 菜单 `Paste Color` 默认使用 CL-Skill 自带的固定颜色方案。
- 想让所有新会话默认使用复制出来的方案，需要自行替换
  `CL-Skill\PasteColor\MyColor.il`，并保留备份。

---

## 5. Place Chinese Text

**菜单：** `CL-Skill > Layout Tools > Place Chinese Text`  
**快捷键：** `ct`  
**命令：** `acn`

### 用途

在 PCB 或封装中放置中文文字，用于丝印、装配说明、测试标识和工艺标注。

### 操作步骤

1. 打开 PCB 或封装文件。
2. 输入 `ct`。
3. 在工具窗口中输入中文内容。
4. 设置文字层、字高、字宽、旋转角度和对齐方式。
5. 在画布中指定文字放置位置。
6. 检查文字轮廓、方向和层属性。
7. 如位置不正确，使用 Allegro Move 命令调整。

### 注意

- 中文文字工具依赖 `pcbenv\add_chinese2.exe` 和 `pcbenv\freetype.dll`。
- 如果命令无法启动，检查上述两个文件是否存在。
- 放入丝印层前确认字符不会压焊盘、过孔、阻焊开窗或装配边界。
- 中文文字的笔画宽度和字高可能需要根据板厂工艺单独调整。

---

## 6. Cline to Shape

**菜单：** `CL-Skill > Layout Tools > Cline to Shape`  
**快捷键：** `pp`  
**命令：** `c2s`

### 用途

将 Cline 或 Cline 线段的走线轮廓转换为 Shape，适合制作载流铜皮、局部加宽连接或特殊铜结构。

### 操作步骤

1. 打开 PCB。
2. 在 Find 中启用 Cline 或 Cline Segment。
3. 选中需要转换的走线或走线组。
4. 输入 `pp`。
5. 按提示完成转换。
6. 检查生成 Shape 的层、网络和轮廓。
7. 重新执行 DRC，确认没有间距、短路或未连接问题。

### 注意

- 转换后对象类型会从 Cline 变为 Shape，后续编辑方法不同。
- 转换前确认网络连接关系。
- 如原走线属于动态铜或特殊约束区域，应检查转换后的铺铜行为。

---

## 7. Auto Place Via

**菜单：** `CL-Skill > Layout Tools > Auto Place Via`  
**快捷键：** `av`  
**命令：** `zadv`

### 用途

按设置自动放置过孔或过孔阵列，常用于散热、接地、屏蔽和铜皮连接。

### 操作步骤

1. 打开 PCB。
2. 确认过孔 Padstack、网络和层跨度已经定义。
3. 输入 `av`。
4. 在工具表单中设置：
   - 过孔类型或 Padstack
   - 网络
   - 间距
   - 行数、列数或阵列范围
   - 起始偏移和方向
5. 按提示选择路径、区域或基准点。
6. 预览过孔位置。
7. 确认并执行。
8. 检查过孔网络、间距、DRC 和铜皮连接。

### 注意

- 不要在没有间距约束的区域直接批量打过孔。
- 固定区域、禁布区、Keepout、板框和安装孔附近必须重点检查。
- 不同版本的工具参数和按钮名称可能有差异，以当前界面为准。

---

## 8. Cline Cut

**菜单：** `CL-Skill > Layout Tools > Cline Cut`  
**快捷键：** `xc`  
**命令：** `cline_segs_cut`

### 用途

在指定位置切断 Cline 或 Cline Segment，适合修线、删线和局部重新布线。

### 操作步骤

1. 打开 PCB。
2. 在 Find 中启用需要处理的 Cline 或 Cline Segment。
3. 输入 `xc`。
4. 按底栏提示选择走线。
5. 指定切割点、切割线或切割窗口。
6. 按 Enter、Done 或界面按钮完成切割。
7. 检查切割后两端的连接状态、线宽和网络属性。
8. 重新布线后执行 DRC。

### 注意

- 切割会产生开放端点，未重新布线前可能产生未连接 DRC。
- 差分对、等长组和阻抗线切割后需要重新检查约束。
- 操作前保存设计，必要时使用 Undo。

---

## 9. Create Outline Shape

**菜单：** `CL-Skill > Layout Tools > Create Outline Shape`  
**快捷键：** `os`  
**命令：** `outline_shape_create`

### 用途

创建板框 Shape，或根据绘制的闭合边界生成板框。

### 操作步骤

1. 打开 PCB 或封装。
2. 确认板框所在的 Class/Subclass，通常为：

   ```text
   BOARD GEOMETRY/OUTLINE
   ```

3. 输入 `os`。
4. 按工具提示选择已有闭合线/Shape，或逐点绘制边线。
5. 设置线宽、层和闭合方式。
6. 完成闭合后点击 Done。
7. 检查板框是否唯一、闭合、无自交和重复段。
8. 重新计算板框和 DRC。

### 注意

- 板框应是闭合轮廓，避免使用普通 Line 代替 Board Outline。
- 板框修改后，铜皮、禁布区、尺寸标注和拼板数据可能需要刷新。
- 生产前必须与结构图或 DXF 核对尺寸。

---

## 10. Create Panel Artwork

**菜单：** `CL-Skill > Output Tools > Create Panel Artwork`  
**快捷键：** `pa`  
**命令：** `CLS_CreatePanelArtwork`；底层命令 `maedge`

### 用途

创建 PCB 拼板、工艺边、Mark 点和辅助边框。

### 执行前检查

工具会自动检查以下 PanelLib 文件：

```text
hole_3mm-np.bsm
hole_3mm-np.dra
mark-board.bsm
mark-board.dra
pad2_00cir2_00n.pad
pad3_00cir3_00n.pad
smd1_00cir.pad
```

这些文件通常位于：

```text
C:\Cadence\SPB_Data\pcbenv\PanelLib
```

### 操作步骤

1. 打开单板 PCB。
2. 输入 `pa`。
3. 工具检查 PanelLib；缺失文件会弹窗列出名称。
4. 在界面中设置：
   - 拼板方向与数量
   - X/Y 间距
   - 工艺边宽度
   - Mark 点位置
   - 定位孔和工具孔
   - 是否需要 V-Cut 或邮票孔
5. 在画布中确认拼板基准点。
6. 生成拼板图形。
7. 检查板框、工艺边、Mark 点、定位孔和器件干涉。
8. 检查拼板和分板方向是否符合板厂要求。

### 注意

- 拼板前先备份单板。
- 拼板间距和工艺边必须符合板厂加工能力。
- Mark 点周围应保持禁止布线和禁止丝印区域。
- 如果 PanelLib 缺失，重新安装 CL-Skill 或补齐 PanelLib。

---

## 11. Quick Cline Window

**菜单：** `CL-Skill > Layout Tools > Quick Cline Window`  
**快捷键：** `qw`  
**命令：** `qcw`

### 用途

根据 Cline 或 Cline Segment 自动生成阻焊开窗 Shape。

### 工作规则

- 顶层 Cline 生成到 `BOARD GEOMETRY/SOLDERMASK_TOP`。
- 底层 Cline 生成到 `BOARD GEOMETRY/SOLDERMASK_BOTTOM`。
- 工具以圆形端帽提取走线轮廓。
- Expansion 大于 0 时，轮廓按输入值向外扩展。
- 无法判断层或无法生成轮廓的对象会被跳过。

### 操作步骤

1. 打开 PCB。
2. 预选 Cline，或启动命令后选择 Cline。
3. 输入 `qw`。
4. 在 `Soldermask opening expansion` 输入非负扩展值。
5. 左键选择或框选 Cline/Cline Segment。
6. 工具立即创建阻焊开窗。
7. 继续选择下一批对象。
8. 右键 Done 结束命令。

### 返回信息

Allegro 状态栏会显示：

```text
selected
created
skipped_layer
poly_failed
expand_failed
create_failed
expansion
```

### 注意

- Expansion 可以是 0，但不能为负数。
- 如果提示没有检测到 Cline，点击位置应更靠近走线中心。
- 调试对象识别信息时，可在命令栏输入：

  ```text
  qcwdbg
  ```

---

## 12. Creat Xnet

**菜单：** `CL-Skill > Layout Tools > Creat Xnet`  
**快捷键：** `cx`  
**命令：** `CLS_OpenCreatXnet`；底层命令 `CreatXnet`、`Creat Xnet` 或 `XnetPro`

### 用途

为两脚串联器件创建 Xnet，使工具能够识别器件两侧的独立网络。

### 适用器件

- 必须正好有两个引脚。
- 引脚编号必须为 `1` 和 `2`。
- 常见对象包括电阻、电感、磁珠和 0 Ω 连接器件。
- 不符合条件的器件会被跳过。

### 连续操作步骤

1. 打开 PCB。
2. 输入 `cx`。
3. 左键点选一个两脚串联器件。
4. 工具立即为当前器件设置信号模型，并准备下一次选择。
5. 继续点选其他器件。
6. 全部选完后右键打开菜单，选择 `Done`。
7. 工具保存设计并重建 Xnet。
8. 查看状态栏中的成功、跳过和 Xnet 数量变化。

### 原理

- 为器件设置信号模型 `resistor50`。
- 清除可能阻止 Xnet 生成的 `NO_XNET_CONNECTION` 属性。
- 右键 Done 后执行保存，使 Allegro 16.6 重新建立 Xnet 数据库。

### 注意

- 右键 Done 只用于结束命令，不需要每选一个器件就点 Done。
- 工具在 Done 时会保存设计。
- 需要至少一个有引脚 1、2 的两脚器件。
- 保存失败时，信号模型仍可能已经写入，需要手动保存并重建 Xnet。

---

## 13. Delete Xnet

**菜单：** `CL-Skill > Layout Tools > Delete Xnet`  
**快捷键：** `dx`  
**命令：** `CLS_OpenDeleteXnet`；底层命令 `DeleteXnet` 或 `Delete Xnet`

### 用途

删除器件上的 Xnet 定义，恢复为普通网络连接。

### 连续操作步骤

1. 打开 PCB。
2. 输入 `dx`。
3. 逐个点选需要删除 Xnet 的器件。
4. 每次点选后，工具立即移除器件的信号模型。
5. 继续点选其他器件。
6. 右键 Done。
7. 工具保存设计并重建 Xnet。
8. 检查状态栏中的删除列表和 Xnet 数量变化。

### 工具会删除的属性

```text
SIGNAL_MODEL
DEFAULT_SIGNAL_MODEL
```

### 注意

- 没有 `SIGNAL_MODEL` 的器件会被跳过。
- 右键 Done 会保存当前设计。
- 删除 Xnet 后，相关等长、拓扑或规则可能需要重新检查。

---

## 14. Quick Arrange Comp

**菜单：** `CL-Skill > Layout Tools > Quick Arrange Comp`  
**快捷键：** `qr`  
**命令：** `CLS_OpenQuickArrange`；底层命令 `qac`

### 用途

快速整理器件：

1. 按 RefDes 前缀分组。
2. 将同一前缀的器件放在同一行。
3. 自动统一器件方向。
4. 按器件本体、引脚和 Place Bound 计算排列位置。
5. 自动分配下一行。

### 操作步骤

1. 打开 PCB。
2. 可以预先选中器件，也可以启动命令后选择。
3. 输入 `qr`。
4. 点选或框选 `COMPONENTS`、`SYMBOLS` 或 `PINS`。
5. 工具立即整理当前选择。
6. 继续选择下一批器件。
7. 右键 Done，且当前没有新选择时结束命令。

### 排列规则

- 至少需要两个已放置且可用的器件。
- RefDes 前缀由字母部分决定，例如 `R1`、`R2`、`R10` 属于 `R` 组，
  `C1`、`C2`、`C10` 属于 `C` 组。
- 器件先归零方向，再旋转为长边垂直、短边水平。
- 每组从左到右排列，组与组之间换行。
- 默认间距变量：

  ```skill
  qacClearance
  ```

  默认值为 `0.0`；需要在 SKILL 中修改后再执行。

### 注意

- 固定器件或无法旋转的器件会增加 failed 数量。
- 排列依据包括器件本体和引脚范围，可能受异形封装影响。
- 批量移动后应检查器件间距、丝印和禁布区。

---

## 15. Quick Create Dpair

**菜单：** `CL-Skill > Layout Tools > Quick Create Dpair`  
**快捷键：** `qd`  
**命令：** `CLS_OpenQuickDpair`；底层命令 `qdp`

### 用途

创建、自动批量创建、删除和通配符批量删除差分对。

### 操作步骤

#### 方法一：手动创建或删除

1. 输入 `qd`。
2. 在 Signal Diffpair 中选择 Create 或 Delete。
3. 点选或框选两根网络；创建时会弹出差分对名称。
4. 创建成功后可以继续处理下一组，右键 Done 结束。

#### 方法二：自动处理多组网络

1. 一次选择三根及以上网络。
2. 工具按名称中的 `P/N` 或 `+/-` 自动分组。
3. 只创建或删除能够唯一匹配的网络组。
4. 无法配对、存在歧义或没有对应差分对的网络自动忽略。

#### 方法三：通配符批量创建或删除

1. 在 Batch Diffpair 中选择 Create 或 Delete。
2. 输入正极和负极通配符，例如 `MDP* / MDN*` 或 `*_P / *_N`。
3. 工具只处理匹配的差分对，不匹配的网络自动忽略。

### 默认名称

```text
DDR3_DQS0_N + DDR3_DQS0_P -> DP_DDR3_DQS0
MDIN1 + MDIP1             -> DP_MDI1
USB- + USB+               -> DP_USB
```

### 注意

- 选择两根网络时保持原有手动创建或删除方式。
- 选择三根及以上网络时启用自动多组匹配。
- 自动匹配要求两个网络名只有一处 `P/N` 或 `+/-` 差异。
- 差分对名称不能为空，也不能与现有差分对重名。
- 右键 Done 或不选择对象可结束命令。

---

## 16. Auto Adjust Silkscreen

**菜单：** `CL-Skill > Board Initial Tools > Auto Adjust Silkscreen`  
**快捷键：** `sk`  
**命令：** `CLS_OpenAutoSilk`；底层命令 `CLS_AutoSilk`

### 用途

批量统一 RefDes 和 Value 的丝印字符，并按丝印外框中心重新居中。

### 默认行为

- 处理全部器件。
- 同时处理 RefDes 和 Value。
- Label layer 支持 Silkscreen 类。
- 优先使用 0402 文本块。
- 找不到 0402 时回退到 3 号文本块。
- 根据器件旋转方向统一文字角度。
- 以 Label Tune 的 **Outline data = Silkscreen** 逻辑计算中心。
- 使用 `PACKAGE GEOMETRY/SILKSCREEN_TOP`、
  `PACKAGE GEOMETRY/SILKSCREEN_BOTTOM` 及自定义 Silkscreen 子类的最外层范围。
- 找不到丝印外框时回退到器件本体中心。

### 操作步骤

1. 打开 PCB。
2. 保存或备份当前设计。
3. 输入 `sk`。
4. 等待工具处理完成。
5. 查看完成窗口中的：
   - RefDes labels
   - Value labels
   - Failed labels
   - Text block
6. 检查丝印是否压焊盘、压阻焊开窗或互相重叠。
7. 执行 Silkscreen DRC 和人工目检。

### 高级命令

| 命令 | 作用 |
| --- | --- |
| `CLS_AutoSilk` | 全部器件，RefDes+Value，设置 0402 文本块并居中 |
| `CLS_CenterSilk` | 同上 |
| `CLS_AdjustSilk` | 同上 |
| `CLS_AdjustSilkSelected` | 仅处理已选器件，RefDes+Value，并设置文本块 |
| `CLS_CenterSilkSelected` | 仅处理已选器件，保留原有文本块 |
| `CLS_CenterRefdesSelected` | 仅处理已选器件的 RefDes |
| `CLS_CenterValueSelected` | 仅处理已选器件的 Value |
| `CLS_CenterSilkAll` | 全部器件，保留原有文本块 |

### 注意

- 固定文本可能无法移动并计入失败数量。
- 丝印外框本身不完整时，居中结果可能不理想。
- 批量处理前建议记录原始 Text Block，必要时从备份恢复。

---

## 17. Rename Pin Number

**菜单：** 仅封装/符号编辑器显示  
**快捷键：** `rp`  
**命令：** `CLS_RenamePinNumber`；底层命令 `rpn`

### 用途

批量重命名封装或符号的 Pin Number。

### 适用范围

仅在 Package Symbol Editor 或符号编辑器中使用。在普通 PCB Editor 中运行会提示工具不可用。

### 操作步骤

1. 打开需要修改的 `.dra` 封装或符号。
2. 输入 `rp`。
3. 按界面提示选择引脚或引脚范围。
4. 输入编号规则、起始编号或递增方式。
5. 预览或确认重命名结果。
6. 检查 Pin Number 是否唯一、无跳号和无重复。
7. 保存并重新编译封装。

### 注意

- 修改 Pin Number 可能影响原理图映射、网表和封装库版本。
- 修改共享库封装前应先做备份或另存新版本。
- 重新编译后建议在 PCB 中执行 `Refresh Symbol` 或重新放置验证。

---

## 18. Update

**菜单：** `CL-Skill > Other > Update`  
**快捷键：** `ud`  
**命令：** `CLS_OpenUpdate`

### 用途

检查 CL-Skill 在线清单，比较当前版本和最新版本，并下载新版安装程序。

### 操作步骤

1. 输入 `ud`。
2. 工具读取以下配置：

   ```text
   C:\Cadence\SPB_Data\CL-Skill\Updater\config.json
   ```

3. 检查主清单和备用清单。
4. 如果已经是最新版本，会显示当前版本和最新版本。
5. 如果存在新版本，可下载安装程序。
6. 下载完成后校验 SHA256。
7. 安装程序保存到：

   ```text
   C:\Cadence\SPB_Data\CL-Skill\Downloads
   ```

8. 关闭 Allegro。
9. 运行下载完成的 `CL-Skill-Setup-x.y.z.exe`。
10. 安装完成后重新启动 Allegro。

### 相关命令和文件

| 项目 | 路径或命令 |
| --- | --- |
| 更新日志 | `CLS_UpdateLog` |
| 更新配置 | `CLS_UpdateSettings` |
| 说明 | `CLS_UpdateHelp` |
| 日志文件 | `CL-Skill\Updater\last-update.log` |
| 更新结果 | `CL-Skill\Updater\last-update-result.json` |

### 注意

- 更新工具不会在 Allegro 运行时自动覆盖当前文件。
- 下载的安装包必须先关闭 Allegro 再运行。
- GitHub 网络不稳定时，工具会尝试清单中的备用地址。
- `CLS_OpenUpdate` 是稳定入口；会自动搜索常见安装目录并直接启动更新界面。
- 如果更新脚本确实缺失，工具会提示重新安装。
- 网络检查失败时，更新窗口会显示错误信息。

---

## 19. Help

**菜单：** `CL-Skill > Other > Help`  
**快捷键：** `hp`  
**命令：** `CLS_Help`

### 用途

打开 CL-Skill 用户手册窗口。

### 操作步骤

1. 输入 `hp`。
2. 在帮助窗口中查看快捷键、命令、操作步骤和注意事项。
3. 使用垂直、水平滚动条查看完整内容。
4. 点击“关闭”退出帮助。

### 手册位置

```text
C:\Cadence\SPB_Data\CL-Skill\Docs\CL-Skill_UserGuide.txt
```

详细 Markdown 版：

```text
C:\Cadence\SPB_Data\CL-Skill\Docs\CL-Skill_UserGuide.md
```

---

## 20. Uninstall CL-Skill

**菜单：** `CL-Skill > Other > Uninstall CL-Skill`  
**快捷键：** `un`  
**命令：** `CLS_Uninstall`

### 用途

卸载 CL-Skill，并清理 Allegro 启动配置中的 CL-Skill 加载项。

### 操作步骤

1. 保存所有 PCB 和封装。
2. 输入 `un`。
3. 在确认窗口中选择继续。
4. 等待卸载程序完成。
5. 关闭 Allegro。
6. 重新启动 Allegro，确认 `CL-Skill` 菜单和相关快捷键已消失。

### 注意

- 卸载会删除 CL-Skill 安装目录中的工具文件。
- 已生成的设计内容、`MyColor.il` 和历史输出文件不会自动视为备份。
- 如果还需要升级，应优先使用 Update，不要先卸载。
- 卸载脚本可能保留 Backups 目录，确认后再手工清理。

---

## Output Tools

**菜单：** `CL-Skill > Output Tools > Assembly_Outline Data`  
**快捷键：** `pd`  
**命令：** `CLS_ProdAll`

集成版仅输出贴片资料和板框资料：

```text
02_贴片文件/
  钢网文件/
  <board>_坐标文件.xlsx
  <board>_位号图.pdf
03_板框文件/
  <board>_ADT.dxf
  <board>_ADB.dxf
```

集成版不会执行 Auto Artwork 或 Auto Adjust Silkscreen，只创建本次贴片输出所需的 Film。

集成版不再创建 `01_制版文件`，不生成制版 Gerber、钻孔文件或钻孔表。

---

## 高级命令与故障排查

### Xnet 常见问题

| 现象 | 原因 | 处理 |
| --- | --- | --- |
| 器件被跳过 | 不是两脚器件，或引脚号不是 1/2 | 检查封装引脚编号 |
| 已处理但 Xnet 未出现 | 保存或数据库刷新失败 | 手动保存，重新执行 Xnet 更新 |
| Done 后没有结束 | 选择循环未收到完成事件 | 1.6.20 起 Done、取消或空选择都会清理并结束命令 |
| Xnet 再次出现异常 | 其他工具覆盖了信号模型 | 检查 `SIGNAL_MODEL` 属性 |

### Silkscreen 常见问题

| 现象 | 原因 | 处理 |
| --- | --- | --- |
| Failed labels 大于 0 | 文本固定、图层不匹配或无法移动 | 检查 Fix 状态和 Label 层 |
| 文字不在丝印中心 | 封装缺少完整丝印外框 | 补齐 Silkscreen 或使用本体中心回退 |
| 字号被意外改变 | `sk` 会设置 0402 文本块 | 使用 `CLS_CenterSilkAll` 保留字号 |

### Quick Arrange 常见问题

| 现象 | 原因 | 处理 |
| --- | --- | --- |
| 提示至少需要两个器件 | 只选择了一个或器件未放置 | 增加选择或先放置器件 |
| failed 数量增加 | 器件固定或无法旋转/移动 | 先解除 Fix |
| 排列间距不合适 | `qacClearance` 为 0 | 修改全局间距后重新执行 |

### Quick Diffpair 常见问题

| 现象 | 原因 | 处理 |
| --- | --- | --- |
| 选择网络超过两个 | 框选范围过大 | 减少选择范围 |
| 两条网络相同 | 选到了同一条网络 | 重新选择 P/N 两条网络 |
| 差分对已存在 | 名称重复 | 输入新的差分对名称 |

### Quick Cline Window 常见问题

| 现象 | 原因 | 处理 |
| --- | --- | --- |
| `skipped_layer` 增加 | 对象不属于 Top/Bottom Etch | 检查对象层 |
| `poly_failed` 增加 | 无法从对象生成轮廓 | 检查对象类型和完整性 |
| 没有检测到 Cline | 点击位置离走线太远 | 靠近走线重新点击或框选 |

### 菜单或快捷键不生效

1. 完全关闭所有 Allegro 进程。
2. 重新启动 Allegro。
3. 检查 `pcbenv\allegro.ilinit` 中是否存在 CL-Skill 加载行。
4. 检查 `Shortcuts\CL-Skill_Shortcuts.il` 是否存在快捷键冲突。
5. 重新安装 CL-Skill 1.6.13 或更高版本。

### 常用目录

```text
CL-Skill 根目录：
C:\Cadence\SPB_Data\CL-Skill

Skill 加载：
C:\Cadence\SPB_Data\CL-Skill\AutoArtwork\CL-Skill_Menu.il

快捷键：
C:\Cadence\SPB_Data\CL-Skill\Shortcuts\CL-Skill_Shortcuts.il

用户手册：
C:\Cadence\SPB_Data\CL-Skill\Docs

颜色：
C:\Cadence\SPB_Data\CL-Skill\PasteColor\MyColor.il

拼板库：
C:\Cadence\SPB_Data\pcbenv\PanelLib

Allegro 启动配置：
C:\Cadence\SPB_Data\pcbenv\allegro.ilinit
```

---

## 版本记录

| 版本 | 内容 |
| --- | --- |
| 1.6.20 | 修复 Done、取消或空选择后命令无法退出的问题，统一恢复右键菜单并结束命令 |
| 1.6.19 | 改为直接调用工具函数并增加多安装目录查找，修复 1.6.18 菜单包装执行失败 |
| 1.6.18 | 菜单自动补加载 Xnet、快速排列、差分对和丝印模块，修复其他电脑 `Command not found` |
| 1.6.16 | 修复 Update 脚本路径定位失败，并增加最新版下载页兜底 |
| 1.6.15 | 修复其他电脑点击 Update 时提示 `Command not found: CLS_UpdateInstall` |
| 1.6.14 | 增加覆盖全部菜单工具的详细 Markdown 使用手册 |
| 1.6.13 | 增加 Align Tool 快捷键 `al`，统一快捷键表和帮助文档 |
| 1.6.12 | 集成 Align Tool（`zmalign`） |
| 1.6.11 | 完善丝印居中和 Xnet 连续操作 |

文档维护：CL-Skill  
设计：Design By Chen Long
