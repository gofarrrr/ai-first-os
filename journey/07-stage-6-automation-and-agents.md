---
title: "Stage 6 — Automation & agents (selective)"
---

# Stage 6 — Automation & agents (selective)

## Principle
Automation comes *after* SOPs are stable and adoption is measured.

## Output of this stage
Create:
- `work/07-automation-backlog.md` (ranked; use template: `templates/automation-backlog.template.md`)
- `work/08-agent-governance.md` (tiers + approvals + audit trail)

Definition of done (minimum):
- You can explain what the automation does *and* what it will never do.
- There is a human approval gate for anything externally irreversible.
- Logging is enabled (inputs, outputs, who triggered it, when).
- Each “AUTOMATE” candidate has passed basic gates: steps + success criteria + acceptable risk.

Reference (grounding):
- PDF: `sources/Self-Driving Business Handover.md` (AI agents & autonomous systems section)
- YouTube: `sources/youtube-pack/transcripts/Build a Business That Runs Itself - 5 Stages of AI Integration.md` (stage 4 vs stage 5)
- Task triage (DIY/AUGMENT/AUTOMATE): `reference/decision-frameworks/automation-decision-framework/frameworks/frequency-analysis/index.md`
- Augmentation spectrum: `reference/decision-frameworks/automation-decision-framework/outcomes/augment.md`
- Governance sources (optional): `sources/automation-triage/INDEX.md`
- Agent governance framework (recommended): `reference/agent-governance/INDEX.md`

## Guardrail
If the workflow changes external state, require explicit approval checkpoints.
