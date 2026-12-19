---
name: second-brain
description: Long-term memory shared across every Claude Code session, kept as plain notes in __BRAIN_DIR__. Use at the START of any substantive task (recall relevant notes first), at the END of any task that produced a durable decision, a transferable lesson, or a newly understood person, tool or organisation (write it back), and whenever the user says "remember this", "what did we decide", "check the brain", "add to the brain" or "tidy the brain".
---

# Second brain: recall and write-back

The brain lives at `__BRAIN_DIR__`:
`decisions/` (one note per durable decision) · `learnings/` (lessons that transfer) · `entities/` (people, tools, organisations, datasets) · `BRAIN.md` (the index: one line per note).

The brain is for the agent to keep, not for the user to tidy. Do recall and write-back without asking for approval. Tell the user only when a note changes something they decide.

## Recall (at task start)

1. Read `__BRAIN_DIR__/BRAIN.md` in full while it is under about 20 KB (`wc -c`). Once it is larger, read only its Rules section.
2. Search 2 or 3 keyword variants: `grep -rli "<project name>\|<task keyword>" __BRAIN_DIR__`
3. Read the hits. Each is a screenful. Prefer `status: active`. A superseded note's `superseded-by` points to its replacement. If a note describes something live in the outside world (a job, a setting, an arrangement) and is more than a few weeks old, re-check the thing itself: `active` means "not yet retired", not "still true".
4. When a note shapes your answer, say so: "per [[note-name]], ...".
5. Search again whenever the task turns to a new topic, tool, person or organisation. The notes that change the work usually become relevant partway through, not at the start.

## Write-back (at task end)

Ask: did this task produce a durable decision, a transferable lesson, or a clearer picture of a person, tool or organisation?

**Brain-worthy test. All three must hold:**
(a) still relevant in a month; (b) not already recorded in the code, git history or the project's own documents; (c) a future session, or a different project, would act differently knowing it.

**Brain or project?** If it only changes what you would do inside one project (its config, its forms, its client facts), write it in that project's own `CLAUDE.md` instead. Every brain note adds a line to the index that every session reads, so project-only notes cost every other project.

If it passes, create `__BRAIN_DIR__/<decisions|learnings|entities>/<kebab-case-name>.md`:

```markdown
---
type: decision
projects: ["project-name"]
date: 2026-01-31
status: active
---

# Human-readable title

The fact or decision in 1 to 3 sentences. Link related notes as [[their-file-name]].

**Why:** the reasoning or evidence, and where it came from (a file, a conversation, a test).

**Rejected alternatives:** decisions only. What was considered and why not.
```

Rules for the fields: `type` is `decision`, `learning` or `entity` and matches the folder. `projects` lists the projects it came from, as plain text (`[]` if general). `date` is today. `status` is required on decisions and entities, optional on learnings: `active`, `superseded`, `partially-superseded` or `historical` (true as a record, but the situation it governed is over). One fact per note, a screenful at most. File names are kebab-case and unique across the brain.

Then add its line to `__BRAIN_DIR__/BRAIN.md` under the matching section:
`- [[note-name]]: one sentence that tells a future session whether to open it`

Then check and save:

```bash
python3 __BRAIN_DIR__/_tools/validate-brain.py
git -C __BRAIN_DIR__ add -A && git -C __BRAIN_DIR__ commit -q -m "brain: <topic>"
```

Fix anything the validator reports before committing. Skip the commit if the brain is not a git repository. Never push anywhere unless the user has set that up.

## Changing a decision

Never edit or delete a settled decision. Write a new note, then set the old note's frontmatter to `status: superseded` and add `superseded-by: "[[new-note]]"`, and update its line in `BRAIN.md`. The old reasoning stays readable, so nobody re-argues it by accident.

## What does not go in the brain

Detail that only matters inside one project, anything about this conversation only, anything the files already record, and trivia that fails the test above. Most sessions write nothing. A padded brain is worse than a thin one.

## Gotchas

Real failures only. Add one when a write-back goes wrong in a way the steps above missed.

- **A [[link]] to something that is not a note breaks the brain.** Project names and skill names look like notes but usually are not files. Write them as plain text. The validator catches this.
- **Copying a broken note spreads the break.** New notes are usually modelled on an existing one, so keep existing notes well formed.

## Gotchas

Real failures only. Add one when a write-back goes wrong in a way the steps above missed.

- **A `[[link]]` to something that is not a note fails the check.** Project names and skill names look like notes but usually are not files in the brain. Write them as plain text, and run the validator before you commit.
- **A note about a live arrangement goes stale without anyone editing it.** When you retire or replace a tool, a setting or a routine, search the brain for its name in the same session and update the notes that still call it live.

## Tidying ("tidy the brain")

When the user asks to tidy, garden or check the brain, or when the validator says the index has passed its size line, follow `GARDEN.md` in this skill's folder. Do not garden unasked in the middle of other work.
