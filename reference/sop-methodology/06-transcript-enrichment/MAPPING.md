---
title: "SOP framework enrichment map (with transcript evidence)"
created_at: "2026-01-29"
source_pack: "sources/youtube-pack"
scope:
  - sop-framework
  - youtube-transcripts
---

# SOP Framework Enrichment Map (with transcript evidence)

Goal: make it obvious **where each SOP-framework idea came from**, and **how it should be applied in your organization**.

Notes:
- Evidence is cited by transcript file path.
- Quotes are short excerpts (for traceability).

## 1) Style preference: “ask → answer → wait”

### Evidence
- `sources/youtube-pack/transcripts/How AI Creates SOPs in Minutes (ft. Hayden Miyamoto).md`
  - Excerpt: “always ask me clarifying questions … answer your own question … then wait for my confirmation…”

### Why it matters (practical)
- Prevents the “8 questions at once → overwhelm → missed details” failure mode.
- Makes gaps in the system prompt visible (so you can improve it rather than argue with outputs).

### your organization adaptation
- Make this the default interaction protocol for any agent working on:
  - filing/matter structure
  - research memos
  - client communications drafts
- Add: “state confidence 0–10” for conclusions that influence legal risk (also mentioned in the same transcript as an optional preference).

## 2) SOP levels: Core Process → Blueprint → Guide

### Evidence
- `sources/youtube-pack/transcripts/How AI Creates SOPs in Minutes (ft. Hayden Miyamoto).md`
  - Excerpt: “I think of SOP as several levels… level one… level two… level three, which is a guide…”
- `sources/youtube-pack/transcripts/How AI Creates SOPs in Minutes (ft. Hayden Miyamoto).md`
  - Excerpt: “what is a core process… what is a blueprint… and then what is a guide…”

### your organization adaptation (concrete mapping)
- Level 1 (Core Process): “Matter lifecycle” (intake → research → drafting → review → filing → closeout)
- Level 2 (Blueprint): “Legal research blueprint”, “Drafting blueprint”, “Client comms blueprint”
- Level 3 (Guide): single task guides (e.g., “create SAOS query run”, “write opinion skeleton”, “check citations”)

## 3) RACI per step (ownership + accountability)

### Evidence
- `sources/youtube-pack/transcripts/How AI Creates SOPs in Minutes (ft. Hayden Miyamoto).md`
  - Excerpt: “consulted is who… needs their input… informed… one-way conversation…”

### your organization adaptation
- For each SOP guide, include RACI or at least:
  - Responsible (drafter)
  - Accountable (reviewing lawyer)
  - Consulted (subject expert, if any)
  - Informed (client, if applicable)

## 4) “As-is” vs “should-be” SOPs

### Evidence
- `sources/youtube-pack/transcripts/How AI Creates SOPs in Minutes (ft. Hayden Miyamoto).md`
  - Excerpt: “you’re going to get what you’re currently doing… you may not get what you should be doing…”

### your organization adaptation
- When generating SOP drafts:
  1) first capture “current process”
  2) then generate “improved process”
  3) record the decision in `notes/` (why we chose the final)

## 5) AI adoption staging (5 stages model)

### Evidence
- `sources/youtube-pack/transcripts/Build a Business That Runs Itself - 5 Stages of AI Integration.md`
  - Excerpt: “Stage three, you have your processes documented… Stage four… using AI to augment… Stage five…”

### your organization adaptation
- Treat most legal work as Stage 4 (human-in-the-loop) by default.
- Allow “Stage 5” automation only for low-risk internal routing (no external irreversible actions).

## 6) Readiness questions before buying tools / scaling AI

### Evidence
- `sources/youtube-pack/transcripts/Answer These 8 Questions Before You Implement AI.md`
  - Excerpt: “spent $50,000 on AI tools and it’s only made their business worse.”

### your organization adaptation
- Before adding any new tool/workflow, run a short readiness checklist:
  - desired outcome + bottleneck
  - process maturity (do we have an “externalized” workflow?)
  - metrics + new standards
  - cultural resistance points

## 7) Process language as shared coordination layer

### Evidence
- `sources/youtube-pack/transcripts/We Taught AI to 100+ Companies - Here's What We Learned.md`
  - Excerpt: “we all share the same language… ‘process overview’… ‘blueprint’… ‘guide’…”

### your organization adaptation
- Use the same vocabulary in:
  - `knowledge/procedures/`
  - client deliverables where relevant
  - tool wrappers and run briefs
