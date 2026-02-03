---
description: Install AI-First OS (onboarding + personalised routing)
version: 0.1
---

# /install — AI‑First OS installer

Purpose: make this folder feel like a product.

This command runs onboarding, infers solopreneur vs organisation needs, creates the initial `work/` artifacts, and produces a recommended route.

## Step 0: Guardrails

- Stay inside this folder (`ai-first-os/`).
- Ask **one question at a time**.
- After each answer: update the relevant `work/` artifact and ask for confirmation before continuing.
- Do not proceed to Stage 0 until `work/00c-recommended-route.md` is approved.

## Step 1: Ensure baseline `work/` files exist

If the folder is fresh, run:

```bash
./scripts/bootstrap.sh
```

Then create (if missing) these onboarding artifacts from templates:
- `work/00a-client-profile.md` ← `templates/client-profile.template.md`
- `work/00b-risk-and-readiness.md` ← `templates/readiness-and-risk.template.md`
- `work/00c-recommended-route.md` ← `templates/recommended-route.template.md`
- `work/STATUS.md` ← `templates/status.template.md`

Rules:
- If these files already exist, **do not overwrite** — append/update.

## Step 2: Onboarding interview (one question at a time)

Collect only what’s needed to route the journey.

### Questions (ask sequentially)

1) Company/project name + primary contact role
2) Team size (numeric) + who will actually use this weekly
3) Industry + any regulated constraints (privacy, finance, legal, healthcare)
4) Tool stack (docs, comms, tasks, CRM, finance)
5) Where knowledge currently lives (SOPs, recordings, Slack/email, “only X knows”)
6) Top 5 repeatable processes (weekly/monthly)
7) Outcome (30/60/90 days) + baseline + target metrics
8) “Never automate” list + “must be human-reviewed” list
9) Risk tolerance posture (conservative / moderate / aggressive)

As you go:
- write/update `work/00a-client-profile.md`
- write/update `work/00b-risk-and-readiness.md`

## Step 3: Infer install type (solopreneur vs organisation)

Infer “solopreneur-style install” if signals suggest:
- team size ≈ 1–2
- no formal governance function
- needs speed + low bureaucracy

Otherwise infer “organisation install”.

Regardless of type:
- apply IMDA-style agent safety gates for any agentic actions.
  - `reference/agent-governance/INDEX.md`

Write the classification + reasoning into `work/00b-risk-and-readiness.md`.

## Step 4: Generate the recommended route (and stop)

Create/update `work/00c-recommended-route.md`:
- which stages we will do now (0–5 always recommended)
- whether Stage 6 is blocked (default: blocked until Stage 5 metrics exist)
- the first 1–3 workflows (the “wedge”) to SOP first
- acceptance gates before Stage 4 and before Stage 6

Update `work/STATUS.md` with:
- current stage: onboarding
- next stage: Stage 0

Then ask:
> “Approve this route? If yes, I’ll move to Stage 0: `journey/01-stage-0-outcome-and-bottleneck.md`.”

## References you should use during /install

- Journey overview: `journey/00-start-here.md`
- Manual fallback: `journey/00a-onboarding-and-routing.md`
- Task triage (DIY/AUGMENT/AUTOMATE): `reference/decision-frameworks/automation-decision-framework/frameworks/frequency-analysis/index.md`
- Agent governance: `reference/agent-governance/INDEX.md`

