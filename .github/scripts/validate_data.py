#!/usr/bin/env python3
"""校验 data/*.yaml：字段、分类白名单、文件名风格、链接唯一性。

本地运行：python3 .github/scripts/validate_data.py
"""

from __future__ import annotations

import glob
import os
import re
import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[2]
KINDS_FILE = ROOT / ".github" / "kinds.txt"
TPL_FILE = ROOT / "README.tpl"

REQUIRED = ("name", "link", "kind", "desc")
ALLOWED = set(REQUIRED) | {"creator", "install", "lang", "ignore"}
KEBAB = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
MAX_DESC = 42

errors: list[str] = []
links: dict[str, str] = {}


def fail(rel: str, msg: str) -> None:
    errors.append(f"{rel}: {msg}")


def main() -> int:
    kinds = {
        line.strip()
        for line in KINDS_FILE.read_text(encoding="utf-8").splitlines()
        if line.strip() and not line.lstrip().startswith("#")
    }
    tpl = TPL_FILE.read_text(encoding="utf-8")

    files = sorted(glob.glob(str(ROOT / "data" / "*.yaml")))
    if not files:
        print("data/ 目录下没有找到任何 YAML 文件", file=sys.stderr)
        return 1

    for path in files:
        rel = os.path.relpath(path, ROOT)
        stem = Path(path).stem
        if not KEBAB.match(stem):
            fail(rel, "文件名必须是 kebab-case（如 my-tool.yaml）")

        try:
            item = yaml.safe_load(Path(path).read_text(encoding="utf-8"))
        except yaml.YAMLError as exc:
            fail(rel, f"YAML 解析失败：{exc}")
            continue
        if not isinstance(item, dict):
            fail(rel, "顶层必须是键值对象")
            continue

        unknown = set(item) - ALLOWED
        if unknown:
            fail(rel, f"出现未知字段：{', '.join(sorted(unknown))}（允许：{', '.join(sorted(ALLOWED))}）")

        for field in REQUIRED:
            value = item.get(field)
            if not isinstance(value, str) or not value.strip():
                fail(rel, f"缺少必填字段或值为空：{field}")
        if item.get("ignore") is True:
            continue

        kind = item.get("kind")
        if isinstance(kind, str) and kind not in kinds:
            fail(rel, f"kind「{kind}」不在白名单中（可选：{', '.join(sorted(kinds))}）")
        elif isinstance(kind, str) and kind not in tpl:
            fail(rel, f"kind「{kind}」未在 README.tpl 的 $icons / $descs 中登记")

        link = item.get("link")
        if isinstance(link, str):
            if not link.startswith("https://"):
                fail(rel, f"link 必须是 https 地址：{link}")
            if link in links:
                fail(rel, f"link 与 {links[link]} 重复：{link}")
            else:
                links[link] = rel

        desc = item.get("desc")
        if isinstance(desc, str) and len(desc) > MAX_DESC:
            fail(rel, f"desc 超过 {MAX_DESC} 字（当前 {len(desc)}）：{desc}")

    if errors:
        print("校验未通过：\n", file=sys.stderr)
        for err in errors:
            print(f"  - {err}", file=sys.stderr)
        return 1

    print(f"校验通过：{len(files)} 个条目，{len(kinds)} 个分类")
    return 0


if __name__ == "__main__":
    sys.exit(main())
