---
type: learning
projects: []
date: 2026-10-27
origin: starter-kit
---

# A session that explores with the shell never loads the project's own rules

A project's own `CLAUDE.md` reaches Claude only when a file in that folder is opened with the Read, Write or Edit tools. Looking around with shell commands (`cat`, `grep`) does not load it. A session started elsewhere can write into a project without ever seeing that project's rules.

**Why:** in Harry's setup a session started from the home folder did a whole task by shell and produced something the project's rules forbid. The rules loaded only when the first file was written, after the damage.

**How to apply:** before writing anything inside a project folder, open its `CLAUDE.md` with the Read tool, even if the shell has already shown you what you need.
