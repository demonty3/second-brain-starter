# BRAIN: long-term memory for every Claude Code session

> **What this is.** Durable decisions, lessons that transfer, and the people, tools and organisations worth remembering. Claude reads this index before working and writes back after. Full protocol: the `second-brain` skill.

## Rules

1. **One thing per note.** One decision, lesson or entity; a screenful at most.
2. **Brain-worthy test** (all three): still relevant in a month; not already recorded in the code or the project's own documents; a future session would act differently knowing it.
3. **Supersede, don't edit.** A changed decision gets a new note. The old one gets `status: superseded` and `superseded-by: "[[new-note]]"`. Decisions are never deleted. Read `active` as "not yet retired", not "still true".
4. **Index every note.** One line in the matching section below: `- [[note-name]]: one sentence`.
5. **Project-only detail stays in the project** (its own `CLAUDE.md`). The brain holds what other projects or future sessions need.

Check it is healthy: `python3 _tools/validate-brain.py`. To have Claude check the notes against reality, say "tidy the brain".

## Decisions
- [[read-a-small-index-and-search-again-mid-task]]: read this index whole while it is under about 20 KB, then search; search again whenever the task turns
- [[recall-reads-the-whole-index]]: superseded; first recall test, scored on notes sessions opened rather than needed
- [[the-brain-is-plain-files-not-a-graph-database]]: markdown, an index and search; no graph or vector product until a few thousand notes

## Learnings
- [[the-global-line-drives-recall-not-the-skill]]: the block in the global CLAUDE.md is what makes sessions use the brain; never prune it
- [[saved-memory-belongs-to-the-starting-folder]]: Claude Code's built-in memory only loads in the folder it was saved from; lasting knowledge goes here
- [[shell-only-sessions-miss-project-rules]]: a project's CLAUDE.md loads only when a file there is opened with Read, Write or Edit; open it before writing
- [[status-active-means-not-yet-retired]]: notes about live outside states go stale; re-check the thing itself after a few weeks
- [[gardening-checks-claims-not-paths]]: find stale notes by reading claims against reality; update notes in the same session as a change
- [[keep-the-loaded-layer-small]]: keep the always-loaded layer short and tidy the rest regularly; add structure only if it helps one of those
- [[long-sessions-drive-token-use]]: long conversations use most of the allowance; hand off to a fresh session past about 150k
- [[a-search-summary-is-not-a-source]]: a search tool's summary can name a report that does not exist; cite pages you opened
- [[set-the-pass-mark-before-the-test]]: write what would confirm and what would kill an idea before testing; never move the mark afterwards
- [[installers-write-global-config]]: skill installers often change global settings too; back up before running one
- [[a-rule-changed-in-prose-leaves-its-checker-behind]]: change the checker in the same step as the rule
- [[reviews-miss-visual-defects]]: look at the rendered result; code review does not catch what is wrong on screen
- [[trending-repo-stars-run-hot]]: GitHub stars on trending AI tools are buzz; check forks, real last update and licence
- [[a-correction-must-reach-every-copy]]: a fixed figure still lives in the slides, PDFs and sent copies; search every output
- [[a-name-match-is-not-an-identification]]: confirm a match on a second detail; report an empty search as not found, never as absent
- [[a-report-of-done-is-not-the-file]]: an agent or script saying it wrote files is a claim; look at the output before building on it
- [[a-copy-named-claude-md-loads-as-instructions]]: a backup saved as CLAUDE.md in a working folder is read as live instructions; name it something else
- [[give-a-new-tool-a-review-date]]: note every outside tool when installed and review it a week later; remove unused ones properly

## Entities
- [[second-brain-starter-kit]]: what was installed, where it came from, and which notes are Harry's starter lessons
