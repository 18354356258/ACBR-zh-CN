# ACBR Simplified Chinese

> **ACBR** (Advanced Comic Book Reader) — Simplified Chinese language pack + Windows one-click installer
>
> Upstream project: [binarynonsense/comic-book-reader](https://github.com/binarynonsense/comic-book-reader)
> This project: an unofficial community translation, not affiliated with the original author

[![License: BSD-2-Clause](https://img.shields.io/badge/license-BSD--2--Clause-blue.svg)](LICENSE)
[![ACBR](https://img.shields.io/badge/ACBR-3.26.3-green.svg)](https://github.com/binarynonsense/comic-book-reader/releases/tag/v3.26.3)
[![Language](https://img.shields.io/badge/language-Simplified%20Chinese-red.svg)](#)

**English** | [简体中文](README.md)

---

## What this is

ACBR is an open-source comic book reader supporting **CBZ / CBR / CB7 / PDF / EPUB**, with format conversion, OCR text extraction, ComicInfo metadata editing, and Komga / Kavita server integration.

It ships **eight official languages** (English, Spanish, Russian, German, Arabic, Filipino, Japanese, French) — and **no Chinese**.

This project fills that gap: a complete **Simplified Chinese language pack** covering **99.9% of 1,179 UI strings**, plus a double-click Windows installer.

**Not a single line of ACBR source code was modified.** It uses the official "external language file" extension mechanism, so stability is identical to upstream and official upgrades never conflict.

---

## Before and after

| Area | Before | After |
|---|---|---|
| Menu bar | File / View / Servers / Tools / Help | 文件 / 视图 / 服务器 / 工具 / 帮助 |
| Home screen | Home Screen / Favorites / Recent | 首页 / 收藏 / 最近打开 |
| Reader | Single Page / Fit to Width / Continuous | 单页 / 适合宽度 / 连续 |
| Preferences | Preferences / Keyboard Shortcuts | 首选项 / 键盘快捷键 |

---

## Download and install

### Option 1 — One-click installer (recommended for end users)

Download the **4 split volumes + the merge script** from [Releases](https://github.com/18354356258/ACBR-zh-CN/releases/latest):

```
ACBR_zh-CN_v3.26.3.zip.001   64.0 MB
ACBR_zh-CN_v3.26.3.zip.002   64.0 MB
ACBR_zh-CN_v3.26.3.zip.003   64.0 MB
ACBR_zh-CN_v3.26.3.zip.004   11.9 MB
merge-volumes-and-extract.bat
```

Put them all in **the same folder** and double-click **`merge-volumes-and-extract.bat`**.

The script merges the volumes, verifies SHA256, and extracts. A checksum mismatch means the download is incomplete — just download again.

Then open the extracted `ACBR_简体中文版` folder and double-click **`安装中文版.bat`**. It will:

1. Extract ACBR 3.26.3 into `%LOCALAPPDATA%\Programs\ACBR` (no admin rights, no registry writes)
2. Create desktop and Start-menu shortcuts
3. Deploy the Chinese language pack and select it

Ready to use, fully in Chinese.

> **Prefer not to use the script?** You can merge from the command line:
> ```cmd
> copy /b ACBR_zh-CN_v3.26.3.zip.001 + ACBR_zh-CN_v3.26.3.zip.002 + ACBR_zh-CN_v3.26.3.zip.003 + ACBR_zh-CN_v3.26.3.zip.004 ACBR_zh-CN_v3.26.3.zip
> ```

**Already have ACBR installed?** Double-click `只装中文语言包.bat` — it only adds the language, leaving the program untouched.

### Option 2 — Manual language pack (recommended for advanced users)

One file, three steps:

**Step 1** — download [`localization/zh-CN.json`](localization/zh-CN.json) from this repository

**Step 2** — place it here (create the folders if missing):

```
%APPDATA%\acbr-comic-book-reader\acbr-user-extensions\locales\zh-CN.json
```

**Step 3** — open `%APPDATA%\acbr-comic-book-reader\acbr.cfg` in Notepad and set:

```json
"locale": "zh-CN",
"loadExternalLocalizations": true
```

Save, restart ACBR.

> If ACBR lives in a portable directory (program folder is writable), the config directory is inside the program folder — look for the same `acbr.cfg` there.

---

## Switching language inside the app

**Tools → Preferences → Interface language** — pick 简体中文 from the dropdown.

The same page has a **"Load external language files"** toggle — that is the master switch for external language packs. If the UI suddenly reverts to English, check this first.

---

## Translation coverage

| Module | Covered |
|---|---|
| Menus | File, View, Servers, Tools, Help and all submenus |
| Home screen | Open file, favorites, recent, file tools, art tools |
| Reader | Single/double/continuous layout, fit width/height/page, zoom, rotate, page direction, fullscreen |
| Preferences | All settings, keyboard shortcuts, navigation key mapping |
| Tools | Convert/resize, create comic, extract (pages/text/palette/QR), metadata editor, art tools |
| Servers | Komga / Kavita connection, login methods, credentials |
| Player | Playback controls, audio/subtitle selection, playlists |
| Other | System monitor, history, file browser |

### Deliberately kept in English

Format names, protocol names, product names and units — translating them hurts recognition:

```
CBZ  CBR  CB7  PDF  EPUB  FB2  MOBI
JPG  PNG  WebP  AVIF  MP3  MP4  WebM  Ogg  WAV  M3U  SRT
XML  ComicInfo  Comic Vine  Komga  Kavita
Internet Archive  Project Gutenberg  LibriVox  Wiktionary  xkcd  radio-browser
RSS  QR  OCR  DPI  FFmpeg  ACBR  URL  API Key  MIME
```

### Known gaps

- **Electron native window title bar** — drawn by the OS, outside the language pack's control
- **Strings added by official updates** — shown in English until the pack catches up
- **Text baked into images** — not a text resource

---

## Compatibility

| Item | Detail |
|---|---|
| ACBR version | **3.26.3** (pack metadata targets this build) |
| Backward compatible | 3.24.x / 3.25.x also load it; missing new keys fall back to English |
| OS | Windows 10 / 11 (the language pack itself is cross-platform; manual install works on Linux/macOS) |
| Architecture | x64 (follows the official Windows build) |
| Installer SHA256 | `81B86ABFD6B6912F474DC6075524420F4AF1BDA303DD3611AE1B482B60D298EC` |

---

## Uninstall

**Revert to English only** (keep the program): double-click `卸载中文语言包.bat`, or edit `acbr.cfg` back to:

```json
"locale": "en",
"loadExternalLocalizations": false
```

**Remove the program entirely:**

1. Delete `%LOCALAPPDATA%\Programs\ACBR`
2. Delete the desktop and Start-menu shortcuts
3. (Optional) delete `%APPDATA%\acbr-comic-book-reader`

ACBR is portable — no registry entries, deleting the folder is enough.

---

## FAQ

**Still English after installing?**
Make sure ACBR was **fully restarted** (not just minimized to tray). Check that `loadExternalLocalizations` is `true`. Verify the path: it is `locales` (plural), not `locale`.

**Chinese characters show as boxes?**
ACBR uses system fonts and Windows 10/11 ships Microsoft YaHei, so this is rare. If it happens, try turning off "Beta: Use Unicode UTF-8 for worldwide language support" under Region settings.

**Why is some text still English?**
See "Deliberately kept in English" and "Known gaps" above. Keeping proper nouns in English is a deliberate choice — rendering Komga as "科姆加" would only confuse readers.

**What happens when upstream updates?**
Just install the new ACBR over the old one. The language pack lives in your user directory and is not overwritten. New strings appear in English until this repository catches up.

**Can I redistribute it?**
Yes — as long as you follow the license requirements below.

---

## License and credits

This project follows upstream open-source practice strictly.

### Upstream project

| Item | Detail |
|---|---|
| Name | ACBR - Comic Book Reader |
| Author | Álvaro García ([binarynonsense](https://www.binarynonsense.com/)) |
| Source | https://github.com/binarynonsense/comic-book-reader |
| License | **Full distribution**: GNU Affero General Public License v3<br>**Core source**: BSD 2-Clause License<br>**Third-party components**: their own licenses (see `third-party-licenses/`) |

### This project's license

The **language pack** (`localization/zh-CN.json`) is released under the **BSD 2-Clause License**.

That is deliberate: every official upstream language file (Arabic / German / English / Spanish / Filipino / Japanese / Russian) uses **BSD-2-Clause**, so this project matches upstream and can be merged directly.

In other words — **the original author is welcome to fold this Chinese pack into the official build**, giving every ACBR user Chinese out of the box.

### What this project actually did

| Item | Nature |
|---|---|
| `localization/zh-CN.json` | **Original translation work** (1,179 strings, following the key structure of the official `en.json`) |
| `installer/` scripts | Original |
| ACBR binary | **Unmodified**, redistributed as-is from the official release |
| ACBR source | **Unmodified** (read only, to understand the localization mechanism) |

**Explicit statement**: this localization does **not** modify, decompile or repackage any ACBR source code or binary. The only technical intervention is loading an external JSON language file through the officially supported `loadExternalLocalizations` setting. The ACBR binary is byte-identical to the upstream v3.26.3 release.

### Redistribution compliance

If you pass this installer on, keep:

- Everything in `third-party-licenses/` (upstream `licenses/` directory, unmodified)
- This README and [LICENSE](LICENSE)
- The upstream project URL and author credit

Under AGPL v3 you are also entitled to the complete corresponding source: https://github.com/binarynonsense/comic-book-reader

---

## Contributing

Found a mistranslation or an awkward phrasing? Issues and PRs are welcome.

Conventions used here:

1. Placeholders `{0}` `{1}` **stay as-is** — count and order must match
2. Proper nouns and format names stay in English
3. Menu items and buttons: short noun phrases, no trailing period
4. Full sentences and error messages end with the Chinese full stop "。"
5. A half-width space between Chinese and Latin text or digits

Do not rename keys — renamed keys no longer match the call sites and that string silently falls back to English.

---

## If this helped you

A **Star** ⭐ is the best support.

And please star the [upstream project](https://github.com/binarynonsense/comic-book-reader) too — one person has maintained a cross-platform comic reader for eight years, and that deserves it.
