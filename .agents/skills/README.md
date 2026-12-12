# Shared skills

Skills in the open Agent Skills format: one folder per skill, each with a `SKILL.md` (YAML frontmatter + instructions).

- Antigravity and Gemini CLI read this folder directly.
- Claude Code reads it through `.claude/skills`, a link created by `setup.ps1`.
- Any other model: open the relevant `SKILL.md` and follow it.

| Skill | Status | Purpose |
|---|---|---|
| `research-brief/` | v1 (12 Dec 2026) | Topic → verified research brief in `research/briefs/` |
| `video-package/` | v1 (12 Dec 2026) — includes `references/channel-voice.md` | Brief and/or /teach workspace + voice memo → packaging, script, cheat-sheet, artifact outline in `videos/` |
