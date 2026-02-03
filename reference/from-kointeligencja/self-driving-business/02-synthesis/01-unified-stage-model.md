---
title: "Unified stage model — Master Prompt → SOPs → Self-driving systems"
created_at: "2026-01-29"
scope:
  - master-prompt
  - sop-system
  - knowledge-extraction
  - implementation
  - automation
sources:
  - "sources/Self-Driving Business Handover.md"
  - "sources/youtube-pack/transcripts/*"
  - "reference/from-kointeligencja/sop-framework/*"
---

# Unified stage model — one process, three sources

This is the “single mental model” that merges:
- the **SOP system** (your pasted framework),
- the **YouTube series**,
- and the **Self-Driving Business Handover** PDF.

Important: the PDF is itself a compilation of the same ideas; when there’s disagreement, treat the raw YouTube transcripts + your SOP paste as “closest to source”.

## Stage 0 — Decide the outcome (readiness framing)
**Goal:** don’t buy tools or build automations without a clear objective + bottleneck.

**Core question(s):**
- “What do you want AI to achieve in your business?” (plus: what are you optimizing for / what is the bottleneck?)

**Primary sources:**
- `sources/youtube-pack/transcripts/Answer These 8 Questions Before You Implement AI.md`

**Kointeligencja translation:**
- Every new AI workflow/tool starts with:
  - outcome (e.g., “reduce time-to-first-draft by 30%”)
  - constraints (legal risk, confidentiality)
  - measurable success metric

## Stage 1 — Build persistent context (“master prompt” layer)
**Goal:** create a reusable “business brain” so outputs are consistent and scoped.

**What you build:**
- A master prompt doc (often described as 20–30 pages initially) that captures:
  - business identity + offerings
  - roles/team
  - processes + terminology
  - culture/operating norms

**Primary sources:**
- PDF: `sources/Self-Driving Business Handover.md` (Part 2: “Building Your V1 Master Prompt”)
- Transcript: `sources/youtube-pack/transcripts/The Master Prompt Method Build Your AI Operating System.md`
- Transcript: `sources/youtube-pack/transcripts/The Master Prompt Method Unlock AI’s Full Potential (Part 1).md`

**Kointeligencja translation:**
- “Practice master prompt” (global): filing rules, drafting standards, citation requirements, risk tiers.
- “Matter prompt” (local): client context + matter goals, stored in the client/matter folder (not global).

## Stage 2 — Define “protocols” (trigger phrases = mini-programs)
**Goal:** make the system executable: repeatable commands with predictable outputs.

**Examples referenced in sources:**
- “AI SOP” / “Do AI SOP …”
- “AI Hiring …”
- “131 decision framework”
- “AI CMO …”

**Primary sources:**
- PDF: `sources/Self-Driving Business Handover.md` (protocol section)
- Transcript: `sources/youtube-pack/transcripts/How AI Creates SOPs in Minutes (ft. Hayden Miyamoto).md`
- Transcript: `sources/youtube-pack/transcripts/The Master Prompt Method Unlock AI’s Full Potential (Part 1).md` (mentions 1-3-1 / decision framework)

**Kointeligencja translation:**
- Add “protocols” that are safe/legal-domain-specific:
  - “Draft research memo …”
  - “Create litigation chronology …”
  - “Create contract redline checklist …”
  - “Prepare client email (draft-only) …”

## Stage 3 — Capture processes (knowledge extraction inputs)
**Goal:** turn tribal knowledge into external artifacts.

**Capture methods described in the PDF:**
- video + transcription
- screen recording
- live mapping
- flowchart screenshot → feed to AI

**Primary sources:**
- PDF: `sources/Self-Driving Business Handover.md` (Part 3: “Knowledge Extraction & SOP Creation”)
- Transcript: `sources/youtube-pack/transcripts/How AI Creates SOPs in Minutes (ft. Hayden Miyamoto).md` (pre-AI vs post-AI process capture story)

**Kointeligencja translation:**
- For each legal workflow, create at least one:
  - flowchart (simple) OR checklist (simple) as the “seed”
  - then refine via iteration + real usage

## Stage 4 — Generate SOPs (structured outputs + shared language)
**Goal:** generate SOPs using a consistent taxonomy + structure.

**SOP taxonomy (from transcript):**
- Level 1: core process
- Level 2: blueprint
- Level 3: guide

**Primary sources:**
- Transcript: `sources/youtube-pack/transcripts/How AI Creates SOPs in Minutes (ft. Hayden Miyamoto).md`
- SOP pack: `reference/from-kointeligencja/sop-framework/04-sop-levels/`

**Kointeligencja translation:**
- Always include:
  - trigger + scope
  - required tools/templates
  - steps
  - quality checkpoints
  - “who owns what” (RACI or simplified)

## Stage 5 — Deploy + train + measure (make it real)
**Goal:** SOPs only matter if the team uses them; adoption requires a home and metrics.

**Implementation pieces mentioned in the PDF:**
- deploy to a “clarity board” (Notion/Confluence/Trainual)
- iterate weekly as the master prompt gets better
- track SOP adherence and impact (time, errors, onboarding speed)

**Primary sources:**
- PDF: `sources/Self-Driving Business Handover.md` (Part 6: 90-day plan)
- Transcript: `sources/youtube-pack/transcripts/Build a Business That Runs Itself - 5 Stages of AI Integration.md` (standards + measurement emphasis)

**Kointeligencja translation:**
- For legal work: “quality” metrics must include correctness/citations, not just speed.
- Adoption metrics: % of matters following the same checklist; fewer “where is this file?” moments.

## Stage 6 — Automate carefully (from SOPs → workflows → agents)
**Goal:** only after the SOP works should you automate it; agentization is a later layer.

**Primary sources:**
- PDF: `sources/Self-Driving Business Handover.md` (agent section + deployment criteria)
- Transcript: `sources/youtube-pack/transcripts/Answer These 8 Questions Before You Implement AI.md` (prompting vs agents; diminishing returns; avoid automating bad processes)
- Transcript: `sources/youtube-pack/transcripts/Build a Business That Runs Itself - 5 Stages of AI Integration.md` (stage 4 vs stage 5; not everything should go to stage 5)

**Kointeligencja translation:**
- Default to **Stage 4** (human-in-the-loop) for legal outputs.
- Stage 5 automation only for low-risk internal routing (never client-facing irreversible actions).

## Quick mapping: “5 stages of AI integration” vs “this stage model”
- Stage 1–2 (video): roles + delegation → corresponds to our Stage 0–2 foundations (clarity + protocols)
- Stage 3 (video): documented processes → corresponds to our Stage 3–5
- Stage 4 (video): AI augmentation → corresponds to our Stage 5–6 (with human oversight)
- Stage 5 (video): AI runs some functions → corresponds to a constrained subset of our Stage 6
