# ai-first-os — Agent Instructions

This folder is a **product delivery container**. Treat it like a client-ready “install package”.

Rules:
1. **Everything lives in this folder** (no loose outputs elsewhere).
2. **Sources are immutable**: store in `sources/`, do not rewrite except to fix corruption.
3. **Derived work is traceable**: every key claim should point to a source file.
4. **No debris**: if you create trial files, delete them or move them into `work/notes/` before finishing.
5. **No broken docs**: before you finish, run `python3 scripts/check-links.py`.

Default subfolders:
- `sources/`
- `work/`
- `outputs/`
- `reference/`
- `journey/`
