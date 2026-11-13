# 简体中文语言包

本目录只有一个文件：**`zh-CN.json`** —— ACBR 的简体中文语言包。

## 怎么用

把手动安装三步走一遍即可，详见 [README](../README.md#方式二手动装语言包推荐给进阶用户)。

## 文件结构

```json
{
  "@metadata": {
    "locale": "zh-CN",              // 必须与文件名一致，否则程序不认
    "name": "Chinese (Simplified)", // 语言列表里的英文名
    "native-name": "简体中文",       // 语言列表里的显示名
    "direction": "ltr",             // 书写方向
    "acbr-version": "3.26.3",       // 对标的上游版本
    "license-id": "BSD-2-Clause",
    "pre-release": "false"          // 必须是字符串 "false"，不是布尔值
  },
  "menu-file": "文件",
  "menu-file-open": "打开...",
  ...
}
```

## 四条硬规则

违反了不会报错，只会**静默失效**——这是最容易踩的坑。

### 1. 元数据缺字段 = 整个文件被丢弃

ACBR 的 `sanitizeData()` 会检查 `@metadata` 里必须有 `locale`、`name`、`native-name`、`direction` 四项。
**缺任何一项，整个语言包不加载**，日志里只有一行 `tried to load a malformed localization file`。

### 2. 文件名必须等于 `locale` 值

`zh-CN.json` 里的 `"locale"` 必须是 `"zh-CN"`。不一致直接跳过。

### 3. 占位符必须原样保留

```jsonc
// 英文
"menu-file-closetoolname": "Close {0}"     // {0} 会替换成工具名
// 正确
"menu-file-closetoolname": "关闭 {0}"
// 错误（程序会显示字面的 {0}，或者直接崩掉参数替换）
"menu-file-closetoolname": "关闭"
```

`{0}` `{1}` `{2}` `{3}` 的数量和顺序都要对上。

### 4. 别改键名

键名是程序里的调用标识。改了这条就永远显示不出来，程序静默回退英文。

---

## 校验工具

仓库根目录有校验脚本思路，你也可以一行命令自查：

```bash
python -c "
import json,io,re
en=json.load(io.open('en.json',encoding='utf-8'))
zh=json.load(io.open('zh-CN.json',encoding='utf-8'))
bad=[k for k in en if not k.startswith('[NOTE') and re.findall(r'\{\d+\}',en[k])!=re.findall(r'\{\d+\}',zh.get(k,''))]
print('占位符不符:',len(bad)); print(bad[:10])
"
```

## 翻译风格约定

| 场景 | 处理 |
|---|---|
| 菜单项、按钮、选项名 | 简短名词短语，**不加句号**（「打开...」「适合宽度」） |
| 提示语、错误信息、说明 | 完整句子，**句末加「。」** |
| 专有名词、格式名 | 保留英文（CBZ / Komga / PDF / OCR） |
| 中英混排 | 加半角空格（「第 3 页」「支持 PDF 格式」） |
| 标点 | 中文全角：，。：；！？（） |
| 英文括号内含格式名 | 保留半角括号 |

## 想加其他语言？

照 `zh-CN.json` 的结构建 `xx.json`，`@metadata.locale` 和文件名都改成对应语言代码（`ja`、`ko`、`fr`…），放进同一个 `locales` 目录即可。
