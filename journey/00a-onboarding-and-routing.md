---
title: "Onboarding + routing (personalised installer)"
---

# Onboarding + routing (personalised installer)

Purpose: collect the minimum context needed to build a **personalised AI‑First OS**, then produce a **recommended route** through the journey.

If you’re using Claude Code, prefer running:
- `/install`

This file is the manual fallback.

## Output artifacts (created/updated during onboarding)

- `work/00a-client-profile.md` (facts: tools, processes, constraints)
- `work/00b-risk-and-readiness.md` (readiness + risk boundaries)
- `work/00c-recommended-route.md` (personalised route + gates)
- `work/STATUS.md` (progress dashboard)

Templates:
- `templates/client-profile.template.md`
- `templates/readiness-and-risk.template.md`
- `templates/recommended-route.template.md`
- `templates/status.template.md`

## How onboarding works (interaction protocol)

Claude will:
1) ask **one question at a time**,
2) propose a best-guess answer,
3) wait for confirmation,
4) write updates into the artifacts above.

## Solopreneur detection (automatic)

Claude should infer “solopreneur-style install” if signals suggest:
- team size ≈ 1–2,
- no formal governance function,
- high need for speed and low bureaucracy tolerance,
while still applying IMDA-style safety gates for agentic actions.

## Next

After onboarding is approved:
- start the main journey at `journey/01-stage-0-outcome-and-bottleneck.md`

