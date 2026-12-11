# Nomso Okere — AI governance, implemented.

The working repo for my AI governance YouTube channel and personal brand (2027 onwards): strategy, decisions, research briefs, scripts, free artifacts, and the AI skills that help produce them.

**Private repo.** It holds plans and drafts, not published content.

## Start here
| If you want to… | Open |
|---|---|
| Know where things stand right now | `strategy/context.md` |
| See why something was decided | `strategy/decisions.md` |
| Understand the plan for the year | `strategy/strategy-2027.md` |
| See how a video gets made | `docs/content-pipeline.md` → `docs/production-system.md` |
| Check whether a fact is verified | `docs/fact-check-log.md` |
| Give an AI assistant its instructions | `AGENTS.md` (all tools read this) |

## Folder map
```
strategy/            context (status), decisions log, 2027 strategy
docs/                pipeline, production, fact-check log, career background
.agents/skills/      shared AI skills (research-brief, video-package)
research/briefs/     one research brief per topic
videos/NNNN-slug/    one folder per video: packaging, script, cheat-sheet, notes
artifacts/           free templates/checklists published with videos
learning/            /teach workspace(s)
reviews/             quarterly season reviews
archive/             superseded docs, original Gemini conversation
```

## One-time setup (Windows)
1. Open PowerShell in this folder.
2. Run: `powershell -ExecutionPolicy Bypass -File .\setup.ps1`
   - links Claude Code's skills folder to the shared one
   - initialises git and makes the first local commit
3. Open the folder in Claude Code, Antigravity or VS Code.

## Working with AI tools
- **Claude Code** — open this folder; `CLAUDE.md` loads `AGENTS.md`.
- **Antigravity (Gemini)** — open this folder; it reads `AGENTS.md` and `.agents/skills/` directly.
- **Gemini CLI** — `.gemini/settings.json` points it at `AGENTS.md`.
- **Any other model** — paste or attach `AGENTS.md` and `strategy/context.md` first.

## Rules of the repo
- Never commit footage, renders, secrets or personal contact details (see `.gitignore`).
- Raw footage lives outside the repo, e.g. `%USERPROFILE%\Videos\nomso-okere-footage\`.
- Decisions go in `strategy/decisions.md`; status in `strategy/context.md`.
- Commit after each working session with a plain message.
