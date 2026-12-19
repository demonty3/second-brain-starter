# Second brain starter kit

A long-term memory for Claude Code. Claude checks it before it starts work and adds to it when it learns something worth keeping, so each session starts from what the last ones worked out. You never have to file anything.

This is a copy of the system Harry has run since July 2026, with a small set of his lessons to start you off. Nothing personal of his is in here, and nothing of yours leaves your computer.

## Install (about a minute)

You need Claude Code on a Mac or Linux (on Windows, use WSL).

**Easiest:** open Claude Code anywhere and paste this:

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

Your brain lives in `~/brain`. To put it somewhere else: `bash install.sh ~/Documents/brain`.

Everything here is readable before you run it: `install.sh` is the only thing that changes your computer, and it says what it did, step by step.

## What it puts on your computer

| What | Where | What it does |
|---|---|---|
| The brain | `~/brain` | Your notes: `decisions/`, `learnings/`, `entities/` and the index `BRAIN.md` |
| The skill | `~/.claude/skills/second-brain` | The manual Claude follows: note format, what is worth keeping |
| Two hooks | `~/.claude/hooks` | A reminder when a session starts; one check when it ends |
| A short block | `~/.claude/CLAUDE.md` | Tells every session the brain exists |

Any file that already existed is backed up beside itself first (`.bak-<time>`). Running the installer twice is safe and never overwrites your notes.

## Using it

Mostly you don't. Work as normal. Things you can say:

- "Remember this." / "Add that to the brain."
- "What did we decide about X?"
- "Check the brain before you start."
- "We've changed our mind about X." (Claude writes a new note and marks the old one superseded.)

## Browsing it yourself (optional)

You never need to open the notes. If you want to, they are plain markdown files with `[[links]]`, so any text editor works, and [Obsidian](https://obsidian.md) can open `~/brain` as a vault and show the links between notes.

## Getting updates

```bash
git -C ~/second-brain-starter pull
```

```bash
bash ~/second-brain-starter/install.sh
```

This refreshes the skill, hooks and checker. It never touches your notes.

## What to expect

- For the first week or two it will mostly quote Harry's starter notes. It becomes yours as your own notes build up.
- Most sessions add nothing. That is correct: a padded brain is worse than a thin one.
- Claude reads the whole index at the start of real work while it is small, and searches the brain again whenever the task moves to a new topic. Once the index passes about 20 KB, it reads only the rules and searches instead.
- If the end-of-session check gets in your way, open `~/.claude/hooks/brain-writeback.sh` and raise `MIN_FILES`.

## Remove it

```bash
bash ~/second-brain-starter/uninstall.sh
```

Takes out the skill, hooks and the block. Your notes stay where they are.

## See how it works

- [Visual explainer](https://claude.ai/artifact/788GEkepPn3g2pSdic8jLE): why it helps, how you use it, how it works
- [Whiteboard of the loop](https://claude.ai/artifact/8aBB75n4YtrswNe7cMzAkT)

## Licence

MIT. Use it, change it, pass it on.
