# -*- coding: utf-8 -*-
"""
ACBR 简体中文版 安装器
用法: python install.py [--uninstall]
自动定位 ACBR 安装目录与用户配置目录，部署语言包并写好语言设置。
"""
import json
import os
import re
import shutil
import sys
import argparse

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
LOCALE_FILE = 'zh-CN.json'
MARKER = '.acbr-zh-installed'


def get_dirs():
    home = os.path.expanduser('~')
    appdata = os.environ.get('APPDATA') or os.path.join(home, 'AppData', 'Roaming')
    localappdata = os.environ.get('LOCALAPPDATA') or os.path.join(home, 'AppData', 'Local')
    candidates = [
        os.path.join(localappdata, 'Programs', 'ACBR'),
        os.path.join(os.environ.get('ProgramFiles', r'C:\Program Files'), 'ACBR'),
        os.path.join(os.environ.get('ProgramFiles(x86)', r'C:\Program Files (x86)'), 'ACBR'),
        r'C:\ACBR',
    ]
    install = None
    for c in candidates:
        if c and os.path.isfile(os.path.join(c, 'ACBR Comic Book Reader.exe')):
            install = c
            break
    userdata = os.path.join(appdata, 'acbr-comic-book-reader')
    return install, userdata


def set_cfg(cfg_path, locale='zh-CN', enable_external=True):
    raw = open(cfg_path, 'r', encoding='utf-8').read()
    raw = re.sub(r'("locale"\s*:\s*)"[^"]*"', r'\1"%s"' % locale, raw)
    raw = re.sub(r'("loadExternalLocalizations"\s*:\s*)(true|false)',
                 lambda m: m.group(1) + ('true' if enable_external else 'false'), raw)
    open(cfg_path, 'w', encoding='utf-8', newline='').write(raw)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--uninstall', action='store_true')
    ap.add_argument('--locale-dir', default=None)
    args = ap.parse_args()

    install, userdata = get_dirs()
    print('[信息] ACBR 安装目录: %s' % (install or '未找到'))
    print('[信息] 用户配置目录: %s' % userdata)

    locdir = args.locale_dir or os.path.join(userdata, 'acbr-user-extensions', 'locales')
    src = os.path.join(ROOT, 'payload', LOCALE_FILE)
    dst = os.path.join(locdir, LOCALE_FILE)

    if args.uninstall:
        if os.path.isfile(dst):
            os.remove(dst)
            print('[完成] 已移除语言包: %s' % dst)
        else:
            print('[跳过] 语言包不存在')
        cfg = os.path.join(userdata, 'acbr.cfg')
        if os.path.isfile(cfg):
            set_cfg(cfg, locale='en', enable_external=False)
            print('[完成] 已把语言设置恢复为英文')
        return 0

    if not os.path.isfile(src):
        print('[错误] 找不到语言包文件: %s' % src)
        return 2
    if not install and not os.path.isdir(userdata):
        print('[错误] 未检测到 ACBR，请先安装 ACBR 再运行本安装器。')
        return 2

    os.makedirs(locdir, exist_ok=True)
    shutil.copy2(src, dst)
    print('[完成] 语言包已部署: %s' % dst)

    cfg = os.path.join(userdata, 'acbr.cfg')
    if os.path.isfile(cfg):
        bak = cfg + '.bak_before_zh'
        if not os.path.exists(bak):
            shutil.copy2(cfg, bak)
            print('[完成] 原配置已备份: %s' % bak)
        set_cfg(cfg, locale='zh-CN', enable_external=True)
        print('[完成] 已设置语言为简体中文，并开启外部语言加载')
    else:
        # 首次启动前没有 cfg，写一份最小配置，确保一开机就是中文
        os.makedirs(userdata, exist_ok=True)
        json.dump({'locale': 'zh-CN', 'loadExternalLocalizations': True},
                  open(cfg, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
        print('[完成] 已写入初始配置（首次启动即为中文）')

    open(os.path.join(locdir, MARKER), 'w', encoding='utf-8').write('installed by ACBR zh-CN pack\n')
    print()
    print('安装完成。请启动「ACBR Comic Book Reader」，界面即为简体中文。')
    print('如需自行切换：工具 → 首选项 → 界面语言 里可改回其他语言。')
    return 0


if __name__ == '__main__':
    sys.exit(main())
