#!/usr/bin/env python3
"""检查 data/*.yaml 中所有 link 是否可访问（默认 3 次重试，容忍临时抖动）。

本地运行：python3 .github/scripts/check_links.py
"""

from __future__ import annotations

import glob
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[2]
TIMEOUT = 20
ATTEMPTS = 3
UA = "awesome-ubuntu-link-check/1.0"


def probe(url: str) -> tuple[bool, str]:
    for attempt in range(1, ATTEMPTS + 1):
        for method in ("HEAD", "GET"):
            req = urllib.request.Request(url, method=method, headers={"User-Agent": UA})
            try:
                with urllib.request.urlopen(req, timeout=TIMEOUT) as resp:
                    if resp.status < 400:
                        return True, str(resp.status)
                    detail = f"HTTP {resp.status}"
            except urllib.error.HTTPError as exc:
                if exc.code < 400:
                    return True, str(exc.code)
                detail = f"HTTP {exc.code}"
            except Exception as exc:  # noqa: BLE001 - 网络异常统一降级重试
                detail = f"{type(exc).__name__}: {exc}"
        if attempt < ATTEMPTS:
            time.sleep(2 * attempt)
    return False, detail


def main() -> int:
    items = []
    for path in sorted(glob.glob(str(ROOT / "data" / "*.yaml"))):
        data = yaml.safe_load(Path(path).read_text(encoding="utf-8")) or {}
        if data.get("ignore") is True:
            continue
        if isinstance(data.get("link"), str):
            items.append((Path(path).name, data["link"]))

    if not items:
        print("data/ 目录下没有可检查的 link", file=sys.stderr)
        return 1

    bad = []
    for name, link in items:
        ok, detail = probe(link)
        print(f"{'OK  ' if ok else 'FAIL'} {name:<36} {detail:<24} {link}")
        if not ok:
            bad.append((name, link, detail))

    if bad:
        print(f"\n有 {len(bad)} 个链接不可访问：", file=sys.stderr)
        for name, link, detail in bad:
            print(f"  - {name}: {detail} {link}", file=sys.stderr)
        return 1

    print(f"\n全部 {len(items)} 个链接可访问")
    return 0


if __name__ == "__main__":
    sys.exit(main())
