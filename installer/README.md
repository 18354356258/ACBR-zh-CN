# 安装器说明

本目录是中文版安装脚本。**普通用户不用管这些文件**，直接用 Release 里的 `ACBR_简体中文版_v3.26.3.zip` 双击 `安装中文版.bat` 就行。

这里解释一下每个文件干什么，方便二次分发或自行修改。

## 文件清单

| 文件 | 作用 |
|---|---|
| `安装中文版.bat` | 入口：装程序 + 装中文（需要下载官方包的版本） |
| `只装中文语言包.bat` | 入口：只加中文，不动程序 |
| `卸载中文语言包.bat` | 入口：移除中文，还原英文 |
| `setup.ps1` | 主逻辑：解压官方包、建快捷方式、部署语言包、改写配置 |
| `install-lang.ps1` | 只装语言包的逻辑 |
| `uninstall-lang.ps1` | 卸载逻辑 |
| `install.py` | Python 版安装器（跨平台，逻辑等价） |
| `install.vbs` | 无 Python 环境时的 VBScript 兜底 |
| `acbr.cfg.zh-CN` | 预置配置模板（程序首次安装时用） |

## 脚本做的三件事

所有脚本都只操作这些位置，不碰系统目录、不写注册表：

```
%LOCALAPPDATA%\Programs\ACBR\                              ← 程序本体
%APPDATA%\acbr-comic-book-reader\acbr-user-extensions\locales\zh-CN.json  ← 语言包
%APPDATA%\acbr-comic-book-reader\acbr.cfg                  ← 语言设置
桌面\ACBR Comic Book Reader.lnk
%APPDATA%\Microsoft\Windows\Start Menu\Programs\ACBR Comic Book Reader.lnk
```

改写配置前会备份成 `acbr.cfg.bak_before_zh`，卸载时可对照还原。

## 如果需要自己下载官方包

`安装中文版.bat` 依赖同目录的 `ACBR_Windows.zip`。从 Release 下的大包已内置，如果你想用更小的"仅脚本"版本，先自己下载官方包：

```powershell
Invoke-WebRequest `
  -Uri 'https://github.com/binarynonsense/comic-book-reader/releases/download/v3.26.3/ACBR_Windows.zip' `
  -OutFile 'ACBR_Windows.zip'
```

放到与本目录同级的根目录，再跑 `安装中文版.bat`。

## PowerShell 执行策略

脚本用 `-ExecutionPolicy Bypass` 启动，不会永久改你的系统策略。

如果你手动跑 `.ps1` 遇到「禁止运行脚本」，用：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\setup.ps1
```

## 脚本文件编码

**所有 `.ps1` 和 `.bat` 必须保存为 UTF-8 with BOM。**

PowerShell 5.1 和 cmd 在中文 Windows 上默认按 GBK 读取文件，没有 BOM 会把中文提示读成乱码，甚至导致语法错误（分隔符被吃掉）。

改脚本时注意别用会自动去 BOM 的编辑器。
