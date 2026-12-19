# Changelog

What changed in each version, newest first. Updating never touches your notes.

## 0.2.0 (19 December 2026)

Added
- "Tidy the brain": a guide Claude follows to read notes about live things against reality and retire the stale ones, without deleting anything.
- `brain.base`, a table view of every note for people who open the brain in Obsidian, and a guide to browsing in Obsidian.
- Five more starter notes: corrections must reach every copy; a name match is not an identification; a report of done is not the file; a backup named `CLAUDE.md` loads as instructions; give a new tool a review date. New installs only.
- A Gotchas section in the skill, from real failures.
- The checker now reports the size of the index and says when it passes the 20 KB line.
- An automated test (`tests/smoke.sh`) that runs on macOS and Linux on every change.
- Documentation: how it works, questions and fixes, what the installer touches.

Changed
- The readme was rewritten.
- The installer prints the kit's version.

## 0.1.1 (19 December 2026)

Changed
- Recall: Claude reads the whole index while it is under about 20 KB and searches again whenever the task turns to a new topic. Past 20 KB it reads only the rules and searches. The earlier rule, read the whole index every time, came from a first test that a second test overturned; its note is kept and marked superseded.

## 0.1.0 (18 December 2026)

- First public version: installer, uninstaller, skill, two hooks, checker and 16 starter notes.
