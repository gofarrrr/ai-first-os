---
title: "Agentic AI introduction checklists (solo + organisation)"
created_at: "2026-01-29T22:11:00"
source_url: "https://www.imda.gov.sg/-/media/imda/files/about/emerging-tech-and-research/artificial-intelligence/mgf-for-agentic-ai.pdf"
source_files:
  - "mgf-for-agentic-ai.pdf"
  - "mgf-for-agentic-ai.md"
jurisdiction: "Singapore (IMDA guidance) → adaptable"
scope:
  - agentic-ai
  - governance
  - checklists
---

# Agentic AI introduction checklists (solo + organisation)

This file is the **operational checklist companion** to:
- `research-20260129-2211-agentic-ai-safety-procedures-solo-vs-org.md`

It’s designed to be printable and used during:
- initial agent rollout,
- tool approval,
- quarterly reviews.

## 1) Pre-flight checklist (applies to everyone)

### Use case + scope
- [ ] What is the agent’s job in one sentence?
- [ ] What is explicitly out of scope?
- [ ] What does “done” mean (success criteria)?
- [ ] What is the tolerance for error in this domain/use case?

### Side-effect classification
- [ ] Tier 0 / Tier 1 / Tier 2 actions have been classified.
- [ ] Tier 2 actions are blocked behind explicit human approval.

### Tooling boundaries
- [ ] Tool allowlist exists (the agent cannot “discover” tools).
- [ ] Data allowlist exists (the agent cannot “wander” into other sources).
- [ ] Write access to sensitive systems is disabled unless strictly required.

### Identity + permissions
- [ ] The agent has a unique identity.
- [ ] Permissions are least-privilege.
- [ ] Delegations of authority are recorded (who allowed what).

### Logging + auditability
- [ ] Tool calls are logged.
- [ ] Approvals are logged (who/when/what).
- [ ] Inputs/outputs are stored for a reasonable retention period.
- [ ] There is a kill switch (how to stop it, fast).

### Testing
- [ ] The agent was tested for: task completion, policy compliance, tool call correctness, robustness.
- [ ] Testing includes entire workflows (not just final outputs).
- [ ] Testing includes repeated runs (stochastic behaviour).

### Monitoring
- [ ] Alerts exist for: unauthorized access attempts, unexpected tool usage, repeated failures.
- [ ] A review cadence exists (weekly at first).

## 2) Solopreneur “minimum viable governance” checklist

- [ ] One-page agent registry exists (one row per agent).
- [ ] Approval rules exist for irreversible actions (send/publish/delete/pay/submit).
- [ ] You have separate “sandbox” credentials for testing.
- [ ] You can reconstruct what happened in a run from logs/notes.
- [ ] Weekly audit happens (sample runs, identify failures, tighten limits).

## 3) Organisation governance checklist

### Roles and accountability
- [ ] Accountable owner (business) named.
- [ ] Responsible operator (ops/product) named.
- [ ] Security + legal/compliance roles are assigned (even if part-time).
- [ ] End-user responsibilities are defined (training + reporting issues).

### Vendor/third-party readiness
- [ ] Contracts cover security, performance expectations, data protection/confidentiality.
- [ ] Vendor provides scoped API keys / per-agent identities (or you can enforce equivalents).
- [ ] Vendor provides observability (tool-call logs, access history).
- [ ] You can restrict access to sensitive data/systems.

### Oversight system quality
- [ ] Approval prompts are short and contextual (humans can evaluate them).
- [ ] Oversight is audited (check for rubber-stamping).
- [ ] Humans are trained on common failure modes.

### Incident response
- [ ] A reporting channel exists for agent failures.
- [ ] A rollback plan exists per high-risk agent.
- [ ] A post-incident review template exists (what happened, why, how to prevent).

