# AI-First OS (Q Project)

This is a self-contained Claude Code “journey” project for building an **AI-first Operating System** inside a real company.

It is meant to be used as a product/service delivery system:
- Claude Code is the **guide** (explains each stage)
- Claude Code is also the **operator** (helps create the artifacts)
- The folder itself is the **deliverable** (auditable, navigable, reusable)

## Quick start

1) Open this folder in Claude Code:
```bash
cd ai-first-os
claude
```

2) Start the Q session:
```
/q-begin
```

3) Run the installer (recommended):
```
/install
```

Claude will run onboarding, infer a solopreneur vs organisation install style, and generate a recommended route before starting Stage 0.

Optional (manual): `journey/00a-onboarding-and-routing.md`

## Start here
- `journey/00-start-here.md`
- Or browse the whole path: `journey/INDEX.md`

## Quality checks (optional but recommended)
- Verify Q session artifacts: `/q-verify`
- Verify docs aren’t drifting: `python3 scripts/check-links.py`

## Packaging (simulate the “download zip” client experience)
From inside `ai-first-os/`:
```bash
./scripts/package.sh
```

This creates an archive in a sibling `dist` directory (created if missing) that you can unzip elsewhere and open in Claude Code.

## Product thinking (agency use)
- Productization framework: `reference/productization-framework.md`

## What you will produce (deliverables)
- Master Context Pack (company “second brain”)
- Protocols Pack (trigger phrases / mini-programs)
- SOP Suite (Core Process → Blueprint → Guide)
- Clarity Board structure (where the team actually uses the system)
- Adoption + measurement loop
- Optional: automation/agents (only after SOPs work)

## Folder map
- `journey/` — step-by-step path (self-explanatory)
- `templates/` — templates we fill during the journey
- `work/` — working files produced during the install
- `outputs/` — client-ready exports (clean versions)
- `sources/` — source materials (PDFs, transcripts, notes) for grounding
- `reference/` — reference notes and extracted frameworks
- `.q-system/` — Q session continuity files (auto)

## Optional: make Q commands fully happy
Some Q commands expect a git repo. If you want clean `git status` / `q-end` flows:
```bash
git init
```
