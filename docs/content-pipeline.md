# Content Pipeline: Research, /teach and Scripts

_Updated 11 Dec 2026 for the repo (D20–D22, D25–D26)._

## The big picture
Two skills of my own plus Matt Pocock's /teach:
- **research-brief** (`.agents/skills/research-brief/`) — pulls scattered official material on a topic into one verified brief in `research/briefs/<slug>.md`.
- **/teach** (Matt Pocock) — the **depth tool**: teaches *me* a topic properly when I need foundations. Workspace: `learning/ai-governance/`.
- **video-package** (`.agents/skills/video-package/`) — turns a brief and/or the /teach workspace, plus my voice memo, into titles, hook, **script in my voice**, cheat-sheet and the free artifact outline, in `videos/NNNN-<slug>/`.

Rule that never changes: **never publish something I couldn't explain without the script** (test: can I answer three follow-up questions off the cuff?).

## Two routes (D21)
| | Route A — Research-first | Route B — Learn-first |
|---|---|---|
| Use when | I already know the basics, or the topic is news/updates (e.g. EU AI Act Digital Omnibus changes) | The topic is new to me and I couldn't judge whether a brief is right (e.g. ISO 42001 management systems) |
| Flow | topic → **research-brief** → (optional /teach on any gaps) → voice memo → **video-package** → rehearse → record → edit | topic → **/teach** (foundations) → **research-brief**, seeded with /teach's `RESOURCES.md` and `learning-records/` → voice memo → **video-package** → rehearse → record → edit |
| Start this far before publish | ~3 weeks | ~4–5 weeks |
Choosing rule: **if I can't tell whether the brief is right, go learn-first.**

In Route B, the brief starts from the sources /teach already vetted, adds the latest guidance and changes, and uses my learning records to find what viewers will struggle with.

## Research lag and topic bank (D22)
- Research/learn **3–5 weeks ahead** of the publish date; never in the same week.
- Keep **2–3 topics researched and ready** at all times. If a topic hasn't sunk in, swap in a ready one and push the hard one back.
- Budget ~1 hour per video to open the key sources myself and confirm every claim the video depends on. AI research can be confidently wrong.
- Copyright: EU law and NIST can be quoted and summarised; **ISO text is copyrighted — summarise in my own words, never show it on screen**; never use IAPP training material.

## Scripts (D20)
- **Voice memo first:** talk the topic through for 5–10 minutes as if to a colleague → transcribe → video-package tightens it into a script that keeps my phrasing.
- **Written for speaking:** short sentences, one idea per line, line breaks as pauses.
- **Record in segments:** one section at a time, 30–90 second takes; the editing kit removes mistakes. When stumbling on a line, say **"cut that"**, pause, then repeat the whole line cleanly (`D38`) so mistake detection finds the retake accurately.
- **Staged plan:** Videos 1–5 fully scripted · Videos 6–10 scripted hook/intro/close/transitions + bullets for explanations · then bullets wherever I'm ready.
- **Teleprompter:** start free — script in a narrow column on the laptop just under the phone lens; buy a phone teleprompter only if test clips show obvious off-lens reading.
- **Rehearse:** read aloud twice; rewrite any line I stumble on.

## Using /teach (depth tool)
Install: `npx skills@latest add mattpocock/skills --skill=teach`, then type `/teach` from inside `learning/ai-governance/`. Docs: https://www.aihero.dev/skills-teach

### Workspace files (created where /teach is run)
| File | Purpose |
|---|---|
| `MISSION.md` | Why I'm learning; every other file depends on it |
| `RESOURCES.md` | Vetted sources it teaches from (also seeds research-brief in Route B) |
| `lessons/0001-*.html` | Numbered, self-contained lessons, one win each |
| `reference/*.html` | Compressed cheat-sheets, tables, glossaries |
| `learning-records/*.md` | What I've shown I understand + misconceptions (feeds "where people get tripped up") |
| `assets/*` | Shared styles/components |
| `NOTES.md` | My teaching preferences |
One mission per workspace → one workspace per broad domain (`learning/ai-governance/`). A genuinely different domain gets its own folder under `learning/`.

### Steps
1. **Mission interview** → `MISSION.md`. No level test, so state prior knowledge and gaps in the first message. Keep the mission domain-wide; include "explain clearly to non-specialists".
2. **Sources** → `RESOURCES.md`. Remove blogs and vendor marketing posing as authoritative.
3. **Lessons** (several short sessions). Next session: open fresh and type `/teach next lesson for <topic>`.
4. **Say confusions out loud** so they land in learning records; ask /teach to log misconceptions if thin.
5. **Reference sheet** — ask for comparison/summary sheets; they become cheat-sheet material.
6. **Decide when done** (no exit criteria): can I explain the video's scope for 10 minutes without notes? Verify clause numbers and control IDs against sources.

### Known /teach limitations (per AI Hero docs)
- No level assessment → may assume knowledge; state level up front.
- No exit criteria → I decide when a topic is done.
- Quiz position bias → correct answer often option A; don't over-trust quiz scores.
- Fabrication risk, especially precise procedures/notation → verify against sources.
- No spaced-review scheduling.
- Quality varies with model and effort level; higher effort helps.
- Skill is still evolving → my skills must read whatever files exist, not hard-code names.
- /teach is installed per tool; if using Antigravity, check it's available there or run /teach sessions in Claude Code.
