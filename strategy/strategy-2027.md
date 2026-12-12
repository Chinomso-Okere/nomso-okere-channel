# 2027 Strategy — Nomso Okere

_"AI governance, implemented."_
_Version 1.2 (pending my confirmation — D17, updated D34–D36) · drafted 6 Dec 2026 · updated 12 Dec 2026: Direction B — AI Assurance & Evals (D34–D36) · next review: end of Season 1 (early April 2027)._

**What this document is:** the one place I reopen when I'm unsure what to do, or whether to carry on. It answers: what am I doing, for whom, and how will I know it's working?
**What it isn't:** a content calendar, scripts or production details (see `docs/production-system.md`), or a revenue plan.

---

## 1. Positioning

**Direction (fixed for 2027):** I'm becoming the AI governance practitioner who shows how it actually gets implemented — from the official source to working controls — for the people who have to do it.

**The test for every video, in one sentence (D34):**
> I build or run real AI workflows, try to break them with recognised evals, and show the exact controls and audit evidence needed to govern them — using official sources.

**Positioning statement:**
> For technical governance practitioners and responsible AI builders, I build and test real AI systems on screen — using recognised evaluation tools (`Promptfoo`, UK AISI `Inspect`, OWASP lists) — and translate failure logs into working controls, risk registers, and audit evidence grounded in official sources (NIST AI RMF, ISO/IEC 42001, EU AI Act, and UK ICO/assurance). Unlike law-firm briefings and certification courses, I test real systems. Unlike most AI build or AppSec channels, I cross from code failure modes into governance accountability. From a business analyst and published AI evaluation researcher, not a lawyer or career commentator.

**Why I'm credible (proof points):**
- 6+ years as a business analyst: requirements → controls, process maps → AI lifecycle, stakeholder sign-off → governance forums.
- Applied AI researcher: co-author of a 2026 IEEE paper on evaluating AI outputs in high-stakes settings. Evaluation is where governance meets reality.
- Public-sector review and fraud-and-error work: evidence, auditability, legislative requirements.
- Builds working tools with Claude Code; MBCS; AIGP in progress, ISO/IEC 42001 Lead Implementer to follow.

**Honesty line (always):** practitioner learning and building in public — not a lawyer, not legal advice. Papers described exactly as their status allows.

---

## 2. Audience

**Core lens (D34):** Treat **approvers** and **builders** as one overlapping technical-governance audience per video rather than alternating between two disconnected channels. Every video walks the same bridge: *how the system works → where it fails → what eval/control proves it → what the official rules require.*

| Tier | Who | Role |
|---|---|---|
| **Joint main: approvers** | Professionals newly handed AI governance responsibility: privacy, risk, compliance, operations, BAs, PMs | Learn what to ask for, check and sign off |
| **Joint main: builders** | People building with AI tools (Claude Code, agents, open-source models), including non-developers | Learn to build AI that can be tested, controlled and trusted |
| Secondary | People moving into an AI governance career | Served by watching the work being done. No career-advice videos planned |
| Not for | Hype seekers, people wanting legal advice, exam crammers | — |

**Filter, not a fence:** every video must cross from mechanics or testing into governance accountability — never pure AppSec or generic coding tutorials without the risk/control payoff, and never dry framework theory disconnected from real systems.

**What builders are struggling with:** "it works, but is it safe to use?" — data leaks, prompt injection, untested outputs, and no idea which rules apply.

**What approvers are struggling with:**
- "Where do I even start?" — no inventory, no policy, no owner.
- Too many frameworks (EU AI Act, ISO 42001, NIST AI RMF) and no idea which apply.
- Leadership wants AI adopted quickly *and* safely; they're stuck in the middle.
- Often coming from privacy and building AI governance on top of existing privacy work.
- Information is scattered across long official documents — they need it pulled together, verified, in plain English, with templates and examples.

**The kind of things they search for** (illustrative, not measured volumes): "how to start AI governance", "AI policy template", "AI risk assessment", "AI inventory", "ISO 42001 explained", "EU AI Act high risk", "NIST AI RMF explained", "AI vendor assessment".

---

## 3. Goals and 2027 milestones

Order of payoff: **career → consulting readiness → products → ad income.** The channel is the proof engine, not the business.

