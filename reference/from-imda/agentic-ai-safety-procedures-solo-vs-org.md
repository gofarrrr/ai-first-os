---
title: "Agentic AI safety procedures — solopreneurs vs organisations (IMDA MGF v1.0 adaptation)"
created_at: "2026-01-29T22:11:00"
source_url: "https://www.imda.gov.sg/-/media/imda/files/about/emerging-tech-and-research/artificial-intelligence/mgf-for-agentic-ai.pdf"
source_files:
  - "mgf-for-agentic-ai.pdf"
  - "mgf-for-agentic-ai.md"
jurisdiction: "Singapore (IMDA guidance) → adaptable"
scope:
  - agentic-ai
  - governance
  - safety
  - solopreneurs
  - organisations
method: "Desk extraction from IMDA MGF for Agentic AI v1.0 (published 2026-01-22)"
---

# Agentic AI safety procedures — solopreneurs vs organisations

This is a **practical “how to operate agents safely” guide** derived from Singapore IMDA’s *Model AI Governance Framework for Agentic AI (v1.0)* (published **2026-01-22**).

Agentic AI here means systems that can **plan + take actions** (often by calling tools, accessing systems, and changing external state) — not only generate text.

## Executive summary (what changes when you move from chat to agents)

The IMDA framework repeatedly emphasizes a simple idea:

> As soon as an AI system can take actions and touch systems/data, you must treat it like a new class of “operator” in your organisation, not like a writing assistant.

In practice, that means:
- **Least privilege + explicit limits** (tools/data access and autonomy). (MGF §2.1.2)
- **Meaningful human oversight** with checkpoints for high-stakes/irreversible/outlier actions, plus audits to counter automation bias and alert fatigue. (MGF §2.2.2)
- **Technical controls + testing + monitoring** across the whole workflow (including tool calls), and gradual rollout with logging and failsafes. (MGF §2.3.1–2.3.3)

The difference between **solopreneur safety** and **organisation safety** is mostly:
- how formal you make it,
- how much you can separate duties,
- how much you can institutionalise training + auditing + change control.

The underlying controls are the same.

---

## A. Core safety model (shared across solo + org)

### A1) Classify actions by “reversibility” and “stake”
IMDA explicitly calls out **high-stakes** and **irreversible** actions as cases that should require approval checkpoints (examples include deleting data, sending communications, payments, editing sensitive data). (MGF §2.2.2)

Use a simple 3-tier model:

1) **Tier 0 — No external side effects**
   - Reads, summarizes, drafts, analyses.
   - Safe default for new agent deployments.

2) **Tier 1 — Reversible side effects**
   - Creates drafts in a staging area, opens tickets, creates “pending” records, suggests edits that a human must apply.

3) **Tier 2 — Irreversible or high-stakes side effects**
   - Sends messages externally, deletes data, makes payments, changes production configs, publishes content, submits filings.
   - Always require “meaningful human oversight” checkpoints.

### A2) Bound risk through design (limits, permissions, identity)
IMDA recommends bounding agent risk via:
- limiting tool/system access to the minimum required,
- constraining autonomy through SOP-like workflows,
- limiting the “area of impact” by sandboxing / isolating environments (especially for higher-risk tasks),
- giving agents identities and permission frameworks for traceability and accountability. (MGF §2.1.2)

Practical translation:
- **Tool allowlist**: agent can only call explicitly allowed tools.
- **Data allowlist**: agent can only access explicitly permitted collections/systems.
- **Write-guardrails**: disallow writes to sensitive systems unless strictly required.
- **Identity**: per-agent identity tied to a human/department; record delegation of authority. (MGF §2.1.2)

### A3) Human oversight that stays meaningful (not rubber-stamping)
IMDA’s key insight is that “human-in-the-loop” is not automatically safe:
- humans are susceptible to **automation bias** (over-trusting a system that “usually works”),
- and also to **alert fatigue** (approving blindly due to too many prompts). (MGF §2.2)

