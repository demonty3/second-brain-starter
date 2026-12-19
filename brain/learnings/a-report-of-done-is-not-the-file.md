---
type: learning
projects: []
date: 2026-07-28
origin: starter-kit
---

# A report that work was done is not the work

When an agent, script or tool says it wrote files or finished a job, that is a claim. Check that the output exists and has something in it before building on it.

**Why:** a large multi-agent research run in one of Harry's projects reported itself complete and listed eleven files as written. None existed. The list had been built from the paths the run was asked to write, not from what it wrote.

**How to apply:** before the next step uses a result, look at the thing itself: list the folder, open the file, count the rows. This matters most for anything that ran unattended or was done by another agent.
