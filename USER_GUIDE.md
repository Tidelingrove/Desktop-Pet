# 桌面宠物使用说明 / Desktop Pet User Guide

> 本文件是一份独立的使用说明，包含完整的中文版和 English version。  
> This is a standalone user guide containing both a complete Chinese version and an English version.
>
> - 中文版：[中文使用说明](#中文使用说明)
> - English version：[English User Guide](#english-user-guide)
>
> 应用界面和模型回复正文都可以独立切换为 **简体中文** 或 **English**：在设置 → 人设与对话里分别选择“界面语言”和“模型回复语言”，界面语言在“保存并关闭”后立即生效。英文部分会同时标注界面按钮/菜单的英文原文，方便对照操作。  
> Both the **app interface** and the **model's reply text** can be switched independently between **Simplified Chinese** and **English** under Settings → Persona & Chat (“界面语言” and “模型回复语言”). Interface language changes apply immediately after “保存并关闭”. The English section quotes the English UI labels so you can match them on screen.

---

# 中文使用说明

## 一、快速开始

1. 双击 `DesktopPet\DesktopPet.exe`，或双击工作目录下的 `Start.bat`。
2. 角色会从桌面上方出现，落到屏幕底部，并始终显示在所有窗口的最前面。
3. 右键点击角色可以打开主菜单；系统托盘（右下角）会出现一个宠物图标。

运行环境：

- Windows 10/11 x64；
- .NET 10 Desktop Runtime（当前发布为框架依赖版本）；
- 打开文件和网站需要 Python 3（`DesktopPet\Scripts\` 目录中的启动脚本会使用它）；
- 使用本地模型需要先安装并运行 Ollama；使用 DeepSeek 则需要 API 密钥和网络。

请不要把 `DesktopPet` 目录里的文件单独拷走。`DesktopPet.exe`、`DesktopPet.dll`、`Assets\`、`Animations\`、`Scripts\`、`Data\` 需要放在同一个目录结构中；移动应用时请整体复制这个文件夹。

### 基本操作

| 操作 | 效果 |
|---|---|
| 按住角色左键拖动 | 角色跟随鼠标；松手后按位置决定挂靠或下落 |
| 拖到屏幕左/右边缘附近松手 | 挂到桌面侧栏，不受重力也不会自己走动 |
| 挂靠时拖离边缘 | 自动解除挂靠 |
| 右键角色 → 取消挂靠 | 解除挂靠，角色掉回桌面底部 |
| 右键角色 | 对话 / 闹钟 / 禁止角色自己移动 / 打开文件 / 打开网站 / 取消挂靠（仅挂靠时）/ 设置 / 退出 |
| 托盘图标 | 双击打开对话；右键可打开设置、闹钟、把宠物叫回最前面或退出 |

- 角色始终置顶；如果它暂时被其他窗口盖住，右键托盘图标选择“把宠物叫到最前面”。
- 透明区域不会挡住鼠标，只有角色本体可以点击。
- 连续 25 秒没有交互时，角色会随机播放 `Animations\idle\` 中的闲置动画，然后回到静止。

## 二、右键菜单与系统托盘

右键菜单包含：

- **对话**：打开聊天窗口。
- **闹钟**：打开闹钟窗口。
- **禁止角色自己移动**：勾选后不再随机左右走动；重力、拖拽、挂靠和闲置动画仍然有效。
- **打开文件**：列出设置里添加的文件。
- **打开网站**：列出设置里添加的网站。
- **取消挂靠**：只在角色挂靠时出现。
- **设置**：打开设置窗口。
- **退出**：关闭应用。闹钟不会保留。

系统托盘的右键菜单包含：对话、设置、闹钟、把宠物叫到最前面、退出。

## 三、对话

### 对话窗口

通过右键菜单 **对话** 或双击托盘图标打开。

- 左侧是对话列表，右侧是当前对话。
- **＋ 新对话**：新建空白对话并切换过去。
- 点击左侧任意对话即可切换；每条对话有独立的上下文、历史记录和标题（标题取第一条用户消息）。
- 每条对话右侧有 **删除**。第一次点击会变成“删除这个对话？[删除] [取消]”，再点“删除”才会移除整条对话（全部消息、标题和本地历史）。删除当前对话后自动切到最近更新的剩余对话；删除最后一条会自动新建一个空白对话。
- 左侧底部的 **设置** 可以直接打开设置窗口。
- 右上角的 **清空对话** 只清空当前对话的消息，保留这个对话本身。  
  **删除** 是移除整条对话，**清空对话** 是只清除当前对话里的消息，两者不同。
- 所有对话保存在 `Data\conversations.json`，重启后会恢复。

### 消息与输入

- 用户消息显示在右侧深色气泡，模型回复显示在左侧浅灰气泡。
- 每条消息下面有 **删除**，可单独移除这条消息。
- 未选择模型时发送的消息会标记为“仅自己可见 · 未发送给模型”，并且永远不会进入模型上下文。
- 输入框：`Enter` 发送，`Shift+Enter` 换行，`Esc` 关闭窗口。
- 等待模型回复时“发送”按钮禁用；可以切换到其他对话查看，回复到达后再切回来。
- 模型回复会先显示在角色头顶的气泡里；设置里的“回复气泡显示时间”只隐藏这个气泡文本，对话历史和模型上下文都会保留。

### 未配置模型 / 请求失败

- 如果当前选择 DeepSeek API 但 API 密钥或模型名称为空，或选择本地 Ollama 但模型名称为空，发送消息后不会调用模型：
  - 这条消息保留在对话里并标记为“仅自己可见 · 未发送给模型”；
  - 对话里会出现提示 **“您还没有选择回复模型”**；
  - 即使之后再配置好模型，这条消息也不会发给模型。
- 请求失败（网络错误、密钥无效、模型报错、Ollama 没有运行等）时，对话里会出现“请求失败：原因”的提示；该提示不会进入模型上下文。

## 四、设置

设置窗口分为左侧五个分类，底部固定有 **重新加载动画 / 恢复默认设置 / 取消 / 保存并关闭**。修改后点击“保存并关闭”生效；“取消”会放弃未保存的修改。**恢复默认设置** 会把窗口里的所有选项填回默认值（清空 API 密钥、文件列表和网站列表，并把界面语言与模型回复语言恢复为简体中文等），仍需点击“保存并关闭”才会真正保存到 `Data\settings.json`。

### 1. AI 模型

- **DeepSeek API**：填写 API 密钥、模型名称（默认 `deepseek-chat`，也可填写账号可用的 `deepseek-reasoner`、`deepseek-flash` 等）和接口地址（默认 `https://api.deepseek.com`）。
- **本地 Ollama**：服务地址默认 `http://127.0.0.1:11434`，模型名默认 `deepseek-r1:7b`。先在本机运行 `ollama serve` 并拉取对应模型。
- **生成参数**：
  - **开启思考**：DeepSeek 发送 `thinking.type`，Ollama 发送 `think`。关闭后回复通常更快、更省 Token；模型不支持思考时请关闭。
  - **最大 Token 数**：`0` 表示不限制（使用模型默认值），范围 `0~131072`。开启思考时思考过程也占用额度，太小可能导致没有正文。
- API 密钥以明文保存在 `Data\settings.json`，不要把这个文件发给别人。

### 2. 人设与对话

- **界面语言**：选择 **简体中文** 或 **English**。会切换整个应用界面（菜单、窗口、按钮、提示以及打开文件/网站时的消息）的语言；点击“保存并关闭”后立即生效，无需重启。菜单和托盘会在应用设置时同步更新。
- **模型回复语言**：选择 **简体中文** 或 **English**。系统提示词末尾会自动附加“回复正文必须使用该语言”的明确要求，无论用户消息或人设使用什么语言，模型回复的正文都会使用所选语言（心情标记文件名仍为英文）。如果没有改过 System Prompt，内置默认人设也会在中文版和英文版之间自动切换；自定义人设保持不变。它与“界面语言”互相独立。
- **System Prompt（人设）**：自定义角色性格和说话方式。发送请求时程序会自动追加隐藏的“心情标记”格式要求；支持哪些心情由 `Animations\moods\` 文件夹里的 GIF 文件名决定。
- **回复气泡显示时间**：`1~600` 秒，默认 `12`。只影响角色头顶气泡的显示时长，不影响对话记录和上下文。

### 3. 角色

- **角色大小**：`140~760` 逻辑像素，拖动滑块实时预览。
- **禁止角色自己移动**：与右键菜单里的同名勾选项一致；仍然受重力、可拖动，挂靠时不下落。
- **重力加速度**：`0~50000` 逻辑像素/秒²，默认 `4000`；`0` 表示无重力（角色可悬停在空中）。只对未挂靠的角色生效。
- **靠边吸附距离**：`0~500` 逻辑像素，默认 `32`。拖拽松手时，角色可见边缘离屏幕左/右边缘在这个距离内会吸附挂靠；`0` 表示关闭自动吸附。

### 4. 打开文件

- 点击“＋ 添加文件…”添加任意数量的文件（图片、视频、文档、程序等），支持多选。
- 每个文件下方有 **指定程序…**，可以选择任意 `.exe` 来打开这个文件；选择后也会显示“恢复自动”按钮。
- 不指定时，会自动优先使用 Windows 默认程序；如果默认程序无法启动或环境受限，会尝试合适的桌面程序（视频/音频优先 VLC、图片/文本/PDF 用 Edge/Chrome、Office 文档用对应 Office 程序等）。
- 每个文件可以点“移除”删除。

### 5. 打开网站

- 左侧 **网站名称** 填显示在右键菜单里的名字，右侧 **网址 URL** 填完整网址（例如 `https://www.baidu.com`，没写 `https://` 会自动补上）。
- 填好后点“添加”，或者直接点“保存并关闭”也会自动加入。
- 右键 → 打开网站 时优先用默认浏览器打开；如果所有浏览器都无法启动，会自动弹出应用内网页窗口。

### 设置校验与错误提示

- 输入不合法（例如大于范围的数字、格式错误的网址）时，窗口底部会用红字提示，不会保存。
- 修改动画 GIF 后点击底部左侧的“重新加载动画”，无需重启。

## 五、闹钟

- 右键菜单 **闹钟** 打开闹钟窗口。
- 支持两种方式：
  - **倒计时**：如 `30s`、`5m`、`1h30m`、`90`（纯数字按秒）、`1.5m`、`1小时`；也有 1/5/10 分钟快捷按钮；
  - **到点提醒**：24 小时制 `HH:mm`；如果今天的这个时间已经过去，会自动安排到明天。
- 可以填写标签；不填时显示“闹钟”。
- 等待中的闹钟在列表中显示标签、剩余时间和响铃时刻，每个都有 **取消** 按钮；等待期间不影响其他功能。
- 闹铃响起时：
  1. 从待触发列表中移除（即“响起后自动删除该闹铃”）；
  2. 播放闹铃音效（`Assets\alarm.wav`，缺失时使用系统提示音）；
  3. 弹出必须手动关闭的 **关闭闹铃** 窗口（关闭窗口或 Alt+F4 也算手动关闭）；
  4. 角色强制播放 `alarm.gif`，优先级高于拖拽、下落、思考、回复和心情动画；
  5. 多个闹钟同时到点时会排队，逐个响铃，直到全部关闭。
- 闹钟只保存在内存中；**关闭应用或关机后所有闹钟都会被清除**，取消的闹钟不会响。

## 六、打开文件与打开网站

### 打开文件

- 右键 → 打开文件 → 选择设置里添加的文件。
- 若给该文件指定了“指定程序…”，直接用这个程序打开（文件路径作为参数传入）。
- 否则程序会尝试：
  1. 如果 Windows 默认程序是 UWP 应用（例如“照片”“记事本”），先尝试通过系统应用接口启动它；
  2. 否则使用 `/Scripts/open_file.py`：视频/音频优先 VLC、图片/文本/PDF 用 Edge/Chrome、Office 文档用 Excel/Word 等，最后才尝试系统关联；
  3. 失败时角色气泡会显示原因。
- 打开文件和网站依赖 Python 3；找不到 Python 时，文件会最后尝试一次系统 ShellExecute。
- 每次尝试的程序和结果会写入 `Data\open.log`，失败时还会写入 `Data\app.log`。

### 打开网站

- 右键 → 打开网站 → 选择添加的网站。
- 程序会直接启动默认浏览器并传入网址；如果默认浏览器启动失败，会依次尝试其他已安装浏览器（包括 `--no-sandbox` 和临时配置目录等兼容方式）。
- 如果所有浏览器都无法启动，应用会自动打开 **应用内网页窗口**：顶部显示网址，有“刷新”按钮，可关闭；现代网页在内置窗口里可能显示不完整。
- 网址必须拼写正确并且真实可访问；例如协议、域名中任何字母写错，浏览器或应用内窗口仍会打开但页面无法访问。
- 浏览器尝试记录在 `Data\open.log`，浏览器 stderr 在 `Data\browser-launch.stderr`。

## 七、角色动画（GIF）与自定义

全部动画在 `DesktopPet\Animations\` 下，每个动画都是一个 GIF：

```
Animations\
  manifest.json
  still.gif  walk.gif  fall.gif  dragged.gif  docked.gif
  typing.gif  thinking.gif  reply.gif  alarm.gif
  idle\
    idle_look.gif  idle_stretch.gif  idle_hum.gif  idle_wave.gif
  moods\
    angry.gif  calm.gif  confused.gif  excited.gif  happy.gif
    proud.gif  sad.gif  scared.gif  shy.gif  sleepy.gif
```

### 动画规则

- 建议 GIF 尺寸 `512 × 768`，透明背景；角色脚底基准大概在 `y=664`。替换 GIF 时保持尺寸和脚底位置，避免位置漂移。
- **播放速度**由 GIF 每帧延迟（delay）决定；**是否循环**由 GIF 是否带循环扩展（Netscape loop）决定。`reply.gif` 和 `idle\idle_*.gif` 不带循环扩展，只播放一次。
- GIF 只支持 1-bit 透明；生成脚本使用统一调色板并按 alpha 阈值裁边，因此边缘会比原 PNG 帧略硬，这是 GIF 格式的限制。
- `manifest.json` 负责：
  - 基础状态映射：`still`（静止）、`walk`（走动）、`fall`（下落）、`dragged`（拖拽）、`docked`（挂靠）、`typing`（输入中）、`thinking`（思考中）、`reply`（回复过渡）、`alarm`（闹铃）；
  - `character`（角色基准尺寸和脚底位置）；
  - `anchors.dock`（挂靠 GIF 中手抓握点的坐标）。

### 闲置动画（`idle\`）

- 放进 `idle\` 的任意数量 `.gif` 都会被自动发现，文件名任意即可。
- 当前有 4 个：`idle_look.gif`、`idle_stretch.gif`、`idle_hum.gif`、`idle_wave.gif`。
- 长期闲置后，程序会从这些文件里随机挑选一个播放（尽量不连续重复）。
- 增删文件后点设置底部的“重新加载动画”即可。`idle\` 为空时回退到静止。

### 心情动画（`moods\`）

- **GIF 文件名（去掉 `.gif`）就是模型必须输出的心情名**：`angry.gif` 对应 `[mood:angry]`，`happy.gif` 对应 `[mood:happy]`。
- 文件名**只能使用英文字母**，例如 `angry`、`happy`、`sad`。含数字、空格、下划线或中文的文件会被忽略，并在 `Data\app.log` 里记录提示。
- 每次发送聊天请求前，“支持的心情”提示词会根据 `moods\` 里**实际存在的 GIF 文件名**动态生成；添加 `love.gif` 后，提示词里会出现 `love`，模型输出 `[mood:love]` 即可播放它；删除某个 GIF 后，该名字不再出现在提示词中，解析器也不接受它。
- 解析器还支持中文/英文同义词（例如“开心”→happy、“生气”→angry、“害怕”→scared 等），但对应的心情 GIF 必须存在。
- 回复没有心情标记或无法识别时：使用 `calm.gif`（没有的话用 `moods\` 里按文件名排序的第一张；文件夹为空则回退到 `still.gif`）。
- 增删心情 GIF 后点“重新加载动画”，下一轮对话就会使用新列表。

### 手动修改

1. 用 GIF 编辑器（ScreenToGif、GIMP、Photoshop、ezgif 等）打开对应 `.gif`；
2. 修改帧内容、帧延迟或是否循环，保持文件名（心情文件只使用英文字母）；
3. 保存后右键宠物 → 设置 → 底部左侧 **重新加载动画**。

### 重新生成（可选，需要 Python 3 + Pillow + numpy）

在项目根目录下运行：

```powershell
python tools\generate_animations.py --out DesktopPet\Animations
# 只重新生成某一个（例如 reply 或某个心情名）
python tools\generate_animations.py --out DesktopPet\Animations --only reply
python tools\generate_animations.py --out DesktopPet\Animations --only angry
python tools\make_preview.py
```

生成器会写出根目录 GIF、`idle\` 闲置 GIF 和 `moods\` 心情 GIF，并根据磁盘上的 GIF 重建 `manifest.json`。重新生成前建议先备份 `Animations` 文件夹。

## 八、数据、隐私与重置

- 所有本机数据位于 `DesktopPet\Data\`：
  - `settings.json`：设置和 API 密钥（**明文保存**，不要分享给其他人）；
  - `conversations.json`：全部对话记录；
  - `app.log`、`open.log`、`browser-launch.stderr`：诊断日志；
  - `browser-profiles\`：浏览器兜底启动时生成的临时配置目录（可能占用一些空间）。
- 删除 `Data\` 文件夹后重新启动，可恢复初始状态（对话、设置和日志都会清空）。
- 删除对话是永久性的；删除后无法在应用内恢复，除非你之前备份了 `conversations.json`。
- 关闭应用或关机后闹钟全部清除；对话和设置会保留。
- 想彻底卸载：关闭应用，删除整个 `DesktopPet` 文件夹即可。

## 九、常见问题

**提示“您还没有选择回复模型”？**  
在 设置 → AI 模型 里填写完整的 API 密钥和模型名称（DeepSeek），或填写本地 Ollama 的模型名称并确认服务正在运行，然后点“保存并关闭”。之前标记为“仅自己可见”的消息不会发给模型。

**Ollama 请求失败 / 连接被拒绝？**  
确认本机已运行 `ollama serve`，服务地址（默认 `http://127.0.0.1:11434`）正确，并且模型已通过 `ollama pull 模型名` 下载。可以在命令行运行 `ollama list` 查看可用模型。

**回复很慢、很长，或者没有正文？**  
在设置里降低“最大 Token 数”设置的限制（或关闭“开启思考”）。如果最大 Token 数太小，思考过程可能占满额度导致没有正文，程序会提示调大数值或关闭思考。

**打开网站时出现应用内网页窗口而不是默认浏览器？**  
说明程序尝试的所有外部浏览器启动方式都失败了（可能因为运行环境限制、浏览器配置目录无权限等）。应用内窗口会正常显示网址，可以先使用；也可以查看 `Data\open.log` 排查。网址本身请确认没有拼写错误。

**打开文件时使用了不想用的程序？**  
到 设置 → 打开文件，点对应文件下面的 **指定程序…** 选择你想要的 `.exe`；或者“恢复自动”。视频在没有指定程序时通常会优先用 VLC，因为部分环境里 Windows 默认的 UWP 应用无法直接启动。

**改了 GIF 但动画没有变化？**  
确认改的是 `DesktopPet\Animations\` 下的文件，文件名没有变化；然后把 设置 → **重新加载动画** 点一下。心情 GIF 必须放在 `moods\` 且文件名只用英文字母；闲置 GIF 放在 `idle\`。

**角色看起来太宽或太窄？**  
请确认使用的是最新版本（新版会按 GIF 的帧偏移重新合成完整画布）。自己制作 GIF 时建议保持 `512×768` 画布和原有脚底位置。

**找不到 Python？**  
打开文件和网站需要 Python 3。安装 Python 并把 `python.exe` 所在目录加入 PATH，或设置环境变量 `DESKTOP_PET_PYTHON` 指向 `python.exe`。找不到 Python 时，网站会改用应用内网页窗口，文件会最后尝试一次系统关联。

**问题排查需要哪些文件？**  
优先查看 `DesktopPet\Data\app.log`；打开文件/网站相关问题再看 `Data\open.log` 和 `Data\browser-launch.stderr`。

## 十、已知限制

- 角色动画由正面参考图生成，四肢是整段旋转，没有独立肘/膝关节，也没有背面动作。
- GIF 只有 1-bit 透明，边缘无法做到 PNG 那样的半透明抗锯齿。
- 应用内网页窗口使用系统自带的 IE/WebBrowser 控件，部分现代网站可能显示不完整；它只在外部浏览器无法启动时作为兜底。
- 闹钟只存在内存中，关闭应用或关机后不会保留。
- 多显示器和混合 DPI 环境下的挂靠、落点判定为尽力支持。

---

# English User Guide

## 1. Quick Start

1. Double-click `DesktopPet\DesktopPet.exe`, or double-click `Start.bat` in the workspace root.
2. The character appears near the top of the desktop, falls to the bottom, and stays above all other windows.
3. Right-click the character to open the main menu. A pet icon appears in the system tray (bottom-right corner).

Requirements:

- Windows 10/11 x64;
- .NET 10 Desktop Runtime (the current release is framework-dependent);
- Python 3 for opening files and websites (used by the scripts in `DesktopPet\Scripts\`);
- Local Ollama is optional and only needed for local models; DeepSeek requires an API key and network access.

Do not move individual files out of the `DesktopPet` folder. `DesktopPet.exe`, `DesktopPet.dll`, `Assets\`, `Animations\`, `Scripts\` and `Data\` belong together; move or back up the whole folder.

### Basic controls

| Action | Result |
|---|---|
| Hold left mouse button and drag the character | Follows the mouse; on release it docks or falls depending on the position |
| Release near the left/right screen edge | Docks on the desktop side; no gravity and no self-walking while docked |
| Drag away from the edge while docked | Undocks automatically |
| Right-click → 取消挂靠 | Undocks; the character falls back to the bottom |
| Right-click the character | 对话 / 闹钟 / 禁止角色自己移动 / 打开文件 / 打开网站 / 取消挂靠 (when docked) / 设置 / 退出 |
| Tray icon | Double-click opens chat; right-click opens settings, alarms, "bring pet to front" or exits |

- The character is topmost. If it is covered by another window, right-click the tray icon and choose “把宠物叫到最前面”.
- Transparent pixels do not block clicks; only the character itself is clickable.
- After 25 seconds without interaction, the character plays a random idle animation from `Animations\idle\`, then returns to standing still.

## 2. Right-click Menu and Tray

The right-click menu contains:

- **对话** — open the chat window.
- **闹钟** — open the alarm window.
- **禁止角色自己移动** — checkable. When checked, the character no longer walks on its own; gravity, dragging, docking and idle animations still work.
- **打开文件** — files added in Settings.
- **打开网站** — websites added in Settings.
- **取消挂靠** — appears only while the character is docked.
- **设置** — open Settings.
- **退出** — exit the app. Alarms are not kept.

The tray menu contains: 对话, 设置, 闹钟, 把宠物叫到最前面, 退出.

## 3. Chat

### Chat window

Open it with right-click → **对话**, or double-click the tray icon.

- The left side lists conversations; the right side shows the current one.
- **＋ 新对话** creates and switches to a blank conversation.
- Click any conversation to switch. Each conversation has its own context, history and title (the title is taken from the first user message).
- Each conversation row has **删除** on its right. The first click turns the row into “删除这个对话？[删除] [取消]”; click **删除** again to permanently remove the whole conversation (all messages, title and local history). After deleting the active conversation, the most recently updated remaining conversation becomes active. Deleting the last conversation creates a fresh empty one.
- The **设置** link at the bottom-left opens Settings without closing the chat.
- **清空对话** in the top-right clears only the messages of the current conversation and keeps the conversation itself.  
  **删除** removes the whole conversation; **清空对话** only clears its messages.
- Conversations are stored in `Data\conversations.json` and restored after restart.

### Messages and input

- Your messages appear in dark bubbles on the right; replies appear in light bubbles on the left.
- Each message has **删除** underneath, which removes that single message.
- If no model is configured, sent messages are marked “仅自己可见 · 未发送给模型” (visible only to you, never sent) and never enter model context.
- Input: `Enter` sends, `Shift+Enter` inserts a new line, `Esc` closes the window.
- While waiting for a reply, the send button is disabled. You can switch to other conversations and come back when the reply arrives.
- A reply is shown in a speech bubble above the character. The “回复气泡显示时间” setting only hides this bubble text; chat history and model context are kept.

### No model configured / request failures

- If DeepSeek is selected but the API key or model name is empty, or Ollama is selected but the model name is empty, sending a message does not call a model:
  - the message stays in the conversation and is marked “仅自己可见 · 未发送给模型”;
  - the notice **“您还没有选择回复模型”** appears in the conversation;
  - this message will never be sent to the model even after you configure one later.
- If a request fails (network error, invalid key, model error, Ollama not running, etc.), a “请求失败：原因” notice is added to the conversation. Notices are not included in model context.

## 4. Settings

The Settings window has five categories on the left and fixed **重新加载动画 / 恢复默认设置 / 取消 / 保存并关闭** buttons at the bottom. Click “保存并关闭” to apply changes; “取消” discards unsaved changes. **恢复默认设置** fills the form with all default values (clearing the API key, file list and website list, and restoring both languages to Simplified Chinese, etc.); you still need to click “保存并关闭” to persist them to `Data\settings.json`.

### 1. AI 模型

- **DeepSeek API**: API key, model name (default `deepseek-chat`; you can also use `deepseek-reasoner`, `deepseek-flash`, etc. if available to your account) and base URL (default `https://api.deepseek.com`).
- **本地 Ollama**: service address (default `http://127.0.0.1:11434`) and model name (default `deepseek-r1:7b`). Run `ollama serve` and pull the model first.
- **生成参数**:
  - **开启思考**: DeepSeek sends `thinking.type`; Ollama sends `think`. Turning it off is usually faster and uses fewer tokens. Turn it off if your model does not support thinking.
  - **最大 Token 数**: `0` means no explicit limit (provider default); range `0~131072`. Thinking tokens also count toward this limit, so a very small value may leave no final answer.
- The API key is stored in plain text in `Data\settings.json`; do not share this file.

### 2. 人设与对话

- **界面语言 (Interface language)**: choose **简体中文 (Simplified Chinese)** or **English**. Switches the entire app interface (menus, windows, buttons, messages, and messages shown when opening files/websites). It applies immediately after clicking “保存并关闭” (Save and close); no restart is needed. Menus and the tray icon menu update when the setting is applied.
- **模型回复语言 (Model reply language)**: choose **简体中文 (Simplified Chinese)** or **English**. The app appends an explicit requirement at the end of the system prompt, so the reply text always uses the selected language regardless of the user's message language or the persona's language (mood marker file names remain English). If you have not customized the System Prompt, the built-in default persona switches between its Chinese and English versions automatically; custom personas are left unchanged. This setting is independent of the interface language.
- **System Prompt**: custom personality and speaking style. The app automatically appends a hidden mood-marker instruction; which moods are supported is determined by the GIF file names in `Animations\moods\`.
- **回复气泡显示时间**: 1–600 seconds, default 12. It only controls how long the bubble above the character stays visible; chat history and context are not affected.

### 3. 角色

- **角色大小**: 140–760 logical pixels; drag the slider for a live preview.
- **禁止角色自己移动**: same switch as the right-click menu item. Gravity, dragging and docking still work.
- **重力加速度**: 0–50000 logical pixels/s², default 4000; `0` disables gravity (the character floats). Applies only to a non-docked character.
- **靠边吸附距离**: 0–500 logical pixels, default 32. When you release a drag, the character docks if its visible left/right edge is within this distance of the screen's left/right edge. `0` disables automatic docking.

### 4. 打开文件

- Click “＋ 添加文件…” to add any number of files (images, videos, documents, programs, etc.); multi-select is supported.
- Each file row has **指定程序…** where you can pick any `.exe` to open that file. Once chosen, **恢复自动** appears to reset it.
- In automatic mode the app first tries the Windows default program; if that cannot start (for example on restricted environments), it tries suitable desktop programs (VLC for video/audio, Edge/Chrome for images/text/PDF, Office for Office documents, etc.).
- Each file can be removed with 移除.

### 5. 打开网站

- The left box (**网站名称**) is the name shown in the right-click menu; the right box (**网址 URL**) is the full URL (e.g. `https://www.baidu.com`). `https://` is added automatically if omitted.
- Click **添加**, or simply click “保存并关闭” while the boxes are filled — the site is added automatically.
- Opening a website uses the default browser. If no external browser can be started, an in-app web window opens automatically.

### Validation

- Invalid input (out-of-range numbers, malformed URLs) shows a red message at the bottom of the Settings window and is not saved.
- After changing animation GIFs, click **重新加载动画** at the bottom-left; no restart is needed.

## 5. Alarms

- Open with right-click → **闹钟**.
- Two modes:
  - **倒计时 (countdown)**: `30s`, `5m`, `1h30m`, `90` (plain number = seconds), `1.5m`, `1小时`, etc.; there are also 1/5/10-minute quick buttons.
  - **到点提醒 (at a time)**: 24-hour `HH:mm`; if that time has already passed today, it is scheduled for tomorrow.
- An optional label can be entered; if empty, “闹钟” is shown.
- Pending alarms are listed with remaining time and ring time, each with a **取消** button; they do not block other features.
- When an alarm rings:
  1. it is removed from the pending list (auto-deleted when ringing starts);
  2. the alarm sound plays (`Assets\alarm.wav`, or the system beep if missing);
  3. a **关闭闹铃** window appears and must be closed manually (closing the window or Alt+F4 counts);
  4. the character plays `alarm.gif`, which has priority over dragging, falling, thinking, replies and moods;
  5. multiple simultaneous alarms queue up and ring one after another until all are dismissed.
- Alarms live in memory only. **All alarms are cleared when the app closes or Windows shuts down**; cancelled alarms never ring.

## 6. Opening Files and Websites

### Opening files

- Right-click → 打开文件 → choose a file added in Settings.
- If the file has a custom **指定程序…**, that `.exe` is launched with the file path as its argument.
- Otherwise the app tries:
  1. if the Windows default handler is a UWP app (e.g. Photos or Notepad), it first tries to activate it through the system app API;
  2. otherwise `Scripts\open_file.py` runs: VLC for video/audio, Edge/Chrome for images/text/PDF, Excel/Word for Office documents, etc., with system associations as a last resort;
  3. if everything fails, the character's bubble shows the reason.
- Opening files and websites requires Python 3. If Python is missing, files fall back to one final system ShellExecute attempt.
- Every attempt and result is written to `Data\open.log`; failures also go to `Data\app.log`.

### Opening websites

- Right-click → 打开网站 → choose a site.
- The app launches the default browser directly with the URL. If that fails it tries other installed browsers, including compatibility retries with `--no-sandbox` and a temporary profile.
- If no browser can start at all, the app opens an **in-app web window** with the URL at the top and a **刷新 (Refresh)** button. Modern pages may render incompletely in this built-in viewer.
- The URL must be spelled correctly and actually reachable. A typo in the scheme or domain may still open a browser/viewer, but the page will not load.
- Browser launch attempts are logged in `Data\open.log`; browser stderr goes to `Data\browser-launch.stderr`.

## 7. Animations (GIF) and Customization

All animations live under `DesktopPet\Animations\`, one GIF per animation:

```
Animations\
  manifest.json
  still.gif  walk.gif  fall.gif  dragged.gif  docked.gif
  typing.gif  thinking.gif  reply.gif  alarm.gif
  idle\
    idle_look.gif  idle_stretch.gif  idle_hum.gif  idle_wave.gif
  moods\
    angry.gif  calm.gif  confused.gif  excited.gif  happy.gif
    proud.gif  sad.gif  scared.gif  shy.gif  sleepy.gif
```

### Rules

- Recommended GIF size: `512 × 768`, transparent background; the default feet baseline is about `y=664`. Keep the size and foot position when replacing a GIF to avoid drift.
- **Playback speed** comes from each GIF frame's delay; **looping** depends on whether the GIF contains a loop extension. `reply.gif` and `idle\idle_*.gif` have no loop extension and play once.
- GIF supports only 1-bit transparency; the generator uses a shared palette and alpha threshold, so edges are slightly harder than PNG frames — a limitation of the GIF format.
- `manifest.json` stores:
  - base state mapping: `still`, `walk`, `fall`, `dragged`, `docked`, `typing`, `thinking`, `reply`, `alarm`;
  - `character` geometry and feet baseline;
  - `anchors.dock` (the hand grip point in the docked GIF).

### Idle animations (`idle\`)

- Any number of `.gif` files in `idle\` are discovered automatically; file names are arbitrary.
- Currently there are four: `idle_look.gif`, `idle_stretch.gif`, `idle_hum.gif`, `idle_wave.gif`.
- When idle for a long time, the app randomly picks one of them (avoiding immediate repeats where possible).
- Add/remove files and click **重新加载动画** in Settings. If `idle\` is empty, the app falls back to `still.gif`.

### Mood animations (`moods\`)

- **The GIF file name (without `.gif`) is the mood name the model must output**: `angry.gif` ↔ `[mood:angry]`, `happy.gif` ↔ `[mood:happy]`.
- File names may contain **English letters only** (`angry`, `happy`, `sad`, etc.). Files with digits, spaces, underscores or non-English characters are ignored and a note is written to `Data\app.log`.
- Before every chat request, the “supported moods” instruction is regenerated from the GIFs actually present in `moods\`. Adding `love.gif` makes `love` appear in the prompt, and the model can then output `[mood:love]`. Removing a GIF removes that name from the prompt and the parser no longer accepts it.
- The parser still understands Chinese/English synonyms (e.g. “开心” → happy, “生气” → angry, “害怕” → scared), but the mapped mood GIF must exist.
- If the reply has no or unknown mood marker: use `calm.gif` (or the first GIF alphabetically if `calm.gif` is missing; if `moods\` is empty, fall back to `still.gif`).
- Add/remove mood GIFs and click **重新加载动画**; the next chat request will use the new list.

### Editing manually

1. Open the `.gif` in a GIF editor (ScreenToGif, GIMP, Photoshop, ezgif, etc.).
2. Change frames, frame delays or looping; keep the file name (mood files: English letters only).
3. Save, then right-click the pet → Settings → **重新加载动画** at the bottom-left.

### Regenerating (optional, requires Python 3 + Pillow + numpy)

From the repository root:

```powershell
python tools\generate_animations.py --out DesktopPet\Animations
# Only regenerate one animation (a reply/state name or a mood name):
python tools\generate_animations.py --out DesktopPet\Animations --only reply
python tools\generate_animations.py --out DesktopPet\Animations --only angry
python tools\make_preview.py
```

The generator writes root-state GIFs, idle GIFs under `idle\` and mood GIFs under `moods\`, then rebuilds `manifest.json` from the GIFs on disk. Back up the `Animations` folder before regenerating.

## 8. Data, Privacy and Reset

- Local data is under `DesktopPet\Data\`:
  - `settings.json` — settings and the API key (**plain text; do not share**);
  - `conversations.json` — all conversations;
  - `app.log`, `open.log`, `browser-launch.stderr` — diagnostic logs;
  - `browser-profiles\` — temporary browser profiles created by the browser fallback (may use disk space).
- Delete the `Data\` folder and restart to reset everything to defaults (conversations, settings and logs are cleared).
- Deleting a conversation is permanent and cannot be undone inside the app unless you previously backed up `conversations.json`.
- Alarms are cleared when the app closes or Windows shuts down; conversations and settings persist.
- To uninstall completely: close the app and delete the whole `DesktopPet` folder.

## 9. FAQ

**“您还没有选择回复模型” (“No reply model selected”)?**  
Open Settings → AI 模型; fill in the DeepSeek API key and model name, or the Ollama model name and make sure the service is running; then click “保存并关闭”. Messages marked “仅自己可见” are never sent to the model.

**Ollama requests fail / connection refused?**  
Make sure `ollama serve` is running, the service URL (default `http://127.0.0.1:11434`) is correct and the model has been pulled with `ollama pull <model>`. `ollama list` shows installed models.

**Replies are slow/long or have no final text?**  
Adjust “最大 Token 数” (or turn off “开启思考”) in Settings. If the token limit is too small, the thinking process may consume it all; the app then reports that and asks you to increase the limit or disable thinking.

**A website opens in the in-app window instead of the default browser?**  
All external browser launch attempts failed (environment restrictions, locked/inaccessible browser profile, etc.). The in-app window still shows the site; check `Data\open.log` for details. Make sure the URL has no typo.

**A file opens with a program I don't want?**  
Go to Settings → 打开文件 and use **指定程序…** on that file to pick the `.exe` you want, or choose 恢复自动. In automatic mode videos often prefer VLC because the Windows-default UWP handler may not be directly launchable in some environments.

**Changed a GIF but the animation didn't change?**  
Make sure you edited files under `DesktopPet\Animations\` and kept the file names; then click Settings → **重新加载动画**. Mood GIFs must be in `moods\` and use English letters only; idle GIFs go in `idle\`.

**The character looks too wide or too narrow?**  
Use the latest version (it composites GIF frames using offsets/disposal onto the full canvas). When making GIFs, keep the `512×768` canvas and foot position.

**Python not found?**  
Opening files and websites requires Python 3. Install it and add its folder to PATH, or set the environment variable `DESKTOP_PET_PYTHON` to the full path of `python.exe`. Without Python, websites fall back to the in-app web window and files make one final system-association attempt.

**Which files help diagnose a problem?**  
Start with `DesktopPet\Data\app.log`; for file/website issues also see `Data\open.log` and `Data\browser-launch.stderr`.

## 10. Known Limitations

- Character animations are generated from the front-view reference image; limbs rotate as whole segments (no separate elbows/knees) and there are no back-view animations.
- GIF has only 1-bit transparency, so edges cannot have the smooth anti-aliasing of PNG sprites.
- The in-app web window uses the built-in IE/WebBrowser control; some modern sites may render incompletely. It is only a fallback when no external browser can start.
- Alarms are in memory only and do not survive closing the app or shutting down Windows.
- Multi-monitor and mixed-DPI setups are best-effort for docking and floor detection.