| Quarter | Career & credentials | Content & brand | Consulting readiness |
|---|---|---|---|
| **Q1 (Jan–Mar)** | AIGP studied and sat by end of March; LinkedIn refocused | Season 1 shipped (7 videos, 7 artifacts), including one AI system built, tested and assessed; newsletter live | HMRC declaration in place |
| **Q2 (Apr–Jun)** | Start applying for AI governance roles (internal and external); first real governance practice (approved work project or pro bono) | Season 2: governance-in-practice; first series that clearly works | Portfolio page: videos + artifacts + paper |
| **Q3 (Jul–Sep)** | ISO/IEC 42001 Lead Implementer course + exam | Season 3: ISO 42001 implementation series | First anonymised case study (if real practice exists) |
| **Q4 (Oct–Dec)** | AI governance role secured or in final stages | Season 4: EU AI Act high-risk run-up (2 Dec 2027) | Test one paid offer **only if** HMRC approval and my role allow |

---

## 4. Content strategy

### Pillars (D30, D34)
1. **Build, break & prove it (at least half)** — build or run fictional AI systems with Claude Code and open-source models; stress-test them with recognised tools (`Promptfoo`, UK AISI `Inspect`, OWASP lists); turn test failures into working controls and audit evidence.
2. **Architecture-to-risk & failure-mode explainers (~30%)** — plain-English breakdowns of how AI systems work (memory, RAG, agents), how they fail safety/compliance checks, and what official sources (NIST, ISO 42001, EU AI Act, UK ICO) actually require, every claim cited.
3. **Governance in practice (~20%)** — practical approval packs, risk registers, vendor checks, and Monday starter artifacts grounded in the systems tested. Later: anonymised case studies.

**Package with searchable problems, deliver Direction B inside.** Use search/browse hooks viewers actually click (*"I built an AI hiring tool — then tried to break it"*, *"7 ways AI apps fail safety & governance checks"*, *"Is my AI high-risk?"*) — never dry academic titles, Claude Code hype, tool reviews, or "make money with AI".

### Formats
- **Explainer** (10–14 min): progressive whiteboard/diagram mechanics or failure-mode + tool-stack walkthrough, ending in governance controls.
- **Build & Eval** (12–18 min): screen-led, runs a concrete system + eval/red-team test, ends with a working artifact or evidence pack. The default format.
- **Walkthrough** (8–12 min): a realistic classification, evidence-mapping, or sign-off scenario taken step by step.
- **Look (D23):** full-frame hook/intro/close; body with me in a side picture-in-picture box and visuals filling the frame.
- **Reference patterns (D35 — inspiration only):** external channels (e.g. Sean Chen, Rob Shocks, Manan Vora, Prabh Nair, Cole Medin, Nate Herk, Data with Baraa, Jeff Su, ByteByteGo, IBM Technology) are styling/structural references only. In practice, lean on 1–2 patterns and make the delivery my own — favouring progressive HTML diagrams and real test transcripts over heavy bespoke animation.

### Rules
- Every video ships an **artifact** (template, checklist, register, decision tree, mapping).
- Every factual claim has a **citation** to a primary source (via the research brief); regulations are rechecked the week of filming.
- **Practitioner framing, not exam framing.** The AIGP domains are my coverage map, not my titles.
- **Scripts in my voice (D20):** voice memo → script; Videos 1–5 fully scripted, 6–10 partly scripted, then bullets when ready. Never publish what I couldn't explain without the script.
- **One system per season, carried across videos (D31)** — not a new project each time. Only show what I could explain without the script.
- **Say exactly what a build proves (D33):** "tested for these risks, in this use", never "safe", "compliant" or "NIST certified". See section 9.
- **Research 3–5 weeks ahead (D22);** keep 2–3 topics ready; swap rather than rush.

### 12-month topic map
Season 1 covers AIGP **Domains I–II** (foundations; laws, standards and frameworks), with early build videos touching III–IV. Season 2 follows **Domains III–IV** (governing development; governing deployment and use). Season 3 follows ISO/IEC 42001. Season 4 follows the EU AI Act high-risk deadline.

