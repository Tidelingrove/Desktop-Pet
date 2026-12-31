# Desktop Pet · 桌面宠物

<p align="center">
  <img src="docs/hero.png" width="760" alt="Desktop Pet">
</p>

A Windows desktop pet built with WPF and .NET 10. The character stays on top of your desktop, walks around, falls with gravity, can be dragged and docked on either screen edge, and chats with you through the DeepSeek API or a local Ollama model. Chat is organized into multiple conversations; alarms, file shortcuts, website shortcuts and fully editable GIF animations are included.

[English](#english) | [简体中文](#简体中文)

## English

### Features

- **Always-on-top desktop pet** with gravity, random walking, left-button dragging and left/right edge docking.
- **Multiple conversations**: create, switch and delete conversations, with independent context and local history.
- **DeepSeek API or local Ollama** chat, with optional thinking mode and a configurable maximum token count.
- **Interface language**: switch the entire app interface (menus, windows, buttons and messages) between Simplified Chinese and English; applies when you save Settings.
- **Reply language**: independently choose Simplified Chinese or English for the model's reply text; the model receives an explicit instruction to answer in that language.
- **Hidden mood markers**: replies start with a hidden `[mood:name]` marker that selects a mood animation and is removed before display.
- **Alarms**: countdown or time-of-day alarms, with sound, the highest animation priority and manual dismissal.
- **Files and websites**: add shortcuts in Settings, optionally choose a specific program for a file, and open sites in the default browser (with an in-app web viewer fallback).
- **Editable GIF animations**: `idle/` and `moods/` folders are scanned automatically. Mood GIF file names become the moods advertised to the model.
- **Restore defaults**: one button in Settings puts every option back to its default value.

See the full bilingual manual for every menu, setting and troubleshooting step: **[USER_GUIDE.md](USER_GUIDE.md)**.

### Requirements

- Windows 10/11 x64.
- [.NET 10 SDK](https://dotnet.microsoft.com/download) to build, or the .NET 10 Desktop Runtime to run a published build.
- Python 3 for opening files and websites through the helper scripts (`app\Scripts\`).
- Optional: [Ollama](https://ollama.com/) and a model such as `deepseek-r1:7b` for local chat.
- Optional: Pillow and numpy (`pip install pillow numpy`) to regenerate animations and preview images.

### Quick start

**Prebuilt release:** if a release package is available, extract it and run `Start.bat` or `DesktopPet\DesktopPet.exe`.

**From source:**

```powershell
git clone <repository-url>
cd <repository>
build.bat
Start.bat
```

`build.bat` runs `dotnet publish app\DesktopPet.csproj -c Release -o DesktopPet`. `Start.bat` also builds automatically when `DesktopPet\DesktopPet.exe` is missing.

On first launch, right-click the character → **设置** → **AI 模型** to configure either DeepSeek or Ollama. Open **人设与对话** to choose the **界面语言** (interface language) and **模型回复语言** (model reply language) independently; both default to Simplified Chinese, and UI language changes apply when you click Save and close.

### Animations

Everything under `DesktopPet\Animations\` can be edited without touching the code:

```
DesktopPet\Animations\
  still.gif  walk.gif  fall.gif  dragged.gif  docked.gif
  typing.gif  thinking.gif  reply.gif  alarm.gif
  idle\     # any number of idle GIFs, automatic discovery
  moods\    # mood GIFs; file name (without .gif) = mood name
  manifest.json
  README.md
```

Mood file names may contain English letters only (`angry.gif`, `happy.gif`, `sad.gif`, ...). On every chat request, the supported mood list in the system prompt is built from the files actually present in `moods\`. Click **重新加载动画** in Settings after changing files. Details: **[DesktopPet/Animations/README.md](DesktopPet/Animations/README.md)**.

### Data and privacy

- Settings, chat history, logs and browser fallback profiles live in `DesktopPet\Data\` and are created locally.
- The API key is stored in plain text in `DesktopPet\Data\settings.json`. Never share this file or commit it.
- Delete `Data\` to reset conversations and settings to a clean state.
- Alarms live in memory only and are cleared when the app exits.
- `.gitignore` excludes `Data/`, build output and temporary folders. The animations in `DesktopPet\Animations\` are tracked on purpose.

### Project layout

```
app\                     WPF (.NET 10) source code and helper Scripts
DesktopPet\              Published app folder (only Animations\ is tracked)
  Animations\            GIF animations, manifest.json, README.md
tools\                   Python tools for generating animations and assets
docs\                    Preview images used by the documentation
Character.png            Reference character image used by the tools
Start.bat / build.bat    Run / build the app
USER_GUIDE.md            Complete Chinese + English user manual
LICENSE                  MIT + No Claude License (MITNC-1.0)
```

### Development and tests

```powershell
# Build
dotnet build app\DesktopPet.csproj -c Release

# Logical self-test (mood parsing, API request shapes, settings, GIF timing, animation folders, ...)
DesktopPet\DesktopPet.exe --selftest

# UI smoke test (menus, settings pages, docking, gravity, chat flow, alarms, ...)
DesktopPet\DesktopPet.exe --uitest

# Regenerate all animations and previews
python tools\generate_animations.py --out DesktopPet\Animations
python tools\make_preview.py
```

`--selftest` and `--uitest` write results under `DesktopPet\Data\`. Run them on a copy if you want to keep existing chats and settings.

### License and assets

Source code is released under the **MIT + No Claude License (MITNC-1.0)** — an MIT-style license with a "No Claude" addendum that excludes Anthropic, PBC, its affiliates, agents and Claude models/crawlers from all rights (see [LICENSE](LICENSE)). The license text follows the [canonical MITNC-1.0 template](https://github.com/akatie/mitnc) with the copyright holder changed. This is a source-available license, not an OSI-approved open-source license, and it is not legal advice. `Character.png` and the derived animation GIFs are project assets; before redistributing or publishing the repository, make sure you have the right to use and redistribute the character artwork. Replace `Character.png` and regenerate the animations if needed.

---

## 简体中文

一个使用 WPF 和 .NET 10 开发的 Windows 桌面宠物。角色始终显示在桌面上，会自由走动、受重力下落，可以左键拖拽并挂靠到屏幕左/右侧栏；可以通过 DeepSeek API 或本地 Ollama 模型聊天。支持多对话、闹钟、预设文件和网站，以及完全可编辑的 GIF 动画。

### 功能

- **始终置顶的桌面宠物**：重力、随机走动、左键拖动、左右靠边吸附挂靠。
- **多对话**：新建、切换、删除对话，每个对话有独立上下文和本地历史。
- **DeepSeek API / 本地 Ollama**，可选开启思考、设置最大 Token 数。
- **界面语言**：整个界面（菜单、窗口、按钮和提示）可在 **简体中文** 与 **English** 之间切换，保存设置后立即生效。
- **模型回复语言**：独立选择模型回复正文使用的语言（**简体中文** 或 **English**），系统提示词会明确要求模型使用所选语言回复。
- **隐藏心情标记**：模型回复的第一行输出 `[mood:name]`，程序据此播放心情动画并在显示前隐藏该标记。
- **闹钟**：倒计时或指定时刻，支持铃声、最高动画优先级和手动关闭。
- **文件和网站**：在设置里添加；可为单个文件指定打开程序；网站用默认浏览器打开（失败时应用内网页兜底）。
- **可编辑 GIF 动画**：程序自动扫描 `idle\` 和 `moods\` 文件夹；心情 GIF 的文件名就是模型可用的心情列表。
- **恢复默认设置**：设置窗口里一键把所有选项填回默认值。

完整的菜单、设置与排障说明见中英双语手册：**[USER_GUIDE.md](USER_GUIDE.md)**。

### 运行环境

- Windows 10/11 x64。
- 从源码构建需要 [.NET 10 SDK](https://dotnet.microsoft.com/download)；运行已发布的版本需要 .NET 10 Desktop Runtime。
- 打开文件和网站需要 Python 3（`app\Scripts\` 里的辅助脚本）。
- 可选：[Ollama](https://ollama.com/) 以及 `deepseek-r1:7b` 等本地模型。
- 可选：重新生成动画需要 Pillow 和 numpy（`pip install pillow numpy`）。

### 快速开始

**使用发布包：** 如果已有 Release 包，解压后运行 `Start.bat` 或 `DesktopPet\DesktopPet.exe`。

**从源码构建：**

```powershell
git clone <repository-url>
cd <repository>
build.bat
Start.bat
```

`build.bat` 会执行 `dotnet publish app\DesktopPet.csproj -c Release -o DesktopPet`；如果 `DesktopPet\DesktopPet.exe` 不存在，`Start.bat` 也会自动构建。

首次启动后，右键角色 → **设置** → **AI 模型**，填写 DeepSeek 或 Ollama 配置。打开 **人设与对话**，可以分别选择 **界面语言**（应用界面语言）和 **模型回复语言**；两项默认都是 **简体中文**，界面语言在点击“保存并关闭”后立即生效。

### 动画

`DesktopPet\Animations\` 下的资源都可以直接编辑，无需改代码：

```
DesktopPet\Animations\
  still.gif  walk.gif  fall.gif  dragged.gif  docked.gif
  typing.gif  thinking.gif  reply.gif  alarm.gif
  idle\     # 任意数量的闲置 GIF，自动发现
  moods\    # 心情 GIF；去掉 .gif 的文件名就是心情名
  manifest.json
  README.md
```

心情动画文件名只能使用英文字母（`angry.gif`、`happy.gif`、`sad.gif` 等）。每次聊天请求前，系统提示词里的“支持的心情”列表都会根据 `moods\` 中实际存在的文件重新生成。修改文件后，在设置里点 **重新加载动画**。详见 **[DesktopPet/Animations/README.md](DesktopPet/Animations/README.md)**。

### 数据与隐私

- 设置、对话记录、日志和浏览器兜底配置位于 `DesktopPet\Data\`，由本机自动生成。
- API 密钥以明文保存在 `DesktopPet\Data\settings.json`；不要分享或提交这个文件。
- 删除 `Data\` 即可清空对话与设置。
- 闹钟只存在内存中，退出应用后清除。
- `.gitignore` 已排除 `Data/`、构建输出和临时目录；`DesktopPet\Animations\` 里的动画资源是特意保留并跟踪的。

### 项目结构

```
app\                     WPF（.NET 10）源码和辅助 Python 脚本
DesktopPet\              发布后的应用目录（Git 仅跟踪 Animations\）
  Animations\            GIF 动画、manifest.json、README.md
tools\                   生成动画和资源的 Python 脚本
docs\                    文档使用的预览图
Character.png            生成动画使用的参考角色图
Start.bat / build.bat    启动 / 构建
USER_GUIDE.md            完整中英双语使用说明
LICENSE                  MIT + No Claude License (MITNC-1.0)
```

### 开发与测试

```powershell
# 构建
dotnet build app\DesktopPet.csproj -c Release

# 逻辑自测（心情解析、API 请求格式、设置、GIF 时序、动画文件夹等）
DesktopPet\DesktopPet.exe --selftest

# 界面冒烟测试（菜单、设置页面、吸附、重力、聊天流程、闹钟等）
DesktopPet\DesktopPet.exe --uitest

# 重新生成全部动画和预览图
python tools\generate_animations.py --out DesktopPet\Animations
python tools\make_preview.py
```

`--selftest` 和 `--uitest` 会在 `DesktopPet\Data\` 下写入结果；如需保留现有对话和设置，请在副本上运行。

### 许可证与素材

源代码采用 **MIT + No Claude License（MITNC-1.0）**：即在 MIT 风格许可的基础上附加 “No Claude” 条款，排除 Anthropic, PBC 及其关联方、代理以及 Claude 模型/爬虫等使用权利（见 [LICENSE](LICENSE)）。许可文本遵循 [MITNC-1.0 标准模板](https://github.com/akatie/mitnc)，仅替换了版权人。该许可证属于源码可得的自定义许可证，不是 OSI 认证的开源许可证，也不构成法律意见。`Character.png` 和生成的动画 GIF 属于项目素材；发布仓库或重新分发前，请确认你有权使用和分发该角色图片；如不需要，可替换 `Character.png` 并重新生成动画。
