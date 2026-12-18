#!/bin/bash
# Second brain, stop hook: when a session edited 2 or more files and wrote nothing
# to the brain, ask Claude once whether anything was worth keeping.
#
#   * Asks once per session, then stands down. Whether something is worth keeping
#     is a judgement call; a check that nags gets ignored.
#   * Fails open: a missing transcript, bad JSON or no python3 means it does nothing.
#     A broken hook must never block a session.
#
# Exit codes: 0 = let Claude stop.  2 = feed the message below back to Claude.

set -uo pipefail

BRAIN="__BRAIN_DIR__"
MIN_FILES=2

[ -f "$BRAIN/BRAIN.md" ] || exit 0
input=$(cat)

if printf '%s' "$input" | grep -q '"stop_hook_active"[[:space:]]*:[[:space:]]*true'; then
  exit 0
fi
command -v python3 >/dev/null 2>&1 || exit 0

transcript=$(printf '%s' "$input" | python3 -c 'import json,sys
try: print(json.load(sys.stdin).get("transcript_path",""))
except Exception: print("")' 2>/dev/null)
[ -n "$transcript" ] || exit 0
[ -f "$transcript" ] || exit 0

result=$(python3 - "$transcript" "$BRAIN" <<'PY' 2>/dev/null
import json, os, re, sys

transcript, brain = sys.argv[1], os.path.realpath(sys.argv[2])
claude_dir = os.path.realpath(os.path.expanduser("~/.claude"))
WRITE_TOOLS = {"Edit", "Write", "NotebookEdit"}
FIRED_RE = re.compile(r"Second brain check: this session edited \d+ file")

work, wrote_back, fired = set(), False, False

def inside(p, root):
    return p == root or p.startswith(root + os.sep)

def classify(path):
    global wrote_back
    if not path:
        return
    try:
        p = os.path.realpath(path)
    except Exception:
        return
    if inside(p, brain):
        wrote_back = True
        return
    if inside(p, claude_dir):
        return
    work.add(p)

try:
    with open(transcript, errors="replace") as fh:
        for line in fh:
            if not fired and FIRED_RE.search(line):
                fired = True
            try:
                d = json.loads(line)
            except Exception:
                continue
            content = (d.get("message") or {}).get("content")
            if not isinstance(content, list):
                continue
            for block in content:
                if not isinstance(block, dict) or block.get("type") != "tool_use":
                    continue
                if block.get("name") not in WRITE_TOOLS:
                    continue
                inp = block.get("input")
                if isinstance(inp, dict):
                    classify(inp.get("file_path") or inp.get("notebook_path"))
except Exception:
    sys.exit(1)

print(len(work))
print("yes" if wrote_back else "no")
print("yes" if fired else "no")
for r in sorted(work)[:5]:
    print(r)
PY
) || exit 0

count=$(printf '%s' "$result" | sed -n 1p)
wrote=$(printf '%s' "$result" | sed -n 2p)
fired=$(printf '%s' "$result" | sed -n 3p)
examples=$(printf '%s' "$result" | sed -n '4,$p')

case "$count" in ''|*[!0-9]*) exit 0 ;; esac
[ "$fired" = "yes" ] && exit 0
[ "$wrote" = "yes" ] && exit 0
[ "$count" -ge "$MIN_FILES" ] || exit 0

{
  echo "Second brain check: this session edited $count file(s) and wrote nothing to the brain ($BRAIN)."
  echo
  printf '%s\n' "$examples" | sed 's/^/  /'
  echo
  echo "If this task produced a durable decision, a transferable lesson, or a clearer"
  echo "picture of a person, tool or organisation, write one short note plus its line"
  echo "in BRAIN.md (format and test: the second-brain skill)."
  echo
  echo "Do ONE of these, then stop again (this check will not fire twice):"
  echo "  1. Write the note and its index line."
  echo "  2. Tell the user in one line why nothing here was worth keeping."
  echo
  echo "Most sessions are option 2. Do not invent a note to satisfy this check."
} >&2
exit 2
