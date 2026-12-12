# Handover: claude.ai planning chat → Claude Code (12 Dec 2026)

_Written at the point of switching from the claude.ai "Youtube" Project chat (5–12 Dec 2026) to working in this repo. The chat is closed from here; this file carries the context that isn't obvious from the decisions log. **Current status always lives in `strategy/context.md`; decisions in `strategy/decisions.md`.**_

## How we got here (one paragraph)
A Gemini conversation (`archive/2026-12-gemini-conversation-monetizing-teach-skill.pdf`) proposed monetising Matt Pocock's /teach skill, first as a SaaS, then as a YouTube content engine. Claude fact-checked it (several Gemini statistics couldn't be verified — see `docs/fact-check-log.md`), shelved the SaaS (D1), and moved the discussion up from tactics to strategy: the channel is a **proof engine** for a career move into AI governance, then consulting, then products — ad income last (D3). We then settled audience (D15), identity (D16), credential path (D11, D18), time budget (D12), gear (D19), and redesigned the pipeline around research briefs and scripts in Nomso's voice (D20–D23) after he flagged that recording on camera was his biggest challenge. On 11 Dec the project moved from the Claude Project into this repo (D25–D26).

## What was kept, changed or dropped from the Gemini plan
| Gemini idea | Outcome |
|---|---|
| /teach-powered SaaS for regulated niches | Shelved for 12+ months (D1) |
| YouTube channel in AI governance, BA + builder angle | Kept — core of the plan |
| "teach-to-youtube" companion skill | Replaced by `research-brief` + `video-package` (D21) |
| Talking points, never scripts | Reversed — full scripts in Nomso's voice for Videos 1–5 (D20) |
| brand.json + pre-filming visual-cue JSON with trigger phrases | Dropped — cue sheet comes *after* transcription (D7); use the editing kit's own brand format |
| Build a custom Claude editing pipeline | Use Herk Edit Kit as-is first (D6) |
| Weekly publishing, 9 h/week | Biweekly, planned on 12 of 16 personal hours (D12) |
| Unverified stats (112% demand, RPM 10–28, 300k stars, course prices) | Not to be used on camera |
| Gear list | Kept with changes: clip-on DJI Mic Mini 2 instead of a desk mic (D19) |

## Things that are easy to forget
- **Nomso is a UK civil servant (HMRC).** Guardrails in `AGENTS.md` are non-negotiable. He's handling the outside-interests declaration with his manager — don't track or draft it.
- **IAPP AIGP training is via HMRC's learning platform** — licensed; never use its content. Exam is self-funded (non-member, buy in Feb after the annual refresh — D18).
- **He undersells himself.** He's a BA *and* a published applied AI researcher (IEEE co-author, AI evaluation). Avoid "no CS degree" framings (`docs/career-background.md`).
- **He wants honest, critical input**, not encouragement — and lean execution over elaborate systems.
- **New to recording on camera.** Expect the first videos to take longer; protect the slip rule (D24) and the 20 Dec go/slip checkpoint (D27).
- **Persona is a filter, not a fence** (D15): broad topics are fine if they're useful to the professional newly handed AI governance.
- **SilverPath AI** (his LinkedIn URL) is an existing business — out of scope; he'll refocus LinkedIn.
- **Antigravity (Gemini) is also used** in this repo. Keep instructions in `AGENTS.md`, never in tool-specific files.

## Open threads at handover
1. **Video 2 slot (15 Jan) — decide by Mon 14 Dec (D29).** Proposal: move "Your first 30 days" into slot 2; push the Digital Omnibus video back. Method: research-brief **scan mode** on both topics → `/grill-me` on the choice → log the decision.
2. **Video 1 brief** (`research/briefs/iso42001-vs-aigp-vs-nist-ai-rmf.md`) is a draft: Nomso verifies section 11 and passes the three-follow-up test by **Wed 16 Dec** (D27). Big finding: NIST released a draft successor to the AI RMF ("SI RMF 2.0") on 9 Dec 2026 — comments to 8 Feb 2027; describe neutrally.
3. **Strategy v1.0** still pending Nomso's confirmation (D17) — not a blocker.
4. **Week 2 practice** (14–20 Dec): Blackmagic Camera, Herk Edit Kit, 5–10 throwaway takes, teleprompter test, **PiP test edit**.
5. **Push to private GitHub** once the local repo has settled (D25) — suggested by end of Week 2 for an off-machine backup.
6. **After Video 1 is recorded:** one capped hour borrowing hook formulas / title-thumbnail checks from youtube-agent-skill (D28).

## Claude Project status
The claude.ai "Youtube" Project holds a frozen snapshot (as of 11 Dec) plus `README-MOVED.md`. Nomso to update the Project's custom instructions to point here. Nothing new goes into the Project.
