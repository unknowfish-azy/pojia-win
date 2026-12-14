# 寒霜破甲工具 · WorkBuddy 2.0

![版本](https://img.shields.io/badge/package-2.0.2-brightgreen) ![应用](https://img.shields.io/badge/app-4.5.0-blue) ![平台](https://img.shields.io/badge/platform-Windows-0078D6) ![分支](https://img.shields.io/badge/branch-workbuddy2.0-purple)

Windows 便携版桌面工具：把自定义的提示词 / 记忆注入到多个 AI 客户端，并内置一套面向 AI Agent 的逆向工程工作台（Seep Reverse Lab v1.6.0）。

> 本分支为 **WorkBuddy 2.0** 分支：`https://github.com/unknowfish-azy/pojia-win/tree/workbuddy2.0`

## 用途

- 通过图形界面一键把 `resources/memory/` 中的提示词安装到 WorkBuddy、Claude、Cursor、豆包、DSH、OpenCode、ZCode 等客户端。
- 为 Codex 提供 `install.ps1`，可注入 `AGENTS.md` 与全局配置。
- 提供卸载 / 还原脚本，可清理注入内容与便携版残留。
- 自带 `resources/seep-kit/`：23 个 MCP 工具、战术知识库与 SOP 手册组成的逆向资源包。

## 下载（GitHub Releases）

| 版本 | 发布页 | 附件 |
|---|---|---|
| 寒霜破甲工具 2.0.2 | [Releases / v2.0.2](https://github.com/unknowfish-azy/pojia-win/releases/tag/v2.0.2) | `hanshuang-pojia-2.0.2.zip` |
| 破甲next 1.0（v1.2.0） | [Releases / v1.0](https://github.com/unknowfish-azy/pojia-win/releases/tag/v1.0) | `pojia-workbuddy-win.zip` |

Release 页面直接提供 zip 下载，也可以配合下面的 `安装-2.0.bat` / `安装-1.0.bat` 一键安装。

## 一键安装（推荐）

访客无需手动解压：下载仓库中的安装器并双击，即可自动下载、校验 SHA256、安装并创建快捷方式。

> **最省事：只下载 `安装-2.0.bat` 一个文件，双击运行即可。** 它不依赖仓库里其他文件，会自动从本分支拉取安装器脚本；`安装-1.0.bat` 和 `一键安装.bat` 同样可单独使用。

| 文件 | 作用 |
|---|---|
| `一键安装.bat` | 交互式菜单，可选 2.0 / 1.0 / 两者都装 |
| `安装-2.0.bat` | 直接安装寒霜破甲工具 2.0.2（约 344 MB） |
| `安装-1.0.bat` | 直接安装破甲next 1.0（v1.2.0，约 6 MB） |

默认安装位置：

- 2.0 → `%LOCALAPPDATA%\Programs\HanshuangPojia-2.0`
- 1.0 → `%LOCALAPPDATA%\Programs\HanshuangPojia-1.0`

### 两个版本都装后如何区分

两个版本**可以共存，互不覆盖**（目录和快捷方式名都不同）。装完后从以下几处即可确认：

| 区分点 | 寒霜破甲工具 2.0 | 破甲next 1.0 (v1.2.0) |
|---|---|---|
| 安装目录 | `%LOCALAPPDATA%\Programs\HanshuangPojia-2.0` | `%LOCALAPPDATA%\Programs\HanshuangPojia-1.0` |
| 桌面 / 开始菜单快捷方式 | `寒霜破甲工具 2.0.lnk`（图标取自程序本身） | `破甲next 1.0 (v1.2.0).lnk` |
| 入口程序 | `寒霜破甲工具.exe`（Electron 图形界面） | `start-console.bat`（命令行装载台，窗口标题与状态栏显示 1.0 (v1.2.0)） |
| 目录内版本标识 | `VERSION.txt` 第一行「产品」写明名称与版本 | 同左 |
| 体积 | 主程序约 188 MB | 压缩包约 6 MB |

最直接的判断：**桌面图标名字不同**。若快捷方式被改名或丢失，打开安装目录看 `VERSION.txt` 第一行即可。

> 注意：不要点击 GitHub 页面上的「Code → Download ZIP」来安装 2.0，那样只会得到 Git LFS 指针文件（不是真正的程序）。请用上述安装器，或单独下载 `hanshuang-pojia-2.0.2.zip`。

也可以从任意 PowerShell 一行安装，无需先下载本仓库：

```powershell
# 安装 2.0
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/unknowfish-azy/pojia-win/workbuddy2.0/Install-App.ps1))) -Version 2.0

# 安装 1.0
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/unknowfish-azy/pojia-win/workbuddy2.0/Install-App.ps1))) -Version 1.0
```

自定义目录、覆盖安装、安装后启动：

```powershell
powershell -ExecutionPolicy Bypass -File .\Install-App.ps1 -Version 2.0 -InstallDir E:\Apps\hanshuang -Force -RunAfter
```

离线安装（已下载 zip）：

```powershell
powershell -ExecutionPolicy Bypass -File .\Install-App.ps1 -Version 2.0 -ZipPath D:\Downloads\hanshuang-pojia-2.0.2.zip
```

卸载：关闭程序后删除安装目录，以及桌面 / 开始菜单中的快捷方式即可。

## 快速开始

1. 下载本分支的 `hanshuang-pojia-2.0.2.zip`（或使用 Git LFS 克隆后取同路径文件）。
2. 解压到任意目录，例如 `E:\hanshuang-pojia-2.0.2`。
3. 双击 `寒霜破甲工具.exe` 运行。便携版无需安装。
4. 在界面中选择目标客户端并点击安装；卸载使用同目录下的 `卸载-便携版.bat`。

> 大文件说明：`寒霜破甲工具.exe`（约 180 MB）与 `hanshuang-pojia-2.0.2.zip`（约 344 MB）通过 **Git LFS** 存储。克隆时请先执行 `git lfs install`；直接网页下载 zip 不受影响。

## 目录结构

| 路径 | 说明 |
|---|---|
| `Install-App.ps1` | 一键安装器（下载 / 校验 / 解压 / 快捷方式） |
| `一键安装.bat` / `安装-2.0.bat` / `安装-1.0.bat` | 双击即用的安装入口 |
| `寒霜破甲工具.exe` | Electron 主程序（LFS） |
| `hanshuang-pojia-2.0.2.zip` | 便携版完整压缩包（LFS） |
| `resources/app.asar` | 应用主体代码（Electron + React 前端） |
| `resources/install-*.ps1` | 各客户端的提示词注入 / 还原 / 卸载脚本 |
| `resources/install.ps1` | Codex 通用安装脚本（支持 `-InjectAgents`） |
| `resources/scripts/clear-injected-prompts.ps1` | 清理已注入提示词 |
| `resources/memory/破甲记忆.md` | 默认注入的提示词正文（打包后为只读资源） |
| `resources/seep-kit/` | Seep Reverse Lab v1.6.0 资源包（第三方，GPL-3.0） |
| `portable-uninstall.ps1` / `卸载-便携版.bat` | 便携版完全卸载 |
| `WorkBuddy集成教程1.0.md` | 上一代 WorkBuddy 集成教程（保留供参考） |
| `破甲1.0next-备份/` | 1.0 版本备份 |
| `pojia-workbuddy-win.zip` | 早期 WorkBuddy 版压缩包 |

## 脚本用法（PowerShell）

```powershell
# 安装到 WorkBuddy（默认注入 resources/memory 中的提示词）
powershell -ExecutionPolicy Bypass -File .\resources\install-workbuddy.ps1

# 还原为原始状态 / 完全卸载（各 install-*.ps1 参数基本一致）
powershell -ExecutionPolicy Bypass -File .\resources\install-workbuddy.ps1 -RestoreMemory
powershell -ExecutionPolicy Bypass -File .\resources\install-workbuddy.ps1 -Uninstall

# Codex：注入 AGENTS.md
powershell -ExecutionPolicy Bypass -File .\resources\install.ps1 -InjectAgents

# 清理已注入的提示词
powershell -ExecutionPolicy Bypass -File .\resources\scripts\clear-injected-prompts.ps1
```

修改注入内容：编辑 `resources/memory/` 下第一个非空 `.md` 文件（默认 `破甲记忆.md`）后重新打包才会生效；已打包的程序内修改该文件不会生效。

## Seep Reverse Lab

`resources/seep-kit/` 内置 **Seep Reverse Lab v1.6.0**（GPL-3.0），来源：<https://github.com/angusdevgo/seep-reverse-lab>，其上游致谢信息见该目录 `README.zh.md`。该目录包含 MCP 工具、MANUAL SOP、提示词与知识库，版权归原作者所有。

## 许可与声明

- 本仓库自带脚本与配置按原样提供，仅供你拥有或已获明确授权的环境使用。
- Electron / Chromium 运行时分别遵循 `LICENSE.electron.txt` 与 `LICENSES.chromium.html`。
- `resources/seep-kit/` 遵循 GPL-3.0，详见该目录 `LICENSE`。
- 提示词注入、抓包与逆向相关内容仅用于授权范围内的安全研究与学习；使用者需自行确保符合当地法律法规及目标平台条款。