Controls IMDA suggests:
- define approval checkpoints/action boundaries,
- keep approval requests short, contextual, digestible,
- train humans on common failure modes and audit oversight effectiveness,
- complement with automated monitoring and alert thresholds. (MGF §2.2.2)

### A4) Lifecycle controls: build → test → deploy → monitor
IMDA recommends controls at all stages:
- During design/dev: tool guardrails, plan reflection, strict tool input formats, least privilege, log plans/reasoning; protect secrets by having humans take over for entering sensitive values. (MGF §2.3.1)
- Pre-deployment: test across whole workflows (task completion, policy compliance, tool calling correctness, robustness), at single-agent and multi-agent level, repeatedly and across varied datasets, in realistic-but-safe environments. (MGF §2.3.2)
- Deployment: gradual rollout (users/tools/systems), plus continuous monitoring/logging and failsafe/reporting mechanisms. (MGF §2.3.3)

---

## B. Safety procedures for solopreneurs (Minimum Viable Governance)

Solopreneurs don’t have committees — but they do have risk.

Aim for a “minimum viable governance” (MVG) pack you can run in under 60 minutes, then maintain weekly.

### B1) MVG artifacts (1-page each)

1) **Agent registry (1-page)**
For every agent you run, record:
- purpose/use case
- what systems it can access
- what actions it can take (Tier 0/1/2)
- what data it can see
- where logs are stored
- “kill switch” (how to stop it)

(This operationalises IMDA’s focus on limits/permissions/identity/traceability.) (MGF §2.1.2, §2.3.3)

2) **Approval rules (1-page)**
- “Never unattended”: anything Tier 2.
- “Human reviews”: before external comms, deletions, payments, submissions.
- “Escalate when weird”: outliers/anomalies (unexpected tool usage, off-scope system access). (MGF §2.2.2)

3) **Weekly audit (10 minutes)**
- sample 10% of runs (or at least 5)
- check: did it follow the intended workflow, did it ask for approval when required, did it access only permitted systems?
- write down one improvement to prompts/tools/scope.

(This directly targets automation bias and keeps oversight meaningful.) (MGF §2.2.2)

### B2) MVG technical controls (solo-friendly)

- **Separate environments**:
  - “Sandbox” credentials and test accounts for new automations.
  - Only promote to “production” after tests.

- **Credentials discipline**:
  - Use scoped API keys; never paste master keys into chat.
  - If an agent needs a secret (password/API key), you enter it manually; do not let the agent handle it. (MGF §2.3.1)

- **Logging**:
  - Keep a run log: what task, what inputs, what tool calls, what outputs, what approvals happened, timestamp.
  - Even plain Markdown logs are better than nothing.

- **Rate limits + budgets**:
  - Hard limits on number of actions, spend, and time window per run.
  - You want a mistake to be small.

### B3) Solo “go / no-go” checklist (pre-deploy)

- [ ] Can I describe the task’s success criteria in objective terms? (MGF §2.3.2)
- [ ] Do I know the steps well enough to write an SOP? (MGF §2.1.2)
- [ ] Are all external side effects gated by human approvals? (MGF §2.2.2)
- [ ] Are logs captured and easy to review? (MGF §2.3.1–2.3.3)
- [ ] Do I have a kill switch / rollback plan? (MGF §2.1.2, §2.3.3)

---

## C. Safety procedures for organisations (full governance)

In organisations, the safety goal is not only “prevent damage” but also:
- assign accountability across the lifecycle,
- manage vendors/third parties,
- create training and internal capability so governance can adapt quickly. (MGF §2.2.1)

### C1) Governance structure (minimal roles)

IMDA calls for clear allocation of responsibilities inside and outside the organisation, and contracts/assurances with external parties plus observability features like tool call logs and access history. (MGF §2.2.1)

