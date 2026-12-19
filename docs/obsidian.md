# Browsing the brain in Obsidian

This is optional. The brain works the same whether or not you ever open it, and Claude does not need Obsidian.

## Open it

1. Install [Obsidian](https://obsidian.md) (free for personal use).
2. Choose **Open folder as vault** and pick `~/brain` (or wherever you put it).

Obsidian creates a hidden `.obsidian` folder there for its own settings. The kit's `.gitignore` keeps its window-layout files out of the brain's history.

## What you get

- **Links you can click.** Every `[[note-name]]` is a link. The Backlinks pane shows which notes point at the one you are reading, which is how you see what a decision replaced.
- **The graph.** Graph view draws the notes and the links between them. Superseded decisions show as chains.
- **A table of everything.** Open `brain.base`. It lists every note with its type, projects, status and date, with ready-made views for active decisions, learnings and entities. Click a column to sort. This uses Bases, a core plugin in current versions of Obsidian; if the file opens as text, update Obsidian and switch on **Bases** under Settings, Core plugins.
- **Properties.** The block at the top of each note (`type`, `status`, `date`) shows as editable fields.

## If you edit notes yourself

You can. Three rules keep the checker happy:

- A new note needs its line in `BRAIN.md`, under the matching heading.
- Do not rename a note in Finder or a terminal, because links to it will break. Rename inside Obsidian, which updates the links, then fix its line in `BRAIN.md`.
- To change a decision, do not edit it. Ask Claude ("we've changed our mind about X") or write a new note and mark the old one `superseded`.

Afterwards, ask Claude to "check the brain is valid", or run `python3 ~/brain/_tools/validate-brain.py`.

## What not to do

- Do not turn on Obsidian Sync or put the brain in a shared cloud folder without thinking about what is in it. Your notes will hold real decisions about your work.
- You do not need community plugins for any of this.
