#!/bin/bash
# Second brain starter kit: remover. Takes out the skill, the two hooks and the
# block in ~/.claude/CLAUDE.md. Your notes are NOT deleted. Removed files are moved
# to a labelled backup folder, not erased.
set -euo pipefail
CLAUDE="$HOME/.claude"
STAMP="$(date -u +%Y%m%dT%H%M%SZ)"
KEEP="$CLAUDE/second-brain-removed-$STAMP"
mkdir -p "$KEEP"
[ -d "$CLAUDE/skills/second-brain" ] && mv "$CLAUDE/skills/second-brain" "$KEEP/skill"
for h in brain-recall.sh brain-writeback.sh; do [ -f "$CLAUDE/hooks/$h" ] && mv "$CLAUDE/hooks/$h" "$KEEP/$h"; done
[ -f "$CLAUDE/settings.json" ] && cp -p "$CLAUDE/settings.json" "$KEEP/settings.json"
[ -f "$CLAUDE/CLAUDE.md" ] && cp -p "$CLAUDE/CLAUDE.md" "$KEEP/CLAUDE.md"
python3 - "$CLAUDE" <<'PY'
import json, os, re, sys
c = sys.argv[1]
p = os.path.join(c, "settings.json")
if os.path.exists(p):
    d = json.load(open(p)); hooks = d.get("hooks", {})
    for ev in list(hooks):
        groups = []
        for g in hooks[ev]:
            g["hooks"] = [h for h in g.get("hooks", []) if os.path.basename(h.get("command", "")) not in ("brain-recall.sh", "brain-writeback.sh")]
            if g["hooks"]: groups.append(g)
        if groups: hooks[ev] = groups
        else: del hooks[ev]
    if not hooks: d.pop("hooks", None)
    json.dump(d, open(p, "w"), indent=2)
m = os.path.join(c, "CLAUDE.md")
if os.path.exists(m):
    t = re.sub(r"\n*<!-- second-brain:start -->.*?<!-- second-brain:end -->\n?", "\n", open(m).read(), flags=re.S)
    open(m, "w").write(t)
PY
echo "Removed. Backups of what was taken out are in $KEEP"
echo "Your notes are still in your brain folder; delete that yourself if you want them gone."
