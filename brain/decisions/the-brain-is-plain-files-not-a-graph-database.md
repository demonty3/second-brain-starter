---
type: decision
projects: []
date: 2026-11-12
status: active
origin: starter-kit
---

# The brain is plain files and search, not a graph or vector database

Keep the brain as markdown files, an index and keyword search. Do not add a graph database, a vector store or a memory product on top.

**Why:** Harry checked this in November 2026 by reading 70 conference talks on agent memory. None showed a graph product beating plain keyword search below about a thousand files, most speakers praising graphs sold one, and the one measured comparison found plain search matched vector search at a quarter of the cost. Notes that link to each other with `[[links]]` are already a graph, in files you can read and move anywhere.

**Rejected alternatives:** graph memory tools and vector search. More moving parts, nothing gained at this size.

**Revisit when:** the brain passes a few thousand notes, or a real case shows search missed a note that existed, or questions start needing totals across many notes instead of lookups.
