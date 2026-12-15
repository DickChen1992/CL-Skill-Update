# CL-Skill V2.2.3 用户手册

适用环境：Allegro PCB Editor 16.6  
作者：Chen Long

## 1. 安装与升级

1. 保存并关闭全部 Allegro 窗口。
2. 运行 `CL-Skill-Setup-V2.2.1.exe`。
3. 使用原有安装目录，例如 `C:\Cadence\SPB_Data\CL-Skill`。
4. 完成授权后重新启动 Allegro。

CL-Skill 自有 Skill 为明文源码，安装后可直接查看和修改。历史第三方工具继续保持原加密格式，由各工具自己的密码加载。

## 2. 主菜单

### Board Initial Tools

- Auto Artwork
- Fabrication Setup
- Paste Color
- Auto Adjust Silkscreen

### Layout Tools

- Cline to Shape
- Auto Place Via
- Cline Cut
- Create Outline Shape
- Quick Arrange Comp
- Pin Align
- CM Setup
- Quick Cline Window
- Place Chinese Text
- copper_void

### Manufacture Output

命令：`MO` 或 `mo`

初始化设置：

- 光绘层设置
- 自动丝印调整
- 拼版设置
- 工艺设置

资料输出：

- Drill Output
- Gerber Output
- Place Output
- BOM Output
- Board Outline
- Silkscreen Drawing
- Production Output

### Other

- Align Tool
- Copy Color
- License / Activation
- Update
- Help
- Uninstall CL-Skill

符号编辑器菜单：

- Rename Pin Number

## 3. Manufacture Output

### 工艺设置

点击“工艺设置”会直接打开 Fabrication Setup。可在其中设置：

- 板框和工艺图框
- 叠层与过孔剖面
- 钻孔表排列
- 制板工艺说明
- 尺寸标注
- IPC 等级、表面处理和阻焊/丝印颜色

### 钻孔输出

钻孔使用独立的 `CLS_DrillOutput`，直接调用 Allegro 原生 `nctape/ncroute`，不依赖 EDA365 钻孔函数。

输出目录：

```text
<PCB>_Production/01_制版文件/
```

固定输出四个文件：

```text
<PCB>.drl
<PCB>.rou
nc_param.txt
nc_tools_auto.txt
```

校验规则：

- `.drl/.rou` 必须存在且内容非空，兼容系统 TSD 加密。
- `nc_param.txt` 必须包含 Enhanced Excellon 参数。
- `nc_tools_auto.txt` 必须包含有效 `Txx` 刀具声明。

如果原生自动刀具表不存在，会从 `ncdrill.log` 的刀具表生成。

### 一键输出

“Production Output”依次执行：

1. 光绘层设置
2. 自动丝印调整
3. 钻孔文件输出
4. 光绘文件输出
5. 板框文件输出
6. 坐标文件输出
7. BOM 输出
8. 丝印图输出

任一步骤失败时流程停止，并显示失败步骤。

### 丝印文件输出

- 丝印 PDF 使用彩色模式，不再强制黑白。
- 文字作为彩色矢量内容导出。
- PDF Film 同时包含顶层/底层焊盘、阻焊和钢网开窗；过孔不导出，颜色调整只作用于临时 PDF 板。
- 丝印图仅输出 SST_REF 和 SSB_REF，不输出 SST_VAL、SSB_VAL。
- 输出时关闭对象自定义颜色，避免网络、器件或焊盘的高亮色混入丝印图。
- 焊盘和丝印图形统一使用浅灰色，REF DES 字符使用深绿色。

## 4. QuickGrids

QuickGrids 随 CL-Skill 自动加载，不增加菜单项。

```text
g 0.1
g 1
g 2
G 0.5
```

数值使用当前设计单位。

## 5. 快捷键

| 快捷键 | 功能 |
| --- | --- |
| `la` | 授权与激活 |
| `hp` | 帮助 |
| `aw` | Auto Artwork |
| `pc` | Paste Color |
| `al` | Align Tool |
| `cy` | Copy Color |
| `ct` | Place Chinese Text |
| `pp` | Cline to Shape |
| `av` | Auto Place Via |
| `xc` | Cline Cut |
| `os` | Create Outline Shape |
| `qw` | Quick Cline Window |
| `qr` | Quick Arrange Comp |
| `dq` | Pin Align |
| `qd` | CM Setup |
| `sk` | Auto Silkscreen |
| `rp` | Rename Pin Number |
| `ud` | 更新 |
| `un` | 卸载 |

### 自动丝印调整

- 自动丝印恢复为原有 CL-Skill 调整方案，不再调用 Label Tune。
- 文字使用器件实际旋转角度，大型方形 IC 的 90° 字符顺时针旋转 90°。
- 字符以完整丝印外框中心为正中心，并统一使用 0402 文字块。
## 6. 目录与备份

主要目录：

```text
ProductionData/
DrillOutput/
FabricationSetup/
QuickGrids/
QuickDiffpair/
QuickArrangeComponents/
SilkAdjust/
CopperVoid/
AutoArtwork/
```

升级前的安装内容会保存到：

```text
Backups/
```

## 7. 常见问题

### Skill 未加载

关闭 Allegro 后重新启动。检查：

```text
<DataRoot>/pcbenv/allegro.ilinit
```

其中应包含 CL-Skill 启动标记和模块加载项。

### QuickGrids 命令不存在

重新启动 Allegro，并确认安装目录中存在：

```text
QuickGrids/quick_grids.il
```

### 钻孔校验失败

检查四个输出文件是否存在。系统加密的 `.drl/.rou` 只检查内容非空；`nc_tools_auto.txt` 必须包含 `T01` 等刀具声明。

### 工艺设置打不开

确认：

```text
FabricationSetup/FabricationSetup.il
FabricationSetup/FabricationSetup.form
```

两个文件均存在。
