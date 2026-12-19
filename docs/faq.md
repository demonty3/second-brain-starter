# Questions and fixes

## Questions

**Does anything leave my computer?**
No. The kit makes no network calls. The notes are files in your home folder, and the git history it starts is local. Claude reads the notes the same way it reads any file you work on.

**How is this different from Claude Code's built-in memory?**
Built-in memory belongs to the folder a session started in, so what Claude learns in one project is not there in the next. The brain is one folder that every session, in every project, checks.

**Will it fill up with rubbish?**
The test is built to stop that: three questions, all of which must be yes, and most sessions write nothing. If a note is not earning its place, say "tidy the brain" or delete it.

**Does it slow sessions down or use my allowance?**
A little. Reading a small index is a few kilobytes. Past about 20 KB Claude stops reading the whole index and searches instead.

**Can I keep the brain somewhere else?**
Yes: `bash install.sh ~/Documents/brain`. Run the installer again with a new path to move where Claude looks; move the folder yourself first.

**Can I use it on two computers?**
The brain is a git repository, so you can push it to a private remote and pull it on the other machine, then run the installer there. The kit does not set this up, and you should keep the remote private.

**Can I delete the starter notes?**
Yes. They are marked `origin: starter-kit`. Remove the note and its line in `BRAIN.md`.

**Does it work with other coding agents?**
The notes are plain markdown, so anything can read them. The hooks and the skill are written for Claude Code.

## Fixes

**Claude does not mention the brain.**
Quit Claude Code fully and open it again; hooks and instructions load at the start of a session. Then check that `~/.claude/CLAUDE.md` contains a block between `<!-- second-brain:start -->` and `<!-- second-brain:end -->`. If it is missing, run the installer again.

**The installer says python3 was not found.**
On a Mac, run `xcode-select --install`, then run the installer again. On Linux, install `python3` from your package manager.

**The installer says settings.json is not valid JSON.**
It changed nothing in that file. Ask Claude to fix `~/.claude/settings.json`, then run the installer again.

**The end-of-session check keeps asking.**
It asks once per session, when two or more files were edited and nothing was written to the brain. To make it rarer, open `~/.claude/hooks/brain-writeback.sh` and raise `MIN_FILES`. To switch it off, remove the `brain-writeback.sh` entry under `Stop` in `~/.claude/settings.json`.

**The checker prints FAIL lines.**
Each line says which note and what is wrong. Ask Claude to "fix what the brain checker reports".

**I want to undo everything.**
`bash ~/second-brain-starter/uninstall.sh`. Your notes stay; delete `~/brain` yourself if you want them gone. Backups of every file the installer changed sit beside the originals as `.bak-<time>`.
