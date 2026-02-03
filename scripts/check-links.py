#!/usr/bin/env python3
"""
check-links.py

Lightweight link checker for ai-first-os markdown docs.

Goal: prevent “broken path” drift inside the install package.
Scope (by design): only checks obvious in-repo file references:
- backticked paths like `sources/...` or `work/...`
- markdown links like [text](sources/...)

It ignores:
- http(s) links
- anchors (#...)
- non-path backticks (code identifiers)
"""

from __future__ import annotations

import glob
import os
import re
import sys


ROOT = os.path.normpath(os.path.join(os.path.dirname(__file__), ".."))

PATH_PREFIXES = (
    "sources/",
    "reference/",
    "journey/",
    "templates/",
    "scripts/",
    "work/",
    "outputs/",
    ".claude/",
    ".q-system/",
)

ALLOWED_EXTENSIONS = {".md", ".pdf", ".sh", ".json", ".yaml", ".yml", ".txt"}


def _is_web_or_anchor(token: str) -> bool:
    return token.startswith("http://") or token.startswith("https://") or token.startswith("#")


def _resolve_target(md_file: str, token: str) -> tuple[str | None, bool]:
    """
    Returns (target_path, is_directory_check).
    - token is treated as:
      - file/dir relative to project root if it starts with known prefixes
      - file/dir relative to the markdown file if it starts with ./ or ../
    - target_path None means "ignore".
    """
    token = token.strip()
    if not token or _is_web_or_anchor(token):
        return None, False

    is_dir = token.endswith("/")

    # Allow checking directories too (common for "folder" links in docs).
    if is_dir:
        if token.startswith(("./", "../")):
            return os.path.normpath(os.path.join(os.path.dirname(md_file), token)), True
        if token.startswith(PATH_PREFIXES):
            return os.path.normpath(os.path.join(ROOT, token)), True
        return None, False

    ext = os.path.splitext(token)[1].lower()
    if ext and ext not in ALLOWED_EXTENSIONS:
        return None, False

    if token.startswith(("./", "../")):
        return os.path.normpath(os.path.join(os.path.dirname(md_file), token)), False
    if token.startswith(PATH_PREFIXES):
        return os.path.normpath(os.path.join(ROOT, token)), False

    return None, False


def main() -> int:
    markdown_files = glob.glob(os.path.join(ROOT, "**", "*.md"), recursive=True)
    missing: list[tuple[str, str, str]] = []

    for md_file in markdown_files:
        with open(md_file, "r", encoding="utf-8", errors="ignore") as fh:
            text = fh.read()

        # Backticks: `path/to/file.md`
        for m in re.finditer(r"`([^`\n]+)`", text):
            token = m.group(1).strip()
            if token.startswith(PATH_PREFIXES) or token.startswith(("./", "../")):
                target, is_dir = _resolve_target(md_file, token)
                if target is None:
                    continue
                ok = os.path.isdir(target) if is_dir else os.path.exists(target)
                if not ok:
                    missing.append((md_file, token, target))

        # Markdown links: [label](path/to/file.md)
        for m in re.finditer(r"\[[^\]]+\]\(([^)]+)\)", text):
            token = m.group(1).strip()
            token = token.split("#", 1)[0].strip()
            if not token or _is_web_or_anchor(token):
                continue
            if token.startswith(PATH_PREFIXES) or token.startswith(("./", "../")):
                target, is_dir = _resolve_target(md_file, token)
                if target is None:
                    continue
                ok = os.path.isdir(target) if is_dir else os.path.exists(target)
                if not ok:
                    missing.append((md_file, token, target))

    if missing:
        print(f"Broken refs: {len(missing)}")
        for md_file, token, target in missing[:200]:
            rel_md = os.path.relpath(md_file, ROOT)
            rel_target = os.path.relpath(target, ROOT)
            print(f"- {rel_md} => {token}  (missing: {rel_target})")
        return 1

    print("OK: no broken in-repo refs found.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

