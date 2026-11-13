# 参与贡献

感谢你有兴趣改进这份中文语言包。

## 最适合提 PR 的几类改动

- **错别字、语义错误**：某条翻译读着别扭、理解偏了原文
- **术语不一致**：同一个英文词在不同地方译法不同
- **长度溢出**：中文太长把界面撑坏了（截图说明位置最好）
- **漏译**：官方新版本加了词条，中文还没跟上
- **语气改进**：提示语读着不像中文软件说的

## 提交前自查

```bash
# 1. JSON 必须合法
python -c "import json,io; json.load(io.open('localization/zh-CN.json',encoding='utf-8')); print('JSON OK')"

# 2. 占位符必须与英文一致（需要上游 en.json）
python -c "
import json,io,re
en=json.load(io.open('en.json',encoding='utf-8'))
zh=json.load(io.open('localization/zh-CN.json',encoding='utf-8'))
bad=[k for k in en if not k.startswith('[NOTE') and re.findall(r'\{\d+\}',en[k])!=re.findall(r'\{\d+\}',zh.get(k,''))]
assert not bad, bad[:10]
print('占位符全部一致')
"

# 3. 键数不能少
python -c "
import json,io
en=json.load(io.open('en.json',encoding='utf-8'))
zh=json.load(io.open('localization/zh-CN.json',encoding='utf-8'))
miss=[k for k in en if k!='@metadata' and k not in zh]
print('缺失:',len(miss), miss[:10])
"
```

**改完必须在真实程序里看一眼**。JSON 合法不代表界面上好看——中文比英文短，有时反而显得空；有时又比英文长，把按钮挤变形。

## 翻译约定

详见 [localization/README.md](localization/README.md#翻译风格约定)。核心几条：

1. 占位符 `{0}` 原样保留，数量顺序一致
2. 键名绝不修改
3. 专有名词、格式名保留英文
4. 菜单项不加句号，完整句子加「。」
5. 中英混排加半角空格

## Commit 信息

```
fix: 修正「适合页面」被误译为「适合窗口」
feat: 补充 3.27.0 新增的 12 条词条
docs: 更新安装说明中的路径
```

## 关于上游

如果你的改动足够成熟，也欢迎推动它进入上游官方版本——上游作者明确表示欢迎新语言的翻译 PR，只要你能在后续版本的词条变更时跟进维护。

上游 CONTRIBUTING 地址：
https://github.com/binarynonsense/comic-book-reader/blob/master/CONTRIBUTING.md

## 报告问题

提 Issue 时请带上：

- ACBR 版本（帮助 → 关于）
- 出现问题的界面位置（最好截图）
- 对应的英文原文（切回英文看一眼）
