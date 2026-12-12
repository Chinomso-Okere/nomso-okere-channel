---
name: video-package
description: Turn a verified research brief (and/or the /teach workspace) plus Nomso's voice-memo transcript into a ready-to-record video kit in videos/NNNN-<slug>/ — packaging, a segmented script in his voice, a cheat-sheet and an artifact outline. Use when asked to script, package or prepare a video.
---

# video-package

Produce everything Nomso needs to rehearse and record one video. The script must sound like him, carry only facts from the brief, and be easy to record in short segments.

## Inputs
- **Brief:** `research/briefs/<slug>.md` (required unless working from the /teach workspace only).
- **Video number + slug**, e.g. `0001-iso42001-vs-aigp-vs-nist` → folder `videos/0001-iso42001-vs-aigp-vs-nist/`.
- **Voice-memo transcript** (strongly recommended): `videos/NNNN-<slug>/voice-memo.md` or pasted. If missing, ask for it once. If Nomso says go ahead without it, proceed and mark the script `DRAFT — no voice memo; expect more rewriting`.
- **Format:** Explainer (default), Build or Walkthrough — see `strategy/strategy-2027.md` §3.
- **Scripting level** (D20): Videos 1–5 **full**; 6–10 **partial** (hook, intro, close and transitions written out; body as bullets); 11+ **bullets**, unless Nomso says otherwise.

## Before you start
1. Read `AGENTS.md`, `references/channel-voice.md`, the brief, and `strategy/strategy-2027.md` §2.
2. **Check the brief's status.** If it isn't "Verified by Nomso", stop and say so. Only continue if Nomso explicitly asks for a draft; then put `DRAFT — BRIEF NOT YET VERIFIED` at the top of every output.
3. **No new facts.** Every factual statement in the outputs must come from the brief, with its source ID. If the script needs a fact the brief doesn't have, flag it as `[NEEDS SOURCE]` — don't fill the gap from memory.

## Outputs (all in `videos/NNNN-<slug>/`)

### `01-packaging.md`
- **Search intent:** the exact question the viewer types.
- **3 title options:** under 65 characters, clear, no clickbait, no hype words. Mark your recommendation.
- **Thumbnail idea:** one focal point plus at most 4 words (don't repeat the title).
- **Description draft:** a two-line hook, a "free resource" line (link placeholder), chapters placeholder, sources list (from the brief), the disclaimer from `channel-voice.md`.

### `02-script.md`
Header: format, target length, scripting level, estimated word count (≈140 spoken words per minute; explainer 10–14 min ≈ 1,400–1,950 words).

Structure:
1. **Hook** (≤30s, full frame): the viewer's problem, what they'll get from the video, and proof (a source or artifact).
2. **Intro** (≤20s, full frame): one honest line on who Nomso is (see `channel-voice.md`) and what's covered.
3. **Body** (picture-in-picture): segments following section 4 of the brief, including:
   - a **"Where people get tripped up"** segment (from brief section 7), with one pause-and-think question;
   - a **practical "what to do on Monday"** segment (brief section 8).
4. **Close** (full frame): recap the one outcome, point to the free resource, tease the next video.

Segment format (every segment):
```
### S03 — <segment name>   (~60s)
FRAME: PiP | VISUAL: <cheat-sheet section id / document screenshot / diagram>
CITE: [S2] §x, [S4]
One sentence per line.
Short sentences.
Each line break is a natural pause.
```
- Segments run 30–90 seconds (about 70–200 words) so each can be recorded on its own.
- **Voice:** reuse Nomso's own phrases and examples from the voice memo. Apply the rules and AI-tell list in `channel-voice.md`.
- **Partial or bullet level:** write the hook, intro, transitions and close out in full; write body segments as 3–6 talking-point bullets with their CITE and VISUAL.
- End the file with **Rehearsal notes**: terms to pronounce (see glossary), likely stumbles, and lines that are long on purpose.

### `03-cheatsheet.html`
- A single self-contained HTML file (inline CSS, no external fonts or scripts). Palette and type from `channel-voice.md`.
- Two uses: (a) **16:9 sections**, each `<section id="...">` sized to read well when screen-recorded as a PiP visual; (b) clean **A4 print** for the free download (`@media print`).
- Content: the key comparison/table/steps from the brief, a "common mistake" callout, a **sources footer** (from the brief) and the disclaimer.
- No ISO text. No claims that aren't in the brief.

### `04-artifact-outline.md`
The free resource (from brief section 9): purpose, who it's for, exact structure (columns/sections/questions), how to use it in 3 steps, suggested format (spreadsheet / doc / PDF), and source links. Nomso builds the final version into `artifacts/`.

### `notes.md`
A production checklist for this video: brief verified · voice memo · script rehearsed twice · recorded (date) · edited · thumbnail · scheduled (date) · LinkedIn posts · newsletter · Shorts · fact recheck in the week of filming. Plus space for "what to improve next time".

## Self-check (fix before finishing)
- [ ] Every factual line has a CITE that exists in the brief's sources; no `[NEEDS SOURCE]` left unflagged.
- [ ] Word count fits the target length.
- [ ] No banned phrases or AI tells (`channel-voice.md`).
- [ ] Disclaimer present in the description and on the cheat-sheet.
- [ ] Nothing about HMRC/DWP; no ISO text quoted; no IAPP training content.
- [ ] Every body segment has a VISUAL that exists in the cheat-sheet or a named document/diagram.

## Finish
Reply with: the recommended title, script length (words / minutes), number of segments, any `[NEEDS SOURCE]` flags, and the three lines you think Nomso will find hardest to say naturally. Suggest a commit message, e.g. `Add video kit: 0001 <slug>`.