**Season 1 (Jan–Mar) — "Build it, break it, prove it"** _(publish Fridays, every 2 weeks; D36)_
Season system: **an AI hiring assistant that screens CVs**, for a fictional company, using made-up CVs (kept intentionally lean — one core Python pipeline reused across Videos 3–7).
| # | Date | Working title | Pillar | Artifact | AIGP link |
|---|---|---|---|---|---|
| 1 | 1 Jan | ISO 42001 vs AIGP vs NIST AI RMF: which actually matters for your organisation? _(locked, D29; close reframed for Direction B)_ | Explain | "Which framework applies?" comparison sheet | II.D |
| 2 | 15 Jan | I built an AI inventory and risk register with Claude Code | Build & Eval | Inventory + risk register template | I.C |
| 3 | 29 Jan | I built an AI hiring assistant — then tried to break it | Build & Eval | "Try to break it" failure checklist (OWASP) | Domain III |
| 4 | 12 Feb | Testing an AI system properly: Promptfoo & UK AISI Inspect in practice | Build & Eval | AI evaluation & red-team plan template | Domain III |
| 5 | 26 Feb | From red-team logs to governance controls (NIST Measure & Manage) | Build & Eval | Eval-to-control mapping & risk log | I.C / Domain III |
| 6 | 12 Mar | Is my AI high-risk? Checking it against the EU AI Act & UK ADM rules | Explain | Classification decision tree + UK/EU dates | II.C / IV.A |
| 7 | 26 Mar | Would a regulated company approve my AI? Controls & the 30-day evidence pack | Build & Eval / Practice | Approval evidence pack + 30-day starter checklist | I.B / Domains III–IV |

**Swap rule:** if the inventory tool isn't working by **Sun 3 Jan**, swap Video 2 with the standalone fallback **"You've just been handed AI governance: your first 30 days"** (scan already drafted) and run the inventory build later or fold it into Video 5.
Slip rule: if a cycle slips, **drop a video rather than cram.** Five good videos beat seven rushed ones. (Launch slip rule: D24.)

**Season 2 (Apr–Jun) — "Governing AI in practice"** _(outline)_
New season system: **an AI agent**, its memory/tool-use mechanics, privacy/retention risks, and controls · assessing someone else's open-source project against NIST AI RMF, UK ICO/assurance, and EU AI Act readiness · 7 ways AI apps fail safety & governance checks (and free tools that catch them) · human oversight that actually works · monitoring after go-live · GDPR and AI: DPIA → AI impact assessment mapping · an AI use policy people will follow · buying AI: vendor due diligence.

**Season 3 (Jul–Sep) — "Implementing ISO/IEC 42001"** _(outline)_
What an AI management system really is · scoping it · building the risk process · controls and the Statement of Applicability · internal audit readiness · build: one control mapping across ISO 42001, NIST AI RMF and the EU AI Act.

**Season 4 (Oct–Dec) — "Ready for the high-risk deadline"** _(outline)_
High-risk obligations by role · technical documentation in practice · post-market monitoring · readiness checklist build · first anonymised case study · year-in-review.

Seasons 2–4 are outlines; each is finalised at the review before it starts.

---

## 5. Platforms

| Platform | Job | Per long-form video |
|---|---|---|
| YouTube long-form | Search, depth, the portfolio | 1 video |
| LinkedIn | Network, jobs, clients | 2 posts + 1 carousel from the cheat-sheet |
| Email newsletter | The audience I own | 1 issue with the artifact download |
| YouTube Shorts | Discovery for the main channel | 1–2 cuts |
| Reels / TikTok | Optional | Auto-repost only |
No new platform in 2027 unless a quarterly review approves it.

---

## 6. Operating rhythm

- **Seasons:** Q1–Q4 of 2027, roughly 12 weeks each, with a review in the last week of each quarter (saved in `reviews/`).
- **Cadence:** one long-form video every 2 weeks (7 per season). Weekly only when a video takes <10h end to end and editing takes <4h.
- **Time:** 10h/week AIGP study in work time (separate); 16h/week personal, **planned on 12**. Wednesday evening is a standing buffer.
- **Two-week cycle:** see `docs/production-system.md`.
- **Parking lot:** new ideas, tools and platforms go in a list, not into the current season.

---

## 7. Scorecard

### Inputs — I judge myself on these
| Measure | Per season target |
|---|---|
| Long-form videos published | 7 (minimum 5) |
| Artifacts published | 1 per video |
| LinkedIn posts | 12+ |
| Newsletter issues | 1 per video |
| Shorts | 7+ |
| Conversations with GRC practitioners (calls, coffees, meaningful DMs) | 6+ |
| Credential study on plan | Yes / no |

