---
type: learning
projects: []
date: 2026-07-12
origin: starter-kit
---

# Reviewing the code does not catch what is wrong on screen

For anything with a visible result (a page, a chart, a slide, a game), look at the rendered output. Code review and passing tests do not tell you whether it looks right.

**Why:** in one of Harry's projects, reviewers approved work twice whose output was plainly broken on screen (text drawn over other text, then things drawn over the text box). Both were caught only by looking at a screenshot, and both fixes were trivial once seen.

**How to apply:** build a screenshot-and-look step into the work, not as an afterthought.
