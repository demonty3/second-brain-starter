---
type: learning
projects: []
date: 2026-07-15
origin: starter-kit
---

# Tools that 'install a skill' often change global Claude settings too

An installer that says it adds a skill may also write to `~/.claude/CLAUDE.md` and `~/.claude/settings.json`, which every session shares, and may add extra programs.

**Why:** one skill installer Harry ran in July 2026 did three things, and only one was "add a skill": it also installed a second program and created a global instructions file.

**How to apply:** before running any installer for a skill, plugin or connector, copy `~/.claude/CLAUDE.md` and `~/.claude/settings.json` somewhere safe and compare afterwards. (This starter kit's own installer makes those backups for you and says what it changed.)
