#!/usr/bin/env python3
"""Check that local links in the rendered Quarto site resolve to files."""

from __future__ import annotations

import re
import sys
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parent.parent
SITE = ROOT / "_site"


def site_prefix() -> str:
    """Return the path component of website.site-url (e.g. lean4-tutorial)."""
    config = (ROOT / "_quarto.yml").read_text(encoding="utf-8")
    match = re.search(r"^\s*site-url:\s*[\"']?([^\"'\s]+)", config, re.MULTILINE)
    if not match:
        return ""
    return urlsplit(match.group(1)).path.strip("/")


SITE_PREFIX = site_prefix()


class LinkParser(HTMLParser):
    def __init__(self) -> None:
        super().__init__()
        self.links: list[str] = []

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        values = dict(attrs)
        for attr in ("href", "src"):
            value = values.get(attr)
            if value:
                self.links.append(value)


def resolve(base_file: Path, link: str) -> Path | None:
    parts = urlsplit(link)
    if parts.scheme or parts.netloc:
        return None

    path = unquote(parts.path)
    if not path:
        return None

    if path.startswith("/"):
        relative = path.lstrip("/")
        if relative == SITE_PREFIX:
            relative = ""
        elif relative.startswith(f"{SITE_PREFIX}/"):
            relative = relative[len(SITE_PREFIX) + 1 :]
        target = SITE / relative
    else:
        target = base_file.parent / path

    target = target.resolve()
    if target != SITE and SITE not in target.parents:
        return None
    if target.is_dir():
        target = target / "index.html"
    return target


def main() -> int:
    if not SITE.is_dir():
        print(f"_site not found: {SITE}", file=sys.stderr)
        return 1

    failures: list[tuple[Path, str, Path]] = []
    checked = 0

    for html_file in sorted(SITE.rglob("*.html")):
        parser = LinkParser()
        parser.feed(html_file.read_text(encoding="utf-8", errors="ignore"))
        for link in parser.links:
            if link.startswith("#"):
                continue
            target = resolve(html_file, link)
            if target is None:
                continue
            checked += 1
            if not target.exists():
                failures.append((html_file.relative_to(SITE), link, target))

    print(f"checked local links: {checked}")
    if failures:
        print(f"broken local links: {len(failures)}")
        for source, link, target in failures:
            print(f"  {source}: {link} -> {target}")
        return 1

    print("broken local links: 0")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
