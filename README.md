# Second brain starter kit

**A long-term memory for Claude Code, kept as plain notes on your own computer.**

[![test](https://github.com/demonty3/second-brain-starter/actions/workflows/test.yml/badge.svg)](https://github.com/demonty3/second-brain-starter/actions/workflows/test.yml)
[![licence: MIT](https://img.shields.io/badge/licence-MIT-blue.svg)](LICENSE)
![platform: macOS, Linux, WSL](https://img.shields.io/badge/platform-macOS%20%7C%20Linux%20%7C%20WSL-lightgrey.svg)

Claude Code starts every session knowing nothing about the last one. This kit gives it a memory: a folder of short notes that Claude checks before it starts work and adds to when it learns something worth keeping. You work as normal and never file anything.

It is a copy of the system Harry has run daily since July 2026, with 22 of his lessons to start you off. Nothing personal of his is in here, and nothing of yours leaves your computer.

```mermaid
flowchart LR
    A([You ask Claude<br>for something]) --> B[A reminder fires:<br>check the brain]
    B --> C[Claude reads the index<br>and opens notes that fit]
    C --> D[Claude does the work]
    D --> E{Anything worth<br>keeping?}
    E -- "no (most sessions)" --> F([Nothing is saved])
    E -- yes --> G[Claude writes one short note<br>and a line in the index]
    G --> H[(The brain:<br>plain notes in ~/brain)]
    H -. your next session starts here .-> C
```

## Contents

- [Install](#install)
- [What it puts on your computer](#what-it-puts-on-your-computer)
- [Using it](#using-it)
- [What to expect](#what-to-expect)
- [Browse it in Obsidian (optional)](#browse-it-in-obsidian-optional)
- [Updating](#updating)
- [Removing it](#removing-it)
- [How it was tested](#how-it-was-tested)
- [Credits, and the rest of the set-up](#credits-and-the-rest-of-the-set-up)
- [Learn more](#learn-more)

## Install

It takes about a minute. You need [Claude Code](https://claude.com/claude-code) on a Mac or Linux, and `python3`. On Windows, use WSL.

**Easiest:** open Claude Code in any folder and paste this:

> Clone https://github.com/demonty3/second-brain-starter into my home folder, run `bash install.sh` inside it, and tell me what it did.

**Or in a terminal:**

```bash
git clone https://github.com/demonty3/second-brain-starter ~/second-brain-starter
```

```bash
bash ~/second-brain-starter/install.sh
```

No git? Use the green **Code** button on this page, choose **Download ZIP**, unzip it, and run `bash install.sh` in that folder.

Then quit Claude Code, open it again, and ask: **"What's in my second brain?"**

Your brain lives in `~/brain`. To put it somewhere else, name the folder: `bash install.sh ~/Documents/brain`.

Everything is readable before you run it. `install.sh` is the only thing that changes your computer, and it reports each step as it goes.

## What it puts on your computer

| What | Where | What it does |
|---|---|---|
| The brain | `~/brain` | Your notes, in `decisions/`, `learnings/` and `entities/`, plus the index `BRAIN.md` |
| The skill | `~/.claude/skills/second-brain` | The manual Claude follows: note format, what is worth keeping, how to tidy |
| Two hooks | `~/.claude/hooks` | A reminder when a session starts, and one check when it ends |
| A short block | `~/.claude/CLAUDE.md` | Tells every session the brain exists |

- Any file that already existed is backed up beside itself first (`.bak-<time>`).
- Running the installer twice is safe. It never overwrites your notes.
- The brain gets a local git history so nothing is ever lost. Nothing is uploaded.

## Using it

Mostly you don't. Work as normal. When you want to steer it, say:

| You say | Claude does |
|---|---|
| "Remember this." | Writes one short note and adds it to the index |
| "What did we decide about X?" | Finds the note and answers with the reason |
| "Check the brain before you start." | Searches for notes that fit the task |
| "We've changed our mind about X." | Writes a new note and marks the old one superseded, so the old reasoning stays readable |
| "Tidy the brain." | Reads notes about live things (tools, settings, arrangements) against reality and retires the stale ones |

Before anything is kept it has to pass three questions: will it still matter in a month, is it missing from the project's own files, and would a future session act differently knowing it? Most sessions add nothing. That is the test working.

## What to expect

- **It starts as Harry's and becomes yours.** For the first week or two it mostly quotes the starter notes. Your own build up as you work. Delete or supersede any starter note that does not hold for you.
- **It costs a little of every session.** Claude reads the whole index while it is small, and searches again whenever the task turns to a new topic. Once the index passes about 20 KB it reads only the rules and searches instead.
- **Notes can go stale.** A note about how something is set up is true on the day it was written. Say "tidy the brain" once a month or so.
- **You do not need to read it.** Ask Claude what is in there when you are curious.
- **If the end-of-session check gets in your way,** open `~/.claude/hooks/brain-writeback.sh` and raise `MIN_FILES`.

## Browse it in Obsidian (optional)

The notes are plain markdown with `[[links]]`, so any text editor works. [Obsidian](https://obsidian.md) can open `~/brain` as a vault and show the links between notes as a graph. The kit also leaves a file called `brain.base` there, which Obsidian shows as a sortable table of every note by type, status and date. See [docs/obsidian.md](docs/obsidian.md).

## Updating

```bash
git -C ~/second-brain-starter pull
```

```bash
bash ~/second-brain-starter/install.sh
```

This refreshes the skill, hooks and checker. It never touches your notes, so new starter notes in a later version are not added to a brain that already exists. What changed in each version is in the [changelog](CHANGELOG.md).

## Removing it

```bash
bash ~/second-brain-starter/uninstall.sh
```

This takes out the skill, the hooks and the block, and moves them to a labelled backup folder. Your notes stay where they are.

## How it was tested

`bash tests/smoke.sh` installs the kit into a throwaway home folder and checks 35 things: a clean install, a second install that must change nothing, a planted fault the checker must catch, both hooks, a brain in a custom folder, and an uninstall that must leave your own settings and notes intact. It runs on macOS and Linux on every change (the badge at the top).

What it cannot test is Claude's own behaviour in a live session. That has been run for months on one computer and is new everywhere else, so if something is off, [open an issue](https://github.com/demonty3/second-brain-starter/issues).

## Credits, and the rest of the set-up

This kit is the memory part of a larger set-up. Some of what makes that set-up useful is other people's work, and none of it is claimed here.

**What the kit is built on**

| Whose work | What it gave this kit |
|---|---|
| [Claude Code](https://claude.com/claude-code), by Anthropic | Skills and hooks, the two features the kit is made of. |
| [Obsidian skills](https://github.com/obsidianmd/obsidian-skills), by the Obsidian team (MIT) | The note conventions the brain follows: `[[links]]`, the properties block at the top of a note, and the `.base` table format. None of its files are in this kit. |
| [Obsidian](https://obsidian.md) | The optional app for browsing the notes. |

**What Harry runs beside it, which is not in this kit**

| Whose work | How he uses it |
|---|---|
| [LLM Wiki](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f), an idea by Andrej Karpathy | A second folder beside the brain for things he reads. He clips a source, Claude keeps the original and writes linked pages from it. The brain holds what work taught him; the wiki holds what reading did. |
| [defuddle](https://github.com/kepano/defuddle), by kepano (MIT) | Turns a web page into clean text before it goes into the wiki. |
| [graphify](https://github.com/Graphify-Labs/graphify), by Graphify Labs (Apache-2.0) | Draws a map of an unfamiliar codebase. He used it from July to September 2026. It earned its place once, on a large project he did not know, and added little on small ones, so he retired it in December. |
| [pstack](https://github.com/cursor/plugins/tree/main/pstack), by Lauren Tan (MIT) | Two of its skills, for fixing bugs and for proving an app works, adapted and on trial since 19 December 2026. |

To add any of these yourself, follow the link: each project has its own install instructions, and installing from the author gets you their current version. The reading wiki has no installer yet. It is a pattern Harry built by hand from Karpathy's note.

**His own additions, also not in this kit:** a weekly job that tidies the brain unattended, a register that gives every new tool a seven-day trial, and a library of real failures with one check for each. They depend on how his computer is set up, so they are not packaged.

## Learn more

- [How it works](docs/how-it-works.md): the loop, the note format, why it is plain files
- [Questions and fixes](docs/faq.md)
- [What the installer touches, and privacy](SECURITY.md)
- [The short report: how it works, in eight scrolling chapters](https://claude.ai/artifact/FdWxhpvAbxsWyZwTWZMuvE)
- [Contributing](CONTRIBUTING.md)

## Licence

[MIT](LICENSE). Use it, change it, pass it on.
