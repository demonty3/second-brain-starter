# What this kit touches, and how to report a problem

## What the installer changes

`install.sh` is the only file that changes your computer. It:

| Does | Where |
|---|---|
| Creates the brain folder and copies the starter notes | `~/brain`, or the folder you name |
| Copies the skill and its tidying guide | `~/.claude/skills/second-brain/` |
| Copies two hook scripts | `~/.claude/hooks/brain-recall.sh`, `brain-writeback.sh` |
| Registers those two hooks | `~/.claude/settings.json` (`SessionStart` and `Stop`) |
| Adds one marked block of text | `~/.claude/CLAUDE.md` |
| Starts a local git history | inside the brain folder |

It backs up every existing file before changing it, as `<name>.bak-<time>` beside the original. It does not use `sudo`, does not install software, and does not delete anything.

## What it never does

- **No network.** Neither the installer, the hooks nor the checker makes a network call. Nothing is uploaded and there is no telemetry.
- **No reading beyond its job.** The end-of-session hook reads the current session's transcript to count which files were edited. It keeps nothing and sends nothing.
- **No blocking.** Both hooks fail open: if anything goes wrong they exit quietly and the session carries on.

## Your notes are yours to protect

Over time the brain will hold real decisions about your work. Treat the folder like any private document: think before putting it in a shared cloud folder, and keep any git remote private. Do not ask Claude to store passwords, keys or tokens in it.

## Reporting a problem

For a bug, [open an issue](https://github.com/demonty3/second-brain-starter/issues). For anything that could harm someone who installs the kit, use GitHub's private reporting instead: the **Security** tab of this repository, then **Report a vulnerability**. Please do not post it publicly first.