### Results — I watch these, I don't judge myself on them
Search impressions (trend), average view duration, subscribers, newsletter subscribers, LinkedIn followers and profile views, inbound messages (jobs, collaborations, questions).

**Rough expectations, not targets** (guesses for a niche professional channel — recalibrate at the first review with real data):
- End of Season 1: tens to low hundreds of subscribers; first newsletter sign-ups; first inbound messages.
- End of 2027: what matters is a growing trend, a body of 25+ cited videos and artifacts, and inbound career/collaboration conversations — not a subscriber number.

---

## 8. Review rules

**Quarterly review (about 90 minutes, last week of each quarter):**
1. Scorecard: inputs vs target.
2. Results trend: best and worst videos by impressions and retention.
3. Audience signals: comments, questions, DMs — what do people ask for?
4. Decide changes (only within the allowed layer) and log them in `strategy/decisions.md`.
5. Finalise next season's topics.

**Rules agreed in advance:**
| Situation | Response |
|---|---|
| Inputs below 70% of target | A capacity problem, not a strategy problem: cut scope (fewer videos, simpler edits), keep quality |
| Inputs at 80%+ but results flat for **two seasons** (impressions, newsletter and conversations all flat) | Change formats, titles, packaging and topic choice. **Not the domain or the direction** |
| One topic clearly outperforms | Turn it into a mini-series next season |
| Tempted to switch to hype topics or a new niche | Not allowed in 2027 |
| Tempted to go weekly early | Only when the efficiency test in section 6 is met |
| Illness, work pressure or life event | Pause up to 4 weeks with a stated return date; never "quietly stop" |

What may change when: **direction** — not in 2027 · **strategy** (audience, platforms, topic map, credentials) — at quarterly reviews · **tactics** (titles, thumbnails, tools, formats) — any time.

---

## 9. Guardrails

- **Civil Service:** channel and newsletter declared to HMRC before launch; paid work only with approval. Never discuss HMRC/DWP systems, cases, data or internal AI use. Keep commentary on UK regulators and government bodies (ICO, UK AISI, DSIT) strictly factual and practical under the Civil Service Code — no political opinion. Personal devices and accounts only; no channel work in work time.
- **Sources:** primary sources first; every claim cited; regulatory facts rechecked before filming; corrections pinned publicly when needed.
- **Licensed material:** no IAPP training content (or other paid course material) reproduced in videos or sources. ISO text summarised in my own words, never shown.
- **Honesty:** practitioner learning in public; not legal advice; credentials and papers stated exactly.
- **Builds (D33):** fictional companies and made-up data only; never tax, benefits or other government casework. Other people's projects: check the licence, test only my own copy, report security flaws privately to the maintainer before any video. Call EU AI Act work a "readiness review": the answer depends on the system's use and my role, not just its code.
- **No hype:** banned phrases in the channel-voice reference (`.agents/skills/video-package/`); no "make money with AI".

---

## 10. Risks and responses

| Risk | Early warning | Response |
|---|---|---|
| Burnout | Using the Wednesday buffer every week; dreading the weekend | Drop to 5 videos that season; simplify edits |
| Builds overrun | Still coding in recording week; API/eval suites bloated | Keep one tiny system per season (`D31`), cap eval/red-team test sets (`numTests: 5`, small synthetic CVs), alternate heavy eval episodes with control-mapping walkthroughs, and use the swap rule |
| Slow growth | Flat impressions after 6+ videos | Follow the review rules; improve titles/thumbnails first |
| Public factual mistake | Correction in comments | Pin a correction, fix the artifact, thank the person — it builds trust |
| Conflict with work | Any concern raised by HMRC | Pause and resolve before publishing anything further |
| Regulation changes after filming | New guidance or amendments | Pinned update; consider a short follow-up video |
| AIGP not passed first time | — | Retake; content continues unchanged |
| Tool rabbit holes | Spending channel hours on tooling, not videos | Parking lot; automate only after a step has hurt three times |
| Comparison / imposter feelings | Watching bigger channels instead of making mine | Judge inputs, not results; reopen this document |

---

_Related: `strategy/context.md` (status) · `strategy/decisions.md` (decisions) · `docs/production-system.md` (how videos get made) · `docs/fact-check-log.md` (verified facts) · `docs/career-background.md` (who I am)._
