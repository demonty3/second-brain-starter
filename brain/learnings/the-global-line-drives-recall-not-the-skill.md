---
type: learning
projects: []
date: 2026-11-13
origin: starter-kit
---

# The instruction line in the global CLAUDE.md does the work; the skill is the manual

What makes a session check the brain is the short block in `~/.claude/CLAUDE.md`, which loads into every session. The skill holds the detail (note format, the test) but is rarely loaded on its own. New notes are mostly modelled on existing notes.

**Why:** two with-and-without tests in Harry's setup (Nov 2026, 20 runs): sessions read the index, searched, and wrote a correctly formed note whether or not the skill was available. In 12 runs where the skill was offered, it was loaded in none.

**How to apply:** never delete the second-brain block from the global file when tidying. Keep existing notes well formed, because they are the template the next note is copied from.