Minimum roles to define (can be combined in small orgs):
- **Business owner** (accountable for value and acceptable risk)
- **Product/ops owner** (responsible for workflow/SOP correctness)
- **Security** (responsible for identity, access control, threat modelling, incident response)
- **Legal/compliance** (responsible for data protection, contractual controls, regulated-domain constraints)
- **End users** (trained, follow usage policy, report issues) (MGF §2.2.1)

### C2) Mandatory artifacts (organisation level)

1) **Agent Use Case Assessment (risk memo)**
- domain tolerance for error
- sensitive data access
- external systems access
- autonomy level
- multi-agent interactions
- “area of impact”
- residual risk acceptance

(This mirrors IMDA’s risk assessment emphasis and residual risk acceptance.) (MGF §2.1.1–2.1.2)

2) **Threat model + update cadence**
IMDA explicitly states threat modelling augments risk assessment and should be updated regularly. (MGF discussion around threat modelling + continuous risk assessment)

3) **Permissions and identity policy**
- per-agent identity
- role-based permissions + dynamic permissions constraints
- rule: humans cannot grant an agent permissions higher than their own; record delegation. (MGF §2.1.2)

4) **Human oversight design**
- approval checkpoints (high-stakes, irreversible, outliers, user-defined thresholds),
- approval UX requirements (short, contextual, digestible),
- training plan + audit plan to prevent rubber-stamping,
- automated monitoring/thresholds. (MGF §2.2.2)

5) **Testing & evaluation plan**
Test beyond output correctness:
- task execution
- policy compliance (including “approval required” routing)
- tool calling accuracy (right tool/inputs/order/permissions)
- robustness to failures and edge cases
- single-agent and multi-agent behaviours
- repeated runs across varied datasets
- realistic environment, calibrated against risk. (MGF §2.3.2)

6) **Deployment + monitoring runbook**
- gradual rollout plan (users/tools/systems)
- logging requirements
- incident reporting/failsafe mechanisms
- continuous monitoring and test triggers. (MGF §2.3.3)

### C3) Vendor / third-party checklist (agents + tools + MCP servers)

IMDA calls out that external party solutions should be assessed for:
- security arrangements, performance guarantees, data protection/confidentiality,
- authentication features (scoped API keys, per-agent identity tokens),
- observability (logging of tool calls and access history). (MGF §2.2.1)

Minimum questions to require from vendors:
- What logging do we get (tool calls, access history, user approvals)?
- Can we enforce tool allowlists and permission boundaries?
- Can we run in sandbox / staging?
- What is the incident response process and timelines?
- How are secrets handled?

---

## D. Practical templates you can copy (solo or org)

### D1) “Agent card” (one per agent)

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

### D2) Approval checkpoint catalogue

Require approvals for:
- irreversible actions (delete/publish/send/pay/submit) (MGF §2.2.2)
- high-stakes domain decisions (legal/healthcare/finance) (MGF §2.2.2)
- outlier behaviour (off-scope access; strange routes/actions) (MGF §2.2.2)
- user-defined thresholds (e.g., purchases above X) (MGF §2.2.2)

Design approvals so humans can actually do them:
- short + contextual
- allow “edit the plan” not only approve/reject (MGF §2.2.2)

---

## E. “How agents should be treated” (the rulebook in one page)

1) **Agents are operators.** If it can act, treat it like a junior employee with fast hands.
2) **Least privilege always.** Only the minimum tools/data needed. (MGF §2.1.2, §2.3.1)
3) **SOP-constrained autonomy.** Don’t let agents invent workflows; constrain them to protocols. (MGF §2.1.2)
4) **No silent irreversible actions.** Add checkpoints. (MGF §2.2.2)
5) **Logs are non-negotiable.** If you can’t audit it, you can’t scale it. (MGF §2.3.1–2.3.3)
6) **Test the workflow, not just the output.** Especially tool calls and approvals. (MGF §2.3.2)
7) **Deploy gradually and monitor continuously.** Assume novelty + drift. (MGF §2.3.3)
8) **Train humans. Audit humans.** Automation bias is predictable. (MGF §2.2.2)

