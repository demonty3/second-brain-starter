#!/bin/bash
# Second brain starter kit: installer.
# Usage:  bash install.sh            (brain goes in ~/brain)
#         bash install.sh ~/my/brain (brain goes where you say)
# Safe to run twice. Backs up every existing file it changes. Sends nothing anywhere.
set -euo pipefail

KIT="$(cd "$(dirname "$0")" && pwd)"
BRAIN="${1:-$HOME/brain}"
case "$BRAIN" in "~"*) BRAIN="$HOME${BRAIN#\~}" ;; esac
case "$BRAIN" in /*) ;; *) BRAIN="$PWD/$BRAIN" ;; esac
CLAUDE="$HOME/.claude"
STAMP="$(date -u +%Y%m%dT%H%M%SZ)"
TODAY="$(date +%Y-%m-%d)"

say() { printf '%s\n' "$*"; }
command -v python3 >/dev/null 2>&1 || { say "This needs python3, which was not found. On a Mac, run: xcode-select --install   then run this again."; exit 1; }
case "$BRAIN" in *"|"*|*"&"*|*"\\"*) say "Please choose a folder path without | & or \\ in it."; exit 1 ;; esac

fill() { sed -e "s|__BRAIN_DIR__|$BRAIN|g" -e "s|__INSTALL_DATE__|$TODAY|g" "$1" > "$2"; }
backup() { [ -e "$1" ] && cp -p "$1" "$1.bak-$STAMP" && say "   backed up $1 -> $(basename "$1").bak-$STAMP"; return 0; }

VERSION="$(cat "$KIT/VERSION" 2>/dev/null || echo "?")"
say "Second brain starter kit, version $VERSION"
say "  brain folder : $BRAIN"
say "  Claude config: $CLAUDE"
say

# 1. The brain itself. Never overwrite an existing one.
if [ -f "$BRAIN/BRAIN.md" ]; then
  say "1. A brain already exists at $BRAIN. Your notes are untouched."
else
  mkdir -p "$BRAIN/decisions" "$BRAIN/learnings" "$BRAIN/entities"
  (cd "$KIT/brain" && find . -name '*.md') | while IFS= read -r f; do
    fill "$KIT/brain/$f" "$BRAIN/$f"
  done
  say "1. Created the brain with $(find "$BRAIN" -name '*.md' -not -name BRAIN.md | wc -l | tr -d ' ') starter notes."
fi
mkdir -p "$BRAIN/_tools"
cp "$KIT/tools/validate-brain.py" "$BRAIN/_tools/validate-brain.py"
# Optional extras for people who open the brain in Obsidian. Only added if missing.
[ -e "$BRAIN/brain.base" ] || { cp "$KIT/brain/brain.base" "$BRAIN/brain.base"; say "   added brain.base (a table view of the notes, for Obsidian)"; }
[ -e "$BRAIN/.gitignore" ] || cp "$KIT/tools/brain.gitignore" "$BRAIN/.gitignore"

# 2. The skill (the manual Claude reads).
mkdir -p "$CLAUDE/skills/second-brain"
backup "$CLAUDE/skills/second-brain/SKILL.md"
fill "$KIT/skill/SKILL.md" "$CLAUDE/skills/second-brain/SKILL.md"
fill "$KIT/skill/GARDEN.md" "$CLAUDE/skills/second-brain/GARDEN.md"
say "2. Installed the second-brain skill and its tidying guide."

# 3. The two hooks.
mkdir -p "$CLAUDE/hooks"
for h in brain-recall.sh brain-writeback.sh; do
  backup "$CLAUDE/hooks/$h"
  fill "$KIT/hooks/$h" "$CLAUDE/hooks/$h"
  chmod +x "$CLAUDE/hooks/$h"
done
backup "$CLAUDE/settings.json"
python3 - "$CLAUDE/settings.json" "$CLAUDE/hooks" <<'PY'
import json, os, sys
path, hooks_dir = sys.argv[1], sys.argv[2]
data = {}
if os.path.exists(path) and open(path).read().strip():
    try:
        data = json.load(open(path))
    except Exception as e:
        sys.exit(f"   {path} is not valid JSON ({e}). Nothing was changed in it. Fix it, then run this again.")
hooks = data.setdefault("hooks", {})
for event, script, timeout in (("SessionStart", "brain-recall.sh", 10), ("Stop", "brain-writeback.sh", 20)):
    cmd = os.path.join(hooks_dir, script)
    groups = hooks.setdefault(event, [])
    if not any(h.get("command") == cmd for g in groups for h in g.get("hooks", [])):
        groups.append({"hooks": [{"type": "command", "command": cmd, "timeout": timeout}]})
with open(path, "w") as fh:
    json.dump(data, fh, indent=2); fh.write("\n")
PY
say "3. Installed the session-start reminder and the end-of-session check."

# 4. The block in the global instructions file.
MD="$CLAUDE/CLAUDE.md"
backup "$MD"
touch "$MD"
python3 - "$MD" "$KIT/claude-md-block.md" "$BRAIN" <<'PY'
import re, sys
md, block_file, brain = sys.argv[1:4]
block = open(block_file).read().replace("__BRAIN_DIR__", brain).strip()
text = open(md).read()
pat = re.compile(r"<!-- second-brain:start -->.*?<!-- second-brain:end -->", re.S)
text = pat.sub(lambda m: block, text) if pat.search(text) else (text.rstrip() + "\n\n" if text.strip() else "") + block + "\n"
open(md, "w").write(text)
PY
say "4. Added the second-brain block to $MD."

# 5. History, so nothing is ever lost. Local only; nothing is uploaded.
if command -v git >/dev/null 2>&1; then
  if [ ! -d "$BRAIN/.git" ]; then
    git -C "$BRAIN" init -q
    git -C "$BRAIN" add -A
    git -C "$BRAIN" -c user.name="${GIT_AUTHOR_NAME:-second-brain}" -c user.email="${GIT_AUTHOR_EMAIL:-brain@localhost}" commit -q -m "brain: starter kit" || true
    say "5. Started a local history for the brain (git). Nothing is uploaded."
  else
    say "5. The brain already has a history (git). Left as it is."
  fi
else
  say "5. git not found, so the brain has no history yet. It works without one."
fi

say
python3 "$BRAIN/_tools/validate-brain.py" "$BRAIN" || { say "The brain did not pass its own check; see the lines above."; exit 1; }
say
say "Done. Quit Claude Code and open it again, then try:"
say "   What's in my second brain?"
say "To remove everything except your notes:  bash \"$KIT/uninstall.sh\""
