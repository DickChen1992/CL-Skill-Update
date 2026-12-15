# CL-Skill V2.2.3

CL-Skill V2.2.3 changes the QuickGrids shortcuts to g/G and includes the current automatic silkscreen behavior.

Highlights:

- `Pin Align` is available under `CL-Skill > Layout Tools`.
- Canvas shortcut `dq` opens the two-pin alignment command.
- The first point-selected pin remains fixed; the second pin's component moves.
- Flyline movement selects horizontal or vertical alignment using the shorter distance.
- Pin alignment geometry follows the V2.1.2 branch and direction behavior.
- The command remains active after each aligned pair; right-click `Done` finishes it.
- Selected reference and target pins are highlighted, then cleared after each pair.
- The encrypted Pin Align SKILL file now passes Cadence load validation.
- `copper_void` is available under `CL-Skill > Layout Tools`.
- Allegro command renamed from `pcv` to `cv`.
- Canvas shortcut `cv` opens `copper_void`.
- The cutout boundary is derived from the primary package silkscreen.
- Open or multi-segment silkscreen outlines are closed into a regular rotated
  rectangle.
- Corners use a dynamic `12-20 mil` radius based on the component short side.
- The default target is only `GND` and `GND_*` dynamic copper.
- Detailed pad, solder-mask, and paste-mask union processing is intentionally
  excluded to keep the command fast.
- Batch Diffpair adds a confirmed Delete All action.
- Xnet adds a confirmed Delete All action.
- All four operation rows share aligned left and right button edges.
- Match Group section added under CM Setup.
- Match Group Create supports point-select and box-select of nets.
- Match Group Delete removes the group containing any selected net.
- Match Group Delete All requires two confirmation dialogs.
- Selected Match Group Create nets are persistently highlighted and cleared
  before the naming dialog is displayed.
- Menu entry renamed to `CM Setup`.
- Xnet Create and Delete are integrated into the CM Setup window.
- Blank or invalid Xnet picks keep the command active; right-click Done is the
  normal action that finishes the command.
- Standalone Create Xnet and Delete Xnet menu entries are removed.
- Standalone `cx` and `dx` Xnet shortcuts are removed.
- Single and automatic multi-net differential-pair creation.
- Single and wildcard-based batch differential-pair deletion.
- Batch creation and deletion use matching positive/negative wildcard dialogs.
- Automatic P/N naming removes the positive/negative marker from the default
  differential-pair name.
- Stability fixes defer Form actions with `axlShellPost` and prevent active
  operations from being interrupted by window or button events.
- Install-time machine-bound activation with machine-code copying and
  activation-key entry directly in the installer.
- Ed25519 license verification with product isolation for `CLSKILL`/`CL1`.
- No authorization window during Allegro startup or PCB opening.
- Standard resizable help window with navigation, search, formatted content,
  and authorization access.
- Byte-exact packaging for password-protected `.il` files.
- Build-time Cadence-native encryption for all currently plaintext SKILL
  sources, including `.il`, `.ile`, and `.zsking` payload files.
- Runtime password-protected `load`/`loadi` registration without writing
  decrypted SKILL source files to disk.
- Upgrade cleanup removes obsolete plaintext SKILL files and strips SKILL
  source entries from CL-Skill-managed backup archives.
- Stable `CL-Skill > Output Tools > Assembly_Outline Data` menu structure.
- Alternate `allegro1.ilinit` cleanup without removing EDA365 or other tools.
- Preserve existing `allegro.ilinit` content and EDA365 startup registration.
- Add the integrated one-click data workflow for assembly/stencil and
  board-outline packages.
- Add filename prefixes to assembly PDF, coordinate XLSX, and ADT/ADB DXF.
- Remove automatic Auto Artwork and Auto Adjust Silkscreen execution.
- Remove Drill Output, NC Drill, NC Route, and drill-table behavior.

Build and verify:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\installer\releases\2.0\build.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File .\installer\releases\2.0\test-install.ps1
```

`build.ps1` generates a random password for each build, encrypts the secured
payload copy with Cadence `encrypt`, and records the matching package setting
in `.stage\installer-security.json`. An explicit password can be supplied with
`-SkillPassword` when a reproducible build is required.

The installer writes only the protected SKILL files to the target computer.
`CL-Skill_Paths.il` remains a generated configuration file and contains only
paths plus the split runtime loading key; it is not a copy of a SKILL tool
source file.

Help content is distributed as plaintext `Docs\CL-Skill_UserGuide.md.txt` and
`Docs\CL-Skill_UserGuide.txt`. The `.md.txt` extension prevents enterprise
document-protection filters from wrapping the guide in a `%TSD-Header-###%`
container before packaging.

Release installer:

```text
dist\CL-Skill\CL-Skill-Setup-V2.2.3.exe
```
