# Decision Log

Every decision, numbered, with the reason. **Add new ones at the bottom.** Never delete — mark superseded decisions with ~~strikethrough~~ and point to the replacement.

| # | Date | Decision | Why |
|---|---|---|---|
| D1 | 5 Dec 2026 | Shelve the /teach-based SaaS idea for now (revisit in 12+ months) | Content liability, upkeep of a verified source library, competition; build the audience first |
| D2 | 5 Dec 2026 | YouTube channel in AI governance / GRC + practical AI, no hype | Real market demand + my BA-and-builder angle |
| D3 | 5 Dec 2026 | The channel is a proof engine for career/consulting, not the business itself | YPP thresholds doubling; career payoff is the most certain |
| D4 | 5 Dec 2026 | Every video ships a usable artifact (template, checklist, register, mapping) | Lead magnet + differentiation + job portfolio |
| ~~D5~~ | 5 Dec 2026 | ~~Talking-point beats, never a script~~ → **superseded by D20** | Too hard for a first-time on-camera presenter |
| D6 | 5 Dec 2026 | Use an existing editing kit (Herk Edit Kit) instead of building a custom editor | Avoid over-engineering |
| D7 | 5 Dec 2026 | Visual-cue sheet generated **after** transcription, not before filming | Cues placed by meaning on the real transcript; pre-written trigger phrases won't match |
| D8 | 5 Dec 2026 | One /teach workspace per broad domain, not per video | /teach is stateful; one mission per workspace |
| D9 | 5 Dec 2026 | Platform priority: YouTube long-form → LinkedIn → newsletter → YouTube Shorts → Reels/TikTok (auto-repost only) | Buyers, hiring managers and clients are on LinkedIn |
| D10 | 5 Dec 2026 | Launch pair: "ISO 42001 vs AIGP vs NIST AI RMF" + "What the EU AI Act Digital Omnibus changed" | Search demand + shows primary-source discipline |
| D11 | 5 Dec 2026 | AIGP first (target end of Season 1), then ISO/IEC 42001 Lead Implementer in H2 2027 | Free training at work; breadth then implementation depth |
| D12 | 5 Dec 2026 | Season 1 cadence: one long-form video every 2 weeks, planned on ~12 of 16 personal hours/week | Video 1 alone may take 15–25h; avoid burnout |
| D13 | 5 Dec 2026 | Hard boundary between employer time and the channel: work hours = AIGP study only; all channel work on own time, devices and accounts; no IAPP licensed material in content | Protects my job; avoids licensing issues |
| D14 | 5 Dec 2026 | AIGP Body of Knowledge is the coverage map for Season 1, but videos stay practitioner-framed, not exam prep | Keeps the direction; avoids competing with exam trainers |
| D15 | 6 Dec 2026 | Audience: primary = professionals newly handed AI governance; secondary = career movers; guest = AI builders. Persona is a filter, not a fence | One audience serves all four goals |
| D16 | 6 Dec 2026 | Public identity: channel "Nomso Okere" (@nomsookere), tagline "AI governance, implemented.", LinkedIn "Chinomso (Nomso) Okere" | Personal brand transfers to career and consulting; links name to credentials and papers |
| D17 | 6 Dec 2026 | 2027 strategy v1.0 (`strategy/strategy-2027.md`) — **pending my confirmation** | Single reference to hold direction |
| D18 | 7 Dec 2026 | AIGP exam self-funded as a non-member (USD799, includes first 2-year maintenance fee); buy in February after the annual BoK refresh; sit by end of March. Revisit IAPP membership later | Cheapest route (~USD145 less in year one); exam must be sat within a year of purchase |
| D19 | 7–9 Dec 2026 | Gear: Samsung Galaxy S23 Ultra + DJI Mic Mini 2 (2 TX kit, ~£89, USB-C, no adapter) + Elgato Key Light Neo (~£60–£90) + phone tripod; Blackmagic Camera app; record 4K at 25fps | Lean; audio straight into the phone video; 25fps avoids UK mains-light flicker |
| D20 | 8 Dec 2026 | Scripts in my voice: voice memo → script; written for speaking; recorded in 30–90s segments; Videos 1–5 fully scripted, 6–10 partly scripted, then bullets when ready; laptop teleprompter. Never publish what I couldn't explain without the script | I'm new to recorded speech; scripts remove the biggest bottleneck |
| D21 | 8 Dec 2026 | Two content routes: **A Research-first** (topic → research-brief → video-package) and **B Learn-first** (topic → /teach → research-brief seeded with /teach sources and learning records → video-package). If I can't judge the brief, go learn-first | Synthesising scattered official information is core value; /teach becomes the depth tool |
| D22 | 8 Dec 2026 | Research 3–5 weeks ahead of publishing; keep 2–3 topics ready; swap rather than rush; ~1h per video verifying key sources myself | Removes the "do I wait until I understand it?" bottleneck; protects credibility |
| D23 | 8 Dec 2026 | Video format: full-frame hook/intro/close; body with me in a side picture-in-picture box and visuals filling the frame; visuals reuse cheat-sheet sections and document screenshots | Professional look; more forgiving on camera; keeps editing load sane |
| D24 | 11 Dec 2026 | Launch slip rule: if Video 1 isn't ready to standard by 30 Dec, publish Fri 8 Jan and shift the schedule a week. 1 Jan is a soft launch; LinkedIn announcement Mon 4 Jan | Quality over a date; first working day gets more attention |
| D25 | 11 Dec 2026 | **This repo is the single source of truth.** Built locally first, pushed to a **private** GitHub repo once settled. The Claude Project is retired to a pointer note | Long-term project; continuity; full history; works with any model |
| D26 | 11 Dec 2026 | **Model-agnostic setup:** `AGENTS.md` holds all AI instructions; `CLAUDE.md` only imports it; Antigravity reads `AGENTS.md` and `.agents/skills/` natively; Gemini CLI via `.gemini/settings.json`; skills in open Agent Skills format in `.agents/skills/`, linked into `.claude/skills` by `setup.ps1` (Windows junction). No `GEMINI.md` | One set of instructions and skills for Claude and Gemini; nothing drifts |
