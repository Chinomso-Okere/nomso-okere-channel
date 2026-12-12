# Production System

Principle: **start lean; tools serve the publishing rhythm.** Automate a step only after it has hurt three times.
Content pipeline (research-brief, /teach, video-package, scripts): see `docs/content-pipeline.md`.

## Where things live
| What | Where |
|---|---|
| Skills | `.agents/skills/research-brief/`, `.agents/skills/video-package/` (Claude Code sees them via `.claude/skills`, linked by `setup.ps1`) |
| Research briefs | `research/briefs/<slug>.md` |
| Video kits | `videos/NNNN-<slug>/` — `01-packaging.md`, `02-script.md`, `03-cheatsheet.html`, `04-artifact-outline.md`, `notes.md` |
| Published free artifacts | `artifacts/` |
| /teach workspace | `learning/ai-governance/` |
| **Raw footage, renders, audio** | **Outside the repo**, e.g. `%USERPROFILE%\Videos\nomso-okere-footage\NNNN-<slug>\`. Never committed. |
Personal devices and accounts only — never the work laptop (D13).

## My skills — scope (v1)
**research-brief** — input: topic, target viewer, optional /teach `RESOURCES.md` + `learning-records/`. Output `research/briefs/<slug>.md`: primary sources only; every key claim with source + section; recent changes; where sources disagree; common misunderstandings; what isn't settled; "verify before filming" list.

**video-package** — input: brief and/or /teach workspace, plus my voice-memo transcript. Outputs in `videos/NNNN-<slug>/`:
1. `01-packaging.md` — search intent, 3 titles (<65 chars, no clickbait), thumbnail idea (≤4 words)
2. `02-script.md` — script in my voice, segmented for recording, with `[CITE: …]` markers and on-screen visual notes per segment; scripting level per the staged plan (D20)
3. `03-cheatsheet.html` — print-friendly, 16:9-recordable, sources footer
4. `04-artifact-outline.md` — the free template/checklist to build
Plus a channel-voice reference (tone, banned hype phrases, "not legal advice") and a citation self-check.

**v2 (Q1 2027):** visual-cue sheet generated after transcription (transcript + script → cues placed by meaning), in the editing kit's own format.

## Video format (D23)
- **Hook + intro:** full-frame talking head.
- **Body:** presenter shrinks to a picture-in-picture box at the side; the main frame shows visuals — cheat-sheet sections, diagrams, official-document screenshots, screen recordings, simple motion graphics.
- **Close:** back to full frame.
- I'm still speaking on camera throughout (segment recording + scripts make this manageable; being small on screen is more forgiving). Every body segment needs a visual — **reuse cheat-sheet sections and document screenshots rather than custom animation for every line**, or editing time explodes.
- To verify in Week 2: that Herk Edit Kit / HyperFrames can produce the PiP layout cleanly. Frame shots with space around me so the 4K footage crops well into the box.
- Build videos: mostly screen recording + voice, with PiP optional.

## Editing
- **Herk Edit Kit** (github.com/nateherkai/herk-edit-kit, MIT, built on HyperFrames): transcript-driven cuts, mistake review before removal, captions, motion graphics. Needs Node 22+, Git, FFmpeg/ffprobe, Chrome/Chromium. Install it **outside this repo** (it's a separate tool). Use as-is first; adapt its brand files to my colours/fonts. (Take concepts from Nick Saraev's Claude Code editing course, `5C_l4yBFeq8`, without building a custom editor pre-launch — D35.)
- Alternative: **video-use** (browser-use/video-use) — needs an ElevenLabs API key (small running cost).
- Always approve the cut list before rendering. Keep `docs/editing-lessons.md` with rules learned.
- Calibrate silence-trim settings on my own 60–90s test clip first; confirm phone footage constant frame rate (25fps) and OBS audio sync.
- Fake second camera angle: record 4K, export 1080p, punch-in ~115–120% on key points (full-frame sections).
- Visual style: calm, editorial whiteboard; lean on progressive HTML diagrams and citation cards rather than heavy bespoke motion graphics; no bouncy captions or flashy transitions; keep bottom 20% of frame clear.

## Repurposing (per long-form video)
- LinkedIn: 2–3 text posts + a carousel from the cheat-sheet
- Newsletter: video + artifact download
- YouTube Shorts: 1–2 cuts (discovery)
- Reels/TikTok: auto-repost only

## Gear — decided kit (D19; arriving 12 Dec 2026)
| Item | Pick | Approx. price | Why |
|---|---|---|---|
| Camera | **Samsung Galaxy S23 Ultra** (own phone), rear main camera | £0 | USB-C; supported by Blackmagic Camera for Android |
| Mic | **DJI Mic Mini 2 (2 TX + 1 RX + charging case)** — included USB-C phone adapter | ~£89 | Clip-on wireless; audio straight into the phone video; second transmitter for interviews later |
| Light | **Elgato Key Light Neo** (includes monitor mount) | ~£60–£90 | Soft, edge-lit, USB-powered; stand (~£35) only if needed |
| Phone support | Phone tripod / desk stand with phone clamp, eye-level height | ~£20–£30 | Stable framing at eye level |
| Teleprompter | Laptop screen, narrow script column just under the phone lens | £0 | Upgrade only if test clips show off-lens reading |
| Software | **Blackmagic Camera** (lock exposure, white balance, focus; select the external mic), OBS Studio (screen capture) | Free | Consistent look across cuts |

### S23 Ultra recording settings (starting point — confirm in the test clip)
- **4K (UHD) at 25fps.** UK mains is 50Hz, so 25fps avoids flicker from room lighting; don't use 8K.
- Rear main camera. Lock exposure, focus and white balance in Blackmagic Camera.
- Confirm the app is recording from the DJI receiver, not the phone's built-in mic.
- Landscape, eye level, space around me for PiP crops.
- Watch storage and heat on long segments; move footage to the laptop footage folder after each session.

Not buying now: dynamic USB mic + boom arm, second light, reflector, mirrorless camera (not before ~Video 15), dedicated teleprompter.
Room tips: face the light; soft furnishings reduce echo; record a 10-second room-tone clip each session.

## Schedule (Season 1, from Jan 2027)
Budget: 10h/week work-time AIGP study (separate) + 16h/week personal for the channel, planned on ~12h.
Cadence: **one long-form video every 2 weeks** (D12). Research/learning runs **3–5 weeks ahead** of publishing (D22). Go weekly only when a video takes <10h end to end and editing <4h.

**Two-week cycle (personal time only):**
| | Week A — research, script, prep | Week B — record, edit, ship |
|---|---|---|
| Mon eve (2h) | research-brief for a *future* video + verify sources | LinkedIn post 1 + newsletter draft |
| Tue eve (2h) | Voice memo + video-package → script for *this* video | Edit review: approve cuts, fix visuals |
| Wed eve | **Off (buffer)** | **Off (buffer)** |
| Thu eve (2h) | Cheat-sheet + artifact build | Thumbnail, title, description; schedule |
| Fri eve (2h) | Rehearse script aloud; fix stumbles | Shorts cuts + LinkedIn post 2 |
| Sat (3h) | Prepare visuals for body segments | Record in segments + screen recordings |
| Sun (3h) | /teach session if a Route B topic is coming, or rest | Rough edit with kit; publish/schedule |
≈ 14h planned per week at most, with Wed as a standing buffer. Commit the repo at the end of each session.

- Video 1 will realistically take 15–25 hours; ~9–10 hours/video is a target for around Video 5.
- Keep 2–3 topics researched ahead; check analytics once a week (Sunday).

## Reference videos for style (D35 — references only; verify links before use)
These are **reference patterns only** — in practice, lean on 1–2 and make the style my own, always ending in AI governance/assurance rather than generic AppSec or pure dev benchmarks. Save screenshots into `docs/style-refs/` — AI tools can't watch YouTube links.
- **Visual/pacing:** Nate Herk (editing workflow), Data with Baraa (progressive diagram building), Jeff Su (calm framing for business viewers), ByteByteGo (consistent visual grammar), IBM Technology (unhurried whiteboard pacing, AI security).
- **Explainer/architecture patterns:** Sean Chen (`072eNztI06k`, whiteboard mechanics + controlled comparison), Rob Shocks (`TpQQXLCioDg`, failure-mode walkthrough + defensive tool stack), Manan Vora (security trust boundaries), Prabh Nair (NIST/ISO mapped to architecture), Cole Medin (split diagram + live trace).
