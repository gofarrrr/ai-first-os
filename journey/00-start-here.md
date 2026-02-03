---
title: "Start Here — AI-First OS Journey"
---

# Start Here

This journey turns “AI-first” from a slogan into an operating system:
- shared language (process + ownership)
- master context (persistent memory)
- SOPs people actually use
- measurement, then automation (not the other way around)

## Choose your mode
Decide which mode we’re in:
1) **Client install mode** (real client)
2) **Practice mode** (simulate a company)

## Recommended: run the installer
For the “product” experience (onboarding + personalised route), run:
```
/install
```

## What Claude will do in this journey
At each stage:
1) explain the purpose,
2) ask one clarifying question,
3) create/update an artifact in `work/` (or `outputs/`),
4) confirm before moving on.

## Optional: bootstrap the workspace
If you want the initial `work/` files created for you:
```bash
./scripts/bootstrap.sh
```

## Next
If you ran `/install`, follow `work/00c-recommended-route.md`.

Otherwise go to: `journey/01-stage-0-outcome-and-bottleneck.md`
