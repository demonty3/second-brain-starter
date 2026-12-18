#!/bin/bash
# Second brain, session-start hook: adds a short reminder to every new Claude Code
# session to check the brain before working. It adds a pointer, not the notes
# themselves, so it costs almost nothing. If anything goes wrong it stays silent.
BRAIN="__BRAIN_DIR__"
[ -f "$BRAIN/BRAIN.md" ] || exit 0
cat >/dev/null 2>&1
echo "Second brain: before substantive work, read $BRAIN/BRAIN.md and search $BRAIN for notes matching this task; name the notes you use. Format and rules: the second-brain skill."
exit 0
