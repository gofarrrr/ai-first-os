---
title: "User journey simulation + optimization notes"
created_at: "2026-01-29"
---

# User journey simulation + optimization notes

This file is a QA pass: “If I were a new user, could I run this without guessing?”

## The simulated user path (happy path)

### 1) Entry
User opens:
- `README.md`

Expected action:
- `cd ai-first-os && claude`
- `/q-begin`

Pass/fail:
- PASS: README points to `journey/00-start-here.md` and `journey/INDEX.md`.
- PASS: Q commands are present and work without git (git steps degrade gracefully).

### 2) Bootstrapping
User wants the system to “start producing artifacts” immediately.

Expected action:
- run `scripts/bootstrap.sh`

Pass/fail:
- PASS: bootstrap creates the initial `work/` files and `work/04-sops/` folder.

### 3) Stage 0 (Outcome + bottleneck)
User opens:
- `journey/01-stage-0-outcome-and-bottleneck.md`

Expected action:
- fill `work/00-outcome-and-bottleneck.md`

Pass/fail:
- PASS: template exists + stage doc links to grounding sources.

### 4) Stage 1 (Master Context Pack)
Expected action:
- fill `work/01-master-context-pack.md`

Pass/fail:
- PASS: template exists + stage doc links to PDF + transcripts.

### 5) Stage 2 (Protocols)
Expected action:
- fill `work/02-protocols-pack.md`

Pass/fail:
- PASS: template exists + references included.

### 6) Stage 3 (Process capture)
Expected action:
- fill `work/03-process-inventory.md`
- add supporting materials to `sources/`

Pass/fail:
- PASS: process inventory template exists.

### 7) Stage 4 (SOP suite)
Expected action:
- create SOPs under `work/04-sops/` using templates

Pass/fail:
- PASS: stage doc defines minimum “definition of done” and points to the SOP pack.

### 8) Stage 5 (Deploy + measure)
Expected action:
- write clarity board structure and adoption metrics

Pass/fail:
- PASS: stage doc defines minimum “definition of done”.

### 9) Stage 6 (Automation)
Expected action:
- only after adoption: rank automations + define governance

Pass/fail:
- PASS: stage doc includes guardrails and references.

## Materials audit (are we using sources optimally?)

### What we included (good)
- PDF is included in `sources/` as both `.pdf` and `.md` (searchable).
- Raw YouTube transcripts are included in `sources/youtube-pack/transcripts/`.
- Extracted SOP framework + transcript evidence map are included under `reference/from-kointeligencja/`.

### Potential improvements (next iteration)
1) Add “curated reading list” per stage (3–5 links max) so users don’t drown in reference material.
2) Add naming conventions for `work/04-sops/` (e.g., `core-...`, `blueprint-...`, `guide-...`).
3) Add a “definition of done” checklist per stage as a template (so it’s measurable).

## Biggest design risk
Users may try to jump to automation/agents before:
- process ownership is assigned,
- SOPs are stable,
- adoption is measured.

Mitigation:
- keep Stage 6 clearly framed as “optional and later”
- require a completed Stage 5 before Stage 6 is even considered
