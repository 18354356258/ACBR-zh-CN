# ACBR 简体中文版

**简体中文** | [English](README.en.md)

> **ACBR**（Advanced Comic Book Reader）简体中文语言包 + Windows 一键安装包
>
> 上游项目：[binarynonsense/comic-book-reader](https://github.com/binarynonsense/comic-book-reader)
> 本项目：非官方社区汉化，与原作者无隶属关系

[![License: BSD-2-Clause](https://img.shields.io/badge/license-BSD--2--Clause-blue.svg)](LICENSE)
[![ACBR](https://img.shields.io/badge/ACBR-3.26.3-green.svg)](https://github.com/binarynonsense/comic-book-reader/releases/tag/v3.26.3)
[![Language](https://img.shields.io/badge/语言-简体中文-red.svg)](#)

---

## 这是什么

ACBR 是一款开源漫画阅读器，支持 **CBZ / CBR / CB7 / PDF / EPUB**，还能互转格式、OCR 提取文字、编辑 ComicInfo 元数据、连接 Komga / Kavita 服务器。

它官方提供 **8 种语言**（英、西、俄、德、阿拉伯、菲律宾、日、法），**一直没有中文**。

这个项目做的就是补上这块：一份完整的**简体中文语言包**，覆盖 **1179 条界面文案的 99.9%**，外加一个双击即装的 Windows 安装包。

**没有改动 ACBR 一行源码**，用的是它官方预留的「外部语言包」扩展机制，所以稳定性和原版完全一致，官方升级也不冲突。

---

## 先看效果

| 位置 | 汉化前 | 汉化后 |
|---|---|---|
| 菜单栏 | File / View / Servers / Tools / Help | 文件 / 视图 / 服务器 / 工具 / 帮助 |
| 首页 | Home Screen / Favorites / Recent | 首页 / 收藏 / 最近打开 |
| 阅读器 | Single Page / Fit to Width / Continuous | 单页 / 适合宽度 / 连续 |
| 首选项 | Preferences / Keyboard Shortcuts | 首选项 / 键盘快捷键 |

---

## 下载安装

### 方式一：一键安装包（推荐给普通用户）

到 **Releases** 页下载这 4 个分卷（Gitee 单附件限 100 MB，所以切成了卷）：

```
ACBR_zh-CN_v3.26.3.zip.001   64.0 MB
ACBR_zh-CN_v3.26.3.zip.002   64.0 MB
ACBR_zh-CN_v3.26.3.zip.003   64.0 MB
ACBR_zh-CN_v3.26.3.zip.004   11.9 MB
```

合并脚本见本仓库 [`installer/`](installer/) 目录（`合并分卷并解压.bat` / `merge-volumes-and-extract.bat`，
GitHub 的 Release 里也附了一份）。把 **4 个分卷 + 合并脚本**放到**同一个文件夹**，双击运行脚本即可。

脚本会自动合并、校验 SHA256、解压。校验值对不上就是下载不完整，重下就行。

然后进入解压出的 `ACBR_简体中文版` 文件夹，双击 **`安装中文版.bat`**。

它会自动完成：

1. 解压 ACBR 3.26.3 到 `%LOCALAPPDATA%\Programs\ACBR`（免管理员权限，不写注册表）
2. 创建桌面和开始菜单快捷方式
3. 部署中文语言包并设置好语言

装完即用，界面全中文。

> **不想用脚本？** 用命令行合并也一样：
> ```cmd
> copy /b ACBR_zh-CN_v3.26.3.zip.001 + ACBR_zh-CN_v3.26.3.zip.002 + ACBR_zh-CN_v3.26.3.zip.003 + ACBR_zh-CN_v3.26.3.zip.004 ACBR_zh-CN_v3.26.3.zip
> ```

**已经装过 ACBR？** 双击 `只装中文语言包.bat`，只加语言、不动程序。

### 方式二：手动装语言包（推荐给进阶用户）

只要一个文件，三步搞定：

**第 1 步**：从本仓库下载 [`localization/zh-CN.json`](localization/zh-CN.json)

**第 2 步**：放到这里（目录不存在就自己建）：

```
%APPDATA%\acbr-comic-book-reader\acbr-user-extensions\locales\zh-CN.json
```

**第 3 步**：用记事本打开 `%APPDATA%\acbr-comic-book-reader\acbr.cfg`，改成：

```json
"locale": "zh-CN",
"loadExternalLocalizations": true
```

保存，重启 ACBR。

> 如果 ACBR 装在便携目录（程序文件夹可写），配置目录就在程序文件夹里，找同名 `acbr.cfg` 即可。

---

## 界面里切换语言

**工具 → 首选项 → 界面语言**，下拉里能选「简体中文」。

同一页还有个 **「加载外部语言文件」** 开关，这是外部语言包的总开关。中文突然变回英文，先检查它。

---

## 翻译覆盖范围

| 模块 | 内容 |
|---|---|
| 菜单 | 文件、视图、服务器、工具、帮助及全部子菜单 |
| 首页 | 打开文件、收藏、最近打开、文件工具、艺术工具 |
| 阅读器 | 单页/双页/连续布局、适合宽度/高度/页面、缩放、旋转、翻页方向、全屏 |
| 首选项 | 全部设置项、键盘快捷键、导航键映射 |
| 工具 | 转换/调整尺寸、创建漫画、提取（页面/文字/调色板/二维码）、元数据编辑器、艺术工具 |
| 服务器 | Komga / Kavita 连接、登录方式、凭据配置 |
| 播放器 | 播放控制、音轨/字幕选择、播放列表 |
| 其它 | 系统监视器、历史记录、文件浏览器 |

### 刻意保留英文的内容

格式名、协议名、产品名、单位——译了反而影响识别：

```
CBZ  CBR  CB7  PDF  EPUB  FB2  MOBI
JPG  PNG  WebP  AVIF  MP3  MP4  WebM  Ogg  WAV  M3U  SRT
XML  ComicInfo  Comic Vine  Komga  Kavita
Internet Archive  Project Gutenberg  LibriVox  Wiktionary  xkcd  radio-browser
RSS  QR  OCR  DPI  FFmpeg  ACBR  URL  API Key  MIME
```

### 已知不覆盖

- **Electron 原生窗口标题栏**：由系统绘制，不受语言包控制
- **官方版本更新后新增的词条**：语言包未同步前会显示英文
- **极少数夹在图片里的文字**：不属于文本资源

---

## 兼容性

| 项目 | 说明 |
|---|---|
| ACBR 版本 | **3.26.3**（语言包元数据按此版本标注） |
| 向后兼容 | 3.24.x / 3.25.x 也能加载，缺失的新词条回退英文 |
| 操作系统 | Windows 10 / 11（语言包本身跨平台，Linux/macOS 手动安装同样可用） |
| 架构 | x64（跟随官方 Windows 构建） |
| 安装包校验 | SHA256 `81B86ABFD6B6912F474DC6075524420F4AF1BDA303DD3611AE1B482B60D298EC` |

---

## 卸载

**只想还原英文界面**（保留程序）：双击 `卸载中文语言包.bat`，或手动把 `acbr.cfg` 改回：

```json
"locale": "en",
"loadExternalLocalizations": false
```

**彻底卸载程序**：

1. 删除 `%LOCALAPPDATA%\Programs\ACBR`
2. 删除桌面和开始菜单的快捷方式
3. （可选）删除 `%APPDATA%\acbr-comic-book-reader`

ACBR 是绿色版，不走注册表，删目录就干净。

---

## 常见问题

**装完还是英文？**
确认程序是**完全退出后重启**的（不是最小化到托盘）。再检查 `acbr.cfg` 的 `loadExternalLocalizations` 是否为 `true`。最后核对路径：是 `locales`（复数），不是 `locale`。

**中文显示成方块？**
ACBR 用系统字体，Win10/11 默认有微软雅黑，正常不会。若遇到，把「区域设置 → 使用 Unicode UTF-8 提供全球语言支持」关掉试试。

**为什么有些地方还是英文？**
见上面「刻意保留英文的内容」和「已知不覆盖」。另外专有名词优先保英文是刻意的设计选择——把 Komga 译成「科姆加」只会让人更迷惑。

**官方更新了会怎样？**
直接装新版 ACBR 覆盖。语言包在用户目录，不会被覆盖。新版新增词条显示英文，其余照旧中文。本仓库会跟进更新。

**能分发吗？**
可以，遵守下面的许可证要求即可。

---

## 许可证与致谢

本项目严格遵循上游开源规范。

### 上游项目

| 项目 | 内容 |
|---|---|
| 名称 | ACBR - Comic Book Reader |
| 作者 | Álvaro García（[binarynonsense](https://www.binarynonsense.com/)） |
| 源码 | https://github.com/binarynonsense/comic-book-reader |
| 许可 | **整体分发**：GNU Affero General Public License v3<br>**核心源码**：BSD 2-Clause License<br>**第三方组件**：各自原许可证（见 `third-party-licenses/`） |

### 本项目授权

**语言包文件**（`localization/zh-CN.json`）采用 **BSD 2-Clause License**。

这是刻意的选择：上游所有官方语言文件（Arabic / German / English / Spanish / Filipino / Japanese / Russian）**全部采用 BSD-2-Clause**，本项目与官方保持一致，方便上游直接合并。

也就是说——**欢迎原作者把这份中文语言包收进官方版本**，那样所有 ACBR 用户都能直接用上中文。

### 本项目做了什么

| 内容 | 性质 |
|---|---|
| `localization/zh-CN.json` | **原创翻译作品**（1179 条，基于官方 `en.json` 的键结构） |
| `installer/` 脚本 | 原创 |
| ACBR 程序本体 | **未修改**，原样分发自官方 Release |
| ACBR 源码 | **未修改**（仅作阅读参考以理解本地化机制） |

**具体改动声明**：本汉化**没有修改、反编译或重新打包 ACBR 的任何源码与二进制**。唯一的技术干预是通过官方支持的 `loadExternalLocalizations` 设置加载外部 JSON 语言文件。ACBR 本体逐字节等同于上游 v3.26.3 发布包。

### 分发合规

若你要转发本安装包，请保留：

- `third-party-licenses/` 全部内容（上游 `licenses/` 目录原样）
- 本 README 及 [LICENSE](LICENSE)
- 上游项目地址与作者署名

依据 AGPL v3，你也有权获取完整对应源码：https://github.com/binarynonsense/comic-book-reader

---

## 参与改进

发现翻译问题、错别字、或想改进表达，欢迎提 [Issue](../../issues) 或 PR。

翻译时的几条约定：

1. 占位符 `{0}` `{1}` **原样保留**，数量与顺序必须一致
2. 专有名词与格式名保留英文
3. 菜单项、按钮名用简短名词短语，不加句号
4. 完整提示句、错误信息末尾加中文句号「。」
5. 中文与英文/数字之间加半角空格

键名不要改——改了就对不上程序里的调用点，该条会静默回退英文。

---

## 如果这个项目帮到了你

给个 **Star** ⭐ 就是最好的支持。

也请给[上游项目](https://github.com/binarynonsense/comic-book-reader)点个 Star——一个人维护一个跨平台漫画阅读器八年，值得。
