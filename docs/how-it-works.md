# How it works

## The loop

1. **A session starts.** A hook adds one line to the session: check the brain before real work. It adds a pointer, not the notes, so it costs almost nothing.
2. **Claude recalls.** It reads the index (`BRAIN.md`, one line per note), searches for two or three keywords from the task, and opens the notes that fit. It searches again whenever the task turns to a new topic, because the notes that change the work usually become relevant partway through.
3. **Claude works,** and tells you which notes it used.
4. **Claude decides whether anything is worth keeping.** If the session edited two or more files and wrote nothing to the brain, a second hook asks once. Usually the answer is no.
5. **If yes, Claude writes one note** and one line in the index, runs the checker, and commits to the brain's local history.

## The test before anything is kept

All three must be yes:

| Claude asks | If the answer is no |
|---|---|
| Will it still matter in a month? | It is only about today |
| Is it missing from the project's own files? | It is already written down |
| Would a future session act differently knowing it? | It is trivia |

A fourth question decides where it goes: if it only matters inside one project, it belongs in that project's own `CLAUDE.md`, not in the brain. Every brain note adds a line to an index that every session reads.

## The notes

```text
~/brain
├─ BRAIN.md        the index: rules at the top, then one line per note
├─ decisions/      what you chose, why, and what you turned down
├─ learnings/      lessons that will matter again somewhere else
├─ entities/       people, tools and organisations worth remembering
├─ brain.base      a table view, for Obsidian (optional)
└─ _tools/         the checker
```

Each note is one fact and fits on a screen:

```markdown
---
type: decision
projects: ["spring-catalogue"]
date: 2027-01-12
status: active
---

# Supplier B prints the spring catalogue

We are using supplier B for the print run.

**Why:** A was 8% cheaper but wanted a 12-month contract. B is per job.

**Rejected alternatives:** A (contract), printing in-house (no capacity in March).
```

- **Why is always written down.** A decision without its reason gets re-argued.
- **What was rejected is written down too,** so nobody proposes it again by accident.
- **Decisions are never edited or deleted.** A change of mind is a new note, and the old one is marked `superseded` with a pointer to its replacement.
- **`status: active` means "not yet retired", not "still true".** Notes about live things are re-checked against the thing itself.

## The four parts, and which one matters most

| Part | Job |
|---|---|
| The block in `~/.claude/CLAUDE.md` | Makes every session use the brain. In Harry's tests this line, not the skill, is what drove recall. Do not prune it. |
| The skill | The manual: format, the test, how to supersede, how to tidy |
| The session-start hook | A one-line reminder, in case the block is missed |
| The end-of-session hook | Asks once whether anything was worth keeping. Fails open: if anything goes wrong it does nothing |

## The checker

`python3 ~/brain/_tools/validate-brain.py` confirms that every note has the right fields, every note has a line in the index, every index line points at a real note, and every `[[link]]` resolves. Claude runs it after each write. It also reports the size of the index and says when it has passed the 20 KB line.

## Why plain files

No database, no vector store, no service. Harry checked this against 70 conference talks on agent memory in November 2026: none showed a graph or vector product beating plain keyword search below about a thousand notes. Files can be read, searched, backed up, moved and opened in any editor, and notes that link to each other are already a graph.

## Why it reads a small index and searches a big one

Two tests on Harry's own brain, with the pass mark fixed before looking. Reading the whole index found no more of the notes that changed the work than searching did, and at his index size (85 KB) cost about eight times the reading. A starter index is about 4 KB, where the full read costs almost nothing, so the kit keeps it until the index passes about 20 KB. The 20 KB line is a judgement, not a test result.
