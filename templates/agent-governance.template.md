---
title: "Agent governance (tiers + approvals + audit trail) — Template"
version: "0.1"
---

# Agent governance (tiers + approvals + audit trail)

This document defines how agents are allowed to operate in this organisation.

Primary reference (IMDA MGF adaptation):
- `reference/agent-governance/agentic-ai-safety-procedures-solo-vs-org.md`
- `reference/agent-governance/agentic-ai-introduction-checklists.md`

Related:
- `templates/automation-backlog.template.md` (promotion checklist)

## 1) Definitions

Agentic AI here means: systems that can **plan + take actions** (tool calls, system access, changes to external state), not only generate text.

## 2) Action tiers (side-effect policy)

Classify actions into tiers (enforce via tool permissions and approval gates):

- **Tier 0 — No external side effects**
  - Drafting, analysis, summarization, planning.

- **Tier 1 — Reversible side effects**
  - Creates drafts in staging, opens tickets, creates “pending” records.
  - Human applies final changes.

- **Tier 2 — Irreversible or high-stakes side effects**
  - Sends external communications, deletes data, makes payments, publishes content, changes production configs, submits filings.
  - Requires explicit human approval checkpoints.

## 3) Approval checkpoints (meaningful oversight)

Approvals are required for:
- Tier 2 actions (always)
- outlier/anomalous behaviour (unexpected tool use, off-scope system access)
- user-defined thresholds (e.g., above $X spend)

Approval UX rules:
- requests must be short and contextual (no raw logs as default)
- allow “edit the plan” for complex approvals (not only approve/reject)

## 4) Identity and permissions

- Each agent has a unique identity.
- Least-privilege access (tools + data).
- Agents cannot be granted permissions greater than their authorising human.
- Delegations of authority are recorded (who granted what, when).

## 5) Logging and audit trail

Minimum logs:
- tool calls (tool name + inputs summary + result summary)
- approvals (who/when/what)
- inputs/outputs (redacted as needed)

Retention:
- Define retention period(s) by risk tier.

## 6) Testing and rollout

Pre-deploy tests must cover:
- end-to-end workflow (not only final output)
- policy compliance (approval routing)
- tool calling correctness (right tool/inputs/order/permissions)
- robustness to edge cases

Deployment:
- gradual rollout (trained users first, lower-risk systems first)
- continuous monitoring + alerts for anomaly patterns

## 7) Incident response

Minimum:
- reporting channel
- kill switch / disable procedure
- post-incident review template (what happened, impact, fix, prevention)

## 8) Agent registry (required)

Keep a registry (one per agent), stored in `work/notes/` or `work/`:

| Field | Value |
|------|-------|
| Agent name | |
| Purpose | |
| Owner (accountable) | |
| Operator (responsible) | |
| Allowed tools (allowlist) | |
| Allowed data sources | |
| Disallowed actions | |
| Side-effect tier (0/1/2) | |
| Approval checkpoints | |
| Logging location | |
| Monitoring alerts | |
| Kill switch / rollback | |
| Test plan reference | |

