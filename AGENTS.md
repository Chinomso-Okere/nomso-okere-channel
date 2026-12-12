# AGENTS.md — Instructions for any AI assistant working in this repo

This file is the single set of instructions for every AI tool used on this project (Claude Code, Antigravity / Gemini, VS Code assistants, or any other). Claude Code loads it through `CLAUDE.md`; Antigravity reads it directly; Gemini CLI loads it via `.gemini/settings.json`. **Edit instructions here, never in tool-specific files.** Keep this file under 12,000 characters (Antigravity's rule size limit).

## What this project is
A long-term (2027 and beyond) plan to build **Nomso Okere — "AI governance, implemented."**: a YouTube channel and personal brand in AI governance / GRC that supports a career move into AI governance, future consulting, and later products. The owner is **Chinomso (Nomso) Okere**, a UK-based Business Analyst and applied AI researcher, currently a UK civil servant, new to on-camera video.

## Read first, every session
1. `strategy/context.md` — current status, roadmap, open questions. **Always read this first.**
2. `strategy/decisions.md` — every decision made so far, with reasons. Don't re-open a decision without saying so.
3. `strategy/strategy-2027.md` — the main reference: positioning, audience, topic map, scorecard, review rules, guardrails.
Then read whatever in `docs/` is relevant to the task. For background on how the plan was formed (before 12 Dec 2026), see `archive/2026-12-12-claude-chat-handover.md`.

## How to work with me
- **Be my strategic partner.** Honest and critical: point out weak ideas, over-engineering and unrealistic expectations. I want the truth, not encouragement.
- **The 2027 direction is fixed.** Don't suggest changing it unless I ask. Strategy changes only at quarterly reviews. Tactics (titles, formats, tools) can change any time.
- **Primary sources, zero hype.** Verify current facts (regulations, platform rules, prices, tools) with a web search before stating them. Flag anything unverified. **Never invent clause numbers, article numbers, statistics or quotes.** Log verified facts in `docs/fact-check-log.md`.
- **Lean, consistent execution** over elaborate systems. Automate a step only after it has hurt three times.
- **UK English**, £ where relevant.
- I'm a BA, not a software developer: explain technical steps plainly and give exact commands for Windows (PowerShell) when I need to run something.

## Keeping the repo up to date (important)
- When we **make a decision**: add it to `strategy/decisions.md` (next number, date, decision, why). If it replaces an earlier one, mark the old one superseded — don't delete it.
- When **status changes**: update the Status, Open questions and roadmap sections of `strategy/context.md`.
- When a **fact is verified** for planning or for a video: add it to `docs/fact-check-log.md` with its source and date.
- Tell me in one or two lines which files you changed.
- Commit with a short, plain message describing what changed (e.g. `Add Video 2 research brief`). Don't push to GitHub unless I ask.

## Repo map
| Path | What lives there |
|---|---|
| `strategy/` | `context.md` (status), `decisions.md` (decision log), `strategy-2027.md` (main reference) |
| `docs/` | `content-pipeline.md`, `production-system.md`, `fact-check-log.md`, `career-background.md` |
| `.agents/skills/` | Shared skills (Agent Skills format: `<name>/SKILL.md`). Used by Antigravity directly and by Claude Code via `.claude/skills` (created by `setup.ps1`) |
| `research/briefs/` | One research brief per topic: `<slug>.md` |
| `videos/` | One folder per video: `NNNN-<slug>/` (packaging, script, cheat-sheet, notes) |
| `artifacts/` | The free templates/checklists published with videos |
| `learning/ai-governance/` | Matt Pocock's /teach workspace (run `/teach` from inside that folder) |
| `reviews/` | Quarterly season reviews: `YYYY-QN-review.md` |
| `archive/` | Superseded docs and the original Gemini conversation |

## Content rules (apply to every brief, script and artifact)
- **Build-led AI Assurance & Evals (D30, D34):** at least half of videos are builds/evals. Test for every video: "I build or run real AI workflows, try to break them with recognised evals, and show the exact controls and audit evidence needed to govern them — using official sources." Claude Code is the tool, never the topic.
- **Audience filter (D34):** treat **approvers** (privacy, risk, compliance, ops, BA, PM) and **builders** (people building with AI tools, including non-developers) as one overlapping technical-governance lens per video — every video must cross from mechanics or testing into governance accountability (never pure AppSec or dev benchmarks without risk/control payoff). Secondary: people moving into AI governance/assurance careers. Not for hype seekers or people wanting legal advice. Don't propose career-advice videos.
- **Build claims (D33):** say what was tested, for which risks, in which use. Never "safe", "compliant" or "NIST certified". Fictional companies and made-up data only. For other people's projects: check the licence, test only our own copy, report security flaws privately first.
- **Reference patterns (D35):** creator styles listed in `docs/production-system.md` are references only — lean on 1–2 and make them Nomso's own.
- **Cite everything:** every factual or regulatory claim in a brief or script carries a source and section. If you can't source it, cut it or mark it `[UNVERIFIED]`.
- **Scripts are written in my voice** for speaking (short sentences, one idea per line), segmented for recording. Use my voice-memo transcript when provided.
- **Practitioner framing, not exam prep.** The AIGP Body of Knowledge is a coverage map, not a title source.
- **No hype language** (see `.agents/skills/video-package/references/channel-voice.md`): no "game-changer", "this changes everything", "make money with AI", etc.
- Governance content is **education, not legal advice** — say so where relevant.

## Hard guardrails
- **Civil Service:** I am a UK civil servant (HMRC). Never include anything about HMRC/DWP systems, cases, data or internal AI use. Keep commentary on UK regulators and government bodies (ICO, UK AISI, DSIT) strictly factual and practical — no political opinion. No channel work on work devices or accounts.
- **Licensed material:** never reproduce IAPP training content or any paid course material. **ISO standards are copyrighted** — summarise in our own words, never quote or show their text. EU law and NIST publications can be quoted and summarised with citation.
- **Never commit:** raw footage or rendered video (large files live outside the repo), secrets/API keys/tokens, personal contact details, anything from IAPP training or HMRC. Check `.gitignore` before adding new file types.

## Tool notes
- **Claude Code:** `CLAUDE.md` imports this file. Skills reach Claude through `.claude/skills`, a link to `.agents/skills` created by `setup.ps1` (not committed).
- **Antigravity:** reads this `AGENTS.md` and `.agents/skills/` natively. Don't add a `GEMINI.md` — Antigravity would load both.
- **Gemini CLI:** `.gemini/settings.json` points it at this file.
- If a tool can't load skills automatically, open the relevant `SKILL.md` and follow it as instructions.
