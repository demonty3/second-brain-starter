#!/bin/bash
# Smoke test: installs the kit into a throwaway home folder and checks every promise
# the readme makes. Touches nothing outside that folder. Run:  bash tests/smoke.sh
set -uo pipefail
KIT="$(cd "$(dirname "$0")/.." && pwd)"
REAL_HOME="$HOME"
T="$(mktemp -d)"
export HOME="$T/home"
mkdir -p "$HOME/.claude"
trap 'rm -rf "$T"' EXIT
pass=0; fail=0
ok()  { pass=$((pass+1)); printf '  ok    %s\n' "$1"; }
bad() { fail=$((fail+1)); printf '  FAIL  %s\n' "$1"; }
check() { if eval "$2" >/dev/null 2>&1; then ok "$1"; else bad "$1"; fi; }

# A home that already has settings and instructions of its own.
cat > "$HOME/.claude/settings.json" <<'JSON'
{"model": "keep-me", "hooks": {"Stop": [{"hooks": [{"type": "command", "command": "/usr/bin/true"}]}]}}
JSON
printf '# My own instructions\n\nKeep this line.\n' > "$HOME/.claude/CLAUDE.md"

echo "1. Install"
bash "$KIT/install.sh" > "$T/install1.log" 2>&1; rc=$?
check "installer exits 0" "[ $rc -eq 0 ]"
B="$HOME/brain"; C="$HOME/.claude"
check "brain index exists" "[ -f '$B/BRAIN.md' ]"
check "starter notes copied" "[ \$(find '$B' -name '*.md' -not -name BRAIN.md | wc -l) -ge 20 ]"
check "skill installed" "[ -f '$C/skills/second-brain/SKILL.md' ]"
check "tidying guide installed" "[ -f '$C/skills/second-brain/GARDEN.md' ]"
check "hooks installed and executable" "[ -x '$C/hooks/brain-recall.sh' ] && [ -x '$C/hooks/brain-writeback.sh' ]"
check "Obsidian view added" "[ -f '$B/brain.base' ]"
check "no placeholder left anywhere" "! grep -rq '__BRAIN_DIR__\|__INSTALL_DATE__' '$B' '$C'"
check "block added to CLAUDE.md" "grep -q 'second-brain:start' '$C/CLAUDE.md'"
check "own instructions kept" "grep -q 'Keep this line.' '$C/CLAUDE.md'"
check "own settings kept" "grep -q 'keep-me' '$C/settings.json' && grep -q '/usr/bin/true' '$C/settings.json'"
check "settings and CLAUDE.md backed up" "ls '$C'/settings.json.bak-* '$C'/CLAUDE.md.bak-*"
check "validator passes" "python3 '$B/_tools/validate-brain.py'"
if command -v git >/dev/null 2>&1; then check "brain has a local history" "git -C '$B' log --oneline -1"; fi

echo "2. Install again (must change nothing that matters)"
printf -- '---\ntype: learning\nprojects: []\ndate: 2027-01-01\n---\n\n# Mine\n\nMine.\n' > "$B/learnings/my-own-note.md"
python3 - "$B/BRAIN.md" <<'PY'
import sys
p = sys.argv[1]; t = open(p).read()
open(p, "w").write(t.replace("## Entities", "- [[my-own-note]]: mine\n\n## Entities", 1))
PY
sleep 1
bash "$KIT/install.sh" > "$T/install2.log" 2>&1; rc=$?
check "second run exits 0" "[ $rc -eq 0 ]"
check "own note survives" "[ -f '$B/learnings/my-own-note.md' ] && grep -q 'my-own-note' '$B/BRAIN.md'"
check "block appears once" "[ \$(grep -c 'second-brain:start' '$C/CLAUDE.md') -eq 1 ]"
check "each hook registered once" "[ \$(grep -c 'brain-recall.sh' '$C/settings.json') -eq 1 ] && [ \$(grep -c 'brain-writeback.sh' '$C/settings.json') -eq 1 ]"

