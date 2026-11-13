' -*- coding: utf-8 -*-
' ACBR 简体中文版 无 Python 安装器（VBScript）
' 直接复制语言包到扩展目录，并改写 acbr.cfg 的 locale / loadExternalLocalizations
Option Explicit

Dim fso, sh, here, root, appdata, userdata, locdir, srcFile, dstFile
Dim cfg, raw, bak

Set fso = CreateObject("Scripting.FileSystemObject")
Set sh = CreateObject("WScript.Shell")

here = fso.GetParentFolderName(WScript.ScriptFullName)
root = fso.GetParentFolderName(here)

appdata = sh.ExpandEnvironmentStrings("%APPDATA%")
userdata = appdata & "\acbr-comic-book-reader"
locdir = userdata & "\acbr-user-extensions\locales"

srcFile = root & "\payload\zh-CN.json"
dstFile = locdir & "\zh-CN.json"

WScript.Echo "[信息] 用户配置目录: " & userdata

If Not fso.FileExists(srcFile) Then
    WScript.Echo "[错误] 找不到语言包: " & srcFile
    WScript.Quit 2
End If

If Not fso.FolderExists(locdir) Then
    fso.CreateFolder locdir
End If

fso.CopyFile srcFile, dstFile, True
WScript.Echo "[完成] 语言包已部署: " & dstFile

cfg = userdata & "\acbr.cfg"

If fso.FileExists(cfg) Then
    bak = cfg & ".bak_before_zh"
    If Not fso.FileExists(bak) Then
        fso.CopyFile cfg, bak, True
        WScript.Echo "[完成] 原配置已备份: " & bak
    End If
    raw = ReadAllUtf8(cfg)
    raw = ReplaceRegex(raw, """locale""(\s*:\s*)""[^""]*""", """locale""$1""zh-CN""")
    raw = ReplaceRegex(raw, """loadExternalLocalizations""(\s*:\s*)(true|false)", """loadExternalLocalizations""$1true")
    WriteAllUtf8 cfg, raw
    WScript.Echo "[完成] 已设置语言为简体中文，并开启外部语言加载"
Else
    If Not fso.FolderExists(userdata) Then fso.CreateFolder userdata
    WriteAllUtf8 cfg, "{" & vbCrLf & " ""locale"": ""zh-CN""," & vbCrLf & " ""loadExternalLocalizations"": true" & vbCrLf & "}"
    WScript.Echo "[完成] 已写入初始配置（首次启动即为中文）"
End If

WScript.Echo ""
WScript.Echo "安装完成。请启动 ACBR Comic Book Reader，界面即为简体中文。"

' ---------- helpers ----------
Function ReadAllUtf8(path)
    Dim st
    Set st = CreateObject("ADODB.Stream")
    st.Type = 2
    st.Charset = "utf-8"
    st.Open
    st.LoadFromFile path
    ReadAllUtf8 = st.ReadText(-1)
    st.Close
End Function

Sub WriteAllUtf8(path, text)
    Dim st
    Set st = CreateObject("ADODB.Stream")
    st.Type = 2
    st.Charset = "utf-8"
    st.Open
    st.WriteText text
    st.SaveToFile path, 2
    st.Close
End Sub

Function ReplaceRegex(text, pattern, replacement)
    Dim re
    Set re = New RegExp
    re.Pattern = pattern
    re.Global = True
    re.IgnoreCase = False
    ReplaceRegex = re.Replace(text, replacement)
End Function
