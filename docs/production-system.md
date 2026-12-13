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
- **Herk Edit Kit** (`github.com/nateherkai/herk-edit-kit`, MIT, built on HyperFrames `0.7.109`): installed outside this repo at `C:\Users\okere\AI_ENGINEERING_PROJECTS\herk-edit-kit` (`Node v24.22.1`, `FFmpeg/ffprobe 9.1`, `Chrome Headless Shell` ready; `npm test` 11/11 passing). **Keep pinned to `hyperframes@0.7.109` (`docs/SETUP.md`) — do not upgrade blindly.**
- **Transcription (`D39`):** Use **ElevenLabs Scribe** (`ELEVENLABS_API_KEY` in `herk-edit-kit\.env`) via `node scripts/transcribe-elevenlabs.mjs` (extracts a local mono 16 kHz MP3 via FFmpeg and uploads audio only); OpenAI `whisper-1` (`OPENAI_API_KEY`) is backup. Skip local `WhisperX` and Modal/Hetzner cloud offloading pre-launch (`D38`).
- **Cutting & spoken cue (`D38`):** Run `cut-silences` first (`0.55s` pause threshold), then review-gated `cut-mistakes` on the silenced timeline. Use the spoken retake cue (**"cut that"** + pause + repeat the whole line) while recording, and always approve the cut list before rendering. Keep `docs/editing-lessons.md` with rules learned.
- **Custom brand style (`D40`):** Override `herk-edit-kit`’s dark-canvas/sizzle defaults (`MOTION_PHILOSOPHY.md`) with a custom style pack at `style-library/03-nomso-editorial/` (`new-style.mjs` + `build-registry.mjs`), seeded from 2–4 inspiration channel screenshots in `references/` and our palette (`#F8FAFC`, `#FFFFFF`, `#0F172A`, `#0F766E`, `#B45309`). Prototype 4–6 options in HyperFrames Studio rather than 500, then lock `DESIGN.md`, `tokens.css`, and 6–8 reusable core cards (including `D23` side PiP).
- Alternative: **video-use** (`browser-use/video-use`) — needs an ElevenLabs API key (small running cost).
- Calibrate silence-trim settings and gentle FFmpeg audio loudness normalisation on my own 60–90s test clip first (`0000-edit-test`); confirm phone footage constant frame rate (25fps) and OBS (`33.0.3`) audio sync.
- **Hardware note:** Laptop has an AMD Ryzen 7 5700U (no NVIDIA GPU) and **15.4 GB RAM** (`8.0s` 1080p `draft` demo rendered in `17.5s` with no video/audio tracks). Close heavy browser tabs/apps before running `standard`-quality HyperFrames renders on real footage.
- Fake second camera angle: record 4K, export 1080p, punch-in ~115–120% on key points (full-frame sections).
- Visual style: calm, editorial whiteboard; lean on progressive HTML diagrams and citation cards rather than heavy bespoke motion graphics; no bouncy captions or flashy transitions; keep bottom 20% of frame clear.

## Repurposing (per long-form video)
- LinkedIn: 2–3 text posts + a carousel from the cheat-sheet
- Newsletter: video + artifact download
- YouTube Shorts: 1–2 cuts (discovery)
- Reels/TikTok: auto-repost only

## Gear — decided kit (D19; lights pending delivery as of 13 Dec 2026)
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

## Pace & workflow (D37)
You set the pace — let real experience across your first few videos tell you whether weekly, biweekly, or monthly fits best. Aim for **research-first** (`research-brief` → optional `/teach` only if a concept feels unclear → voice memo → `video-package` → record in short segments → edit → publish/repurpose). Commit the repo at the end of a working session.

## Reference videos for style (D35 — references only; verify links before use)
These are **reference patterns only** — in practice, lean on 1–2 and make the style my own, always ending in AI governance/assurance rather than generic AppSec or pure dev benchmarks. Save screenshots into `docs/style-refs/` (or `herk-edit-kit\style-library\03-nomso-editorial\references\`) — AI tools can't watch YouTube links.
- **Visual/pacing:** Nate Herk (editing workflow), Data with Baraa (progressive diagram building), Jeff Su (calm framing for business viewers), ByteByteGo (consistent visual grammar), IBM Technology (unhurried whiteboard pacing, AI security).
- **Explainer/architecture patterns:** Sean Chen (`072eNztI06k`, whiteboard mechanics + controlled comparison), Rob Shocks (`TpQQXLCioDg`, failure-mode walkthrough + defensive tool stack), Manan Vora (security trust boundaries), Prabh Nair (NIST/ISO mapped to architecture), Cole Medin (split diagram + live trace).