echo "3. The checker catches a planted fault"
printf -- '---\ntype: decision\nprojects: []\ndate: 2027-01-01\nstatus: active\n---\n\n# Orphan\n\nSee [[no-such-note]].\n' > "$B/decisions/orphan.md"
out="$(python3 "$B/_tools/validate-brain.py" 2>&1)"; rc=$?
check "validator fails on it" "[ $rc -ne 0 ]"
check "names the missing index line" "printf '%s' \"\$out\" | grep -q 'no \[\[orphan\]\] line'"
check "names the dead link" "printf '%s' \"\$out\" | grep -q 'no-such-note'"
rm "$B/decisions/orphan.md"

echo "4. Hooks"
out="$(echo '{}' | bash "$C/hooks/brain-recall.sh")"
check "session-start reminder names the brain" "printf '%s' \"\$out\" | grep -q '$B'"
W="$T/work"; mkdir -p "$W"
{
  printf '{"message":{"content":[{"type":"tool_use","name":"Write","input":{"file_path":"%s/a.txt"}}]}}\n' "$W"
  printf '{"message":{"content":[{"type":"tool_use","name":"Edit","input":{"file_path":"%s/b.txt"}}]}}\n' "$W"
} > "$T/transcript.jsonl"
printf '{"transcript_path":"%s"}' "$T/transcript.jsonl" | bash "$C/hooks/brain-writeback.sh" >/dev/null 2>"$T/wb.err"; rc=$?
check "end check asks after 2 edited files" "[ $rc -eq 2 ] && grep -q 'Second brain check' '$T/wb.err'"
printf '{"transcript_path":"%s","stop_hook_active":true}' "$T/transcript.jsonl" | bash "$C/hooks/brain-writeback.sh" >/dev/null 2>&1; rc=$?
check "end check does not ask twice" "[ $rc -eq 0 ]"
printf '{"message":{"content":[{"type":"tool_use","name":"Write","input":{"file_path":"%s/learnings/x.md"}}]}}\n' "$B" >> "$T/transcript.jsonl"
printf '{"transcript_path":"%s"}' "$T/transcript.jsonl" | bash "$C/hooks/brain-writeback.sh" >/dev/null 2>&1; rc=$?
check "end check is silent when a note was written" "[ $rc -eq 0 ]"
printf '{"transcript_path":"/no/such/file"}' | bash "$C/hooks/brain-writeback.sh" >/dev/null 2>&1; rc=$?
check "end check fails open on a missing transcript" "[ $rc -eq 0 ]"

echo "5. A brain in another folder, with a space in its name"
bash "$KIT/install.sh" "$T/My Notes/brain" > "$T/install3.log" 2>&1; rc=$?
check "installs to a custom path" "[ $rc -eq 0 ] && [ -f '$T/My Notes/brain/BRAIN.md' ]"
check "skill points at the custom path" "grep -q 'My Notes/brain' '$C/skills/second-brain/SKILL.md'"

echo "6. Uninstall"
bash "$KIT/uninstall.sh" > "$T/uninstall.log" 2>&1; rc=$?
check "uninstaller exits 0" "[ $rc -eq 0 ]"
check "skill and hooks gone" "[ ! -e '$C/skills/second-brain' ] && [ ! -e '$C/hooks/brain-recall.sh' ] && [ ! -e '$C/hooks/brain-writeback.sh' ]"
check "block gone, own instructions kept" "! grep -q 'second-brain:start' '$C/CLAUDE.md' && grep -q 'Keep this line.' '$C/CLAUDE.md'"
check "hooks unregistered, own settings kept" "! grep -q 'brain-' '$C/settings.json' && grep -q 'keep-me' '$C/settings.json' && grep -q '/usr/bin/true' '$C/settings.json'"
check "settings still valid JSON" "python3 -c 'import json,sys; json.load(open(sys.argv[1]))' '$C/settings.json'"
check "notes still there" "[ -f '$B/learnings/my-own-note.md' ]"
check "real home untouched by this test" "[ '$HOME' != '$REAL_HOME' ]"

echo
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
