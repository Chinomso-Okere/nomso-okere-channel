# Project Context — Current Baseline & Status

_Living 1-page status. Updated 13 Dec 2026 (editing environment installed & verified; `D38–D40`)._

Related: [strategy-2027.md](strategy-2027.md) (clean strategy) · [decisions.md](decisions.md) (full decision history) · [../docs/career-background.md](../docs/career-background.md) (background & credentials).

## Snapshot
- **Nomso Okere** (Chinomso Okere, MBCS) — Business Analyst + applied AI researcher (2026 IEEE co-author on multi-agent evaluation), based in Glasgow, UK. Currently a UK civil servant (HMRC, HEO Review Officer).
- **Goal:** Build a value-packed, hype-free YouTube channel (**@nomsookere — "AI governance, implemented."**) connecting hands-on AI builds/evals (`Claude Code`, `Promptfoo`, `Inspect`) with official governance standards, supporting a move into AI governance / AI assurance and future consulting.
- **Credentials plan:** Studying AIGP via HMRC's free training (work hours only; exam self-funded after the Feb BoK refresh — D18), then ISO/IEC 42001 Lead Implementer later in 2027.
- **Gear & PC:** Samsung Galaxy S23 Ultra (4K 25fps, Blackmagic Camera) + DJI Mic Mini 2 (USB-C) + Elgato Key Light Neo + OBS Studio `33.0.3` + `FFmpeg 9.1` + `herk-edit-kit` (external at `C:\Users\okere\AI_ENGINEERING_PROJECTS\herk-edit-kit`). Laptop: AMD Ryzen 7 5700U (no NVIDIA GPU), 15.4 GB RAM (close heavy apps before rendering).

## Where we are right now (13 Dec 2026)
- **Baseline reset done (`D37`):** Retired the heavy pre-launch rulebook, fixed weekly hour caps, single-project lock, and forced countdowns. You set the pace and topic order.
- **Editing stack installed & benchmarked (`D38–D40`):** `FFmpeg/ffprobe 9.1`, `OBS Studio 33.0.3`, external footage folder (`%USERPROFILE%\Videos\nomso-okere-footage\0000-edit-test`), and `herk-edit-kit` (`npm ci`, `npm run setup`, 11/11 `npm test` passing, Chrome Headless Shell installed) are ready outside this repo. An 8.0s 1080p `draft` demo rendered in `17.5s` (no video/audio streams yet).
- **Video 1 picked:** *7 Ways AI Apps Fail Safety & Governance Checks (And How to Test Them)* — draft research brief saved at [research/briefs/7-ways-ai-apps-fail-safety-governance.md](../research/briefs/7-ways-ai-apps-fail-safety-governance.md). Zero code build needed so you can focus on camera, mic, lighting, and your first edit test.
- **Video 2/3 option ready:** *ISO 42001 vs AIGP vs NIST AI RMF* brief is already drafted at [research/briefs/iso42001-vs-aigp-vs-nist-ai-rmf.md](../research/briefs/iso42001-vs-aigp-vs-nist-ai-rmf.md) whenever you want to publish it next.
- **Production:** Nothing filmed yet; video lights did not arrive on 12 Dec, so the phone + mic + lighting test is waiting on lights. `herk-edit-kit` is open in VS Code with Claude Code ready for API key setup and custom style prototyping.

## Simple Next Steps (Your Pace)
1. **Configure & brand `herk-edit-kit` (in VS Code + Claude Code inside `herk-edit-kit`):**
   - Add `ELEVENLABS_API_KEY` (with `speech_to_text` access) to `C:\Users\okere\AI_ENGINEERING_PROJECTS\herk-edit-kit\.env` (`D39`).
   - Scaffold `style-library\03-nomso-editorial\` (`new-style.mjs`), drop 3–6 screenshots from 2–4 inspiration channels into `references/`, generate **4–6 targeted HTML prototypes** matching `channel-voice.md` (`#F8FAFC` / `#0F766E` / `#B45309`, bottom 20% clear), preview in `npx hyperframes preview`, and lock `DESIGN.md` + `tokens.css` + 6–8 core cards (`D40`) + `build-registry.mjs`.
2. **Gear test (once video lights arrive):** Plug DJI Mic Mini 2 into S23 Ultra + Blackmagic Camera (4K 25fps, locked exposure/focus/white balance) under Key Light Neo and confirm clean audio and exposure.
3. **Edit dry run (`0000-edit-test`):** Record a 60–90s clip (using the **"cut that"** spoken retake cue + space around head/shoulders for PiP), run `herk-edit-kit` end-to-end (`transcribe-elevenlabs.mjs` → `cut-silences` → `cut-mistakes` → `nomso-editorial` PiP + audio loudness polish), verify 25fps/audio sync and bottom-20% safe zone, and save settings to `docs/editing-lessons.md`.
4. **Verify Video 1 brief:** Open the primary links in Section 11 of `research/briefs/7-ways-ai-apps-fail-safety-governance.md`, mark it `Verified by Nomso (<date>)`, and record a 5–10 min voice memo explaining the 7 points in your own words.
5. **Package, film & ship Video 1:** Run `video-package` → rehearse → film in short segments → edit → publish when ready.
6. **Housekeeping before launch:** Ensure HMRC outside-interests declaration is in place; claim matching LinkedIn custom URL; push this repo to a private GitHub repo (`D25`) when convenient.

## Open Decisions (Whenever Ready)
- [ ] Pick 2–4 inspiration channels and lock the `03-nomso-editorial` style & 6–8 core cards in `herk-edit-kit` (`D40`).
- [ ] Decide where Video 2+ build code will live (recommended: a separate repo outside this one).
- [x] Live ICO and OWASP pages checked 13 Dec 2026 and brief updated (`F1`–`F3`, `F11`, `F12`); Nomso still needs to read the Section 11 links and sign off.
- [ ] Confirm you are happy with `strategy-2027.md` v2.0 (`D37`).
