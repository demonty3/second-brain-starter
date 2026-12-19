---
type: learning
projects: []
date: 2026-12-19
origin: starter-kit
---

# A backup named CLAUDE.md is read as live instructions

Claude Code loads a `CLAUDE.md` it finds in a folder it is working in. A backup, snapshot or draft saved under that name is not inert: it speaks with the same authority as the real one.

**Why:** a backup script in Harry's setup saved a copy of his global instructions as `CLAUDE.md` inside a snapshots folder. Weeks later the copy was out of date and contradicted the real file, and sessions working in that folder were reading both. The loading behaviour is from Claude Code's documentation and an audit's reading; it was not tested by experiment.

**How to apply:** never keep a copy of an instruction file as `CLAUDE.md` or `AGENTS.md` inside a folder sessions work in. Give it a name that does not load, such as `CLAUDE.snapshot.md` or `CLAUDE.md.bak-2026-12-19`.
