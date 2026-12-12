---
name: research-brief
description: Research a topic for a Nomso Okere video and write a verified, primary-source research brief to research/briefs/<slug>.md — or, in quick mode, a one-page topic scan to decide whether a topic is ready. Use when asked to research, scan or compare topics, build or update a brief, or gather sources for an upcoming video.
---

# research-brief

Turn one video topic into a single, verified brief: scattered official material pulled together, every key claim tied to a source, with a list of what Nomso must personally check before filming. The brief is the factual foundation for the script — if it's wrong, the video is wrong.

## Inputs
- **Topic / working title** (required). Usually from the topic backlog in `strategy/strategy-2027.md` §6 (or whatever Nomso picks next).
- **Video number + slug** (optional, e.g. `0001-iso42001-vs-aigp-vs-nist`).
- **Route** (A research-first, default; B learn-first). In Route B, also read `learning/ai-governance/RESOURCES.md` and the latest files in `learning/ai-governance/learning-records/`.
- **Viewer** — the unified technical-governance lens in `strategy/strategy-2027.md` §2 (approvers and responsible AI builders). Note which angle leads (approver-led or builder-led), and ensure the brief crosses from mechanics/testing into governance accountability.

## Quick mode: topic scan (use before committing to a topic)
When asked to **scan**, **check** or **compare** candidate topics (not write a full brief), produce a one-page scan per topic instead of a brief — about 20–30 minutes of research each:
- **Current state:** what's settled, what's moving, key dates (Tier 1 sources only, cited).
- **Volatility:** low / medium / high — how likely is the video to be outdated within 3 months?
- **Viewer fit:** how does it serve the unified technical-governance lens (both approvers and builders)? What would they test, build, or decide after watching?
- **Can Nomso stand behind it in 3 weeks?** Route A or B, and why.
- **Angle options:** 2–3 possible angles, with a recommended one.
- **Verdict:** go now / go later (when) / drop.
Save scans to `research/scans/<yyyy-mm-dd>-<slug>.md`. A scan is not a brief: nothing in it goes into a script without a full brief.

## Before you start
1. Read `AGENTS.md` (guardrails), `strategy/strategy-2027.md` §2–§3, and `docs/fact-check-log.md` (reuse facts already verified; don't re-research them without reason).
2. If `research/briefs/<slug>.md` exists, update it rather than starting over, and note what changed.
3. If the topic or scope is unclear, ask at most two questions. Otherwise proceed and state your scope assumptions in the brief.

## Step 1 — Scope
Write, in plain English:
- **The viewer's question** in one sentence (what they'd type into YouTube).
- **The one outcome**: what the viewer can do or decide after watching.
- **In scope / out of scope.** One video = one outcome. Park everything else under "For later videos".

## Step 2 — Find sources (primary first)
Use web search and fetch. Record the URL, publisher, document date and the date you accessed it.

| Tier | Use for | Examples |
|---|---|---|
| **1. Primary** | The facts | Legislation (EUR-Lex, legislation.gov.uk), official regulator/standards-body pages and guidance (European Commission / AI Office, ICO, NIST, ISO's own pages, IAPP's public Body of Knowledge) |
| **2. Expert secondary** | Explaining, dating, cross-checking | Named law firms, Big 4, recognised research bodies — always labelled *secondary* |
| **Excluded** | — | Vendor marketing, SEO listicles, unattributed blogs, forums, AI-generated summaries, anything paywalled you can't actually read |

Rules:
- A claim the video depends on needs a **Tier 1** source, or two independent Tier 2 sources marked *secondary-only*.
- **Never invent** article numbers, clause numbers, control IDs, dates, statistics or quotes. If you can't find it, write `[NOT FOUND]`.
- **ISO standards are copyrighted:** describe them from ISO's public pages and reputable summaries, in your own words. No quoting ISO text.
- **Never use IAPP training material** (licensed). The public AIGP Body of Knowledge is fine.
- If a source can't be opened, say so — don't summarise it from memory.
- For anything that changes (regulation, deadlines, prices, versions), search specifically for changes in the last 12 months.

## Step 3 — Extract and grade claims
For each key claim: the claim in one sentence → source ID and section/page → type (primary/secondary) → confidence:
- **Verified** — stated in a Tier 1 source you read.
- **Secondary-only** — two independent Tier 2 sources agree; no Tier 1 found.
- **Disputed** — sources disagree (explain in section 6 of the brief).
- **Unverified** — keep only if useful, clearly marked; it must not reach the script.

## Step 4 — Write the brief
Use the structure in `references/brief-template.md` exactly. Plain English, short paragraphs, UK spelling. Target 1,500–3,000 words. Cite inline as `[S1]`, `[S2]`.

## Step 5 — Self-check (fix before finishing)
- [ ] Every claim in "Key facts" has a source ID and section/page.
- [ ] No article/clause numbers, dates or figures that aren't in a cited source.
- [ ] "Recent changes" was actively searched, not assumed.
- [ ] No ISO text quoted; no IAPP training content; nothing about HMRC/DWP.
- [ ] "Verify before filming" lists every claim the video's argument depends on, each with a direct link.
- [ ] Status line says **Draft — not yet verified by Nomso**.

## Step 6 — Finish
1. Save to `research/briefs/<slug>.md`.
2. Add any newly verified, reusable facts to `docs/fact-check-log.md` (claim, source, date checked).
3. Reply with: the bottom line in 3 bullets, how many claims are Verified / Secondary-only / Disputed / Unverified, the verify-before-filming list, and anything you couldn't find.
4. Suggest a commit message, e.g. `Add research brief: <topic>`.

A brief becomes usable only when Nomso has worked through the verify list and changed the status to **Verified by Nomso (date)**.
