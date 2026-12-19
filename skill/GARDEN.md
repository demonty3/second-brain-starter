# Tidying the brain

Notes go stale without anyone editing them: a tool is removed, a routine stops, an arrangement ends, and the note still says it is live. A link checker cannot see that. A reader can. This is the reading pass.

The brain is at `__BRAIN_DIR__`. Run this when the user asks ("tidy the brain", "garden the brain", "check the brain is still true"). Once a month is plenty.

## What to check

Notes in `decisions/` and `entities/` with `status: active` or `partially-superseded`, and learnings with no status, that describe something live: an installed tool, a setting, a scheduled job, a file path, a supplier, a working arrangement. Skip notes that only record a lesson or a verdict; those are history by nature.

Read each claim against the thing itself, on this computer or by asking the user:

- tools, skills, plugins and hooks: `ls ~/.claude/skills`, `~/.claude/settings.json`, the installed apps
- files and folders a note names: `ls`
- anything outside the computer (a person's role, a contract, a price): ask, do not guess

## What to do with a finding

- **Never delete a note. Never rewrite a verdict or its reasons.**
- A note whose subject is gone: set `status: historical` and start its line in `BRAIN.md` with `HISTORICAL (<what changed, date>):`.
- A note that is partly wrong: write a short new decision that names the stale part and what is true now, with `supersedes: "[[old-note]]"`. Set the old note to `status: partially-superseded` with `superseded-by: "[[new-note]]"`.
- A broken `[[link]]`: point it at the note it plainly means, or write it as plain text.
- Act only on what you checked in this pass. If a claim cannot be checked, leave the note alone and list it.
- At most 8 changed notes in one pass. If there are more, fix the clearest 8 and list the rest.

## Finish

1. Run `python3 __BRAIN_DIR__/_tools/validate-brain.py` and fix what it reports.
2. Commit: `git -C __BRAIN_DIR__ add -A && git -C __BRAIN_DIR__ commit -q -m "brain: tidy <date>"` (skip if the brain is not a git repository).
3. Tell the user in a few lines: how many notes you checked, what you changed and why, what you could not check, and anything that needs their decision. Do not ask them to read the notes.
