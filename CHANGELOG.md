# Changelog / 更新记录

## 1.2.1

### Changed / 变更

- License changed from MIT to **MIT + No Claude License (MITNC-1.0)** (see `LICENSE`); the published app now copies the license file alongside the executable.

## 1.2.0

### Added / 新增

- **Interface language** setting (`界面语言`: 简体中文 / English). The whole WPF UI, tray/context menus, bubbles, validation messages and helper-script messages switch language immediately after saving Settings. It is independent of the model's reply language.
- Replaced all XAML/UI literals with runtime localization resources; switching language updates open windows live (chat, settings after reopening, alarms, web viewer, tray menu).

## 1.1.0

### Added / 新增

- **Model reply language** setting (`模型回复语言`: 简体中文 / English). The system prompt ends with an explicit instruction so replies use the selected language, and the default persona switches to the matching language when it is still the built-in default.
- **Restore defaults** button in Settings (`恢复默认设置`): fills every option with its default value; click Save to persist.
- Complete bilingual user manual: [USER_GUIDE.md](USER_GUIDE.md).
- Repository packaging: `.gitignore`, `.gitattributes`, MIT `LICENSE`, `build.bat`, automatic build in `Start.bat`, and a bilingual README.

### Changed / 变更

- Idle animations moved to `DesktopPet/Animations/idle/` with automatic discovery (any number of GIFs).
- Mood animations moved to `DesktopPet/Animations/moods/`; the file name is the mood name and may use English letters only. The model's mood list is built from these files on every request.
- `manifest.json` now only maps base states and keeps character/docking geometry; `states.idle` and `states.moods` are no longer used.
- `tools/generate_animations.py` writes the new folder layout; `tools/convert_animations_to_gif.py` migrates old frame folders.

### Fixed / 修复

- Character width distortion caused by WPF `GifBitmapDecoder` returning cropped GIF frames: frames are now composited onto a full 512×768 canvas using offsets and disposal.
- Reply mood sequencing and various UI/settings issues from earlier builds.

## Earlier builds / 早期版本

- GIF animation storage, multi-conversation chat with delete, model parameters (thinking / max tokens), gravity and snap-distance settings, file/website launchers, in-app web viewer fallback, and the initial desktop pet implementation.
