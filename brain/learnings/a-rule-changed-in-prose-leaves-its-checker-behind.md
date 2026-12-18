---
type: learning
projects: []
date: 2026-11-06
origin: starter-kit
---

# A rule changed in words leaves its checker behind

When a written rule changes, find whatever enforces it and change that in the same step. Otherwise the checker keeps marking against the old rule and its real findings drown in false ones.

**Why:** in Harry's brain the status rules were relaxed in the written guide but not in the validator. Ten weeks later the validator reported 264 failures, 74 of them from that mismatch, and nobody had noticed because nothing ran it regularly.

**How to apply:** if you change a rule in the skill or in `BRAIN.md`, update `_tools/validate-brain.py` in the same session, then plant one deliberate fault to prove it still catches what it should.
