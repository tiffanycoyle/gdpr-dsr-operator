#!/bin/bash
# PostToolUse hook: log-line enforcement nudge.
# rules.md Step 7: every request produces a log line with its due date.
# Fires whenever a response file is written so the deadline board stays complete.

INPUT=$(cat)
FILE=$(echo "$INPUT" | python3 -c "import json,sys; print(json.load(sys.stdin).get('tool_input',{}).get('file_path',''))" 2>/dev/null) || exit 0

case "$FILE" in
  *"/workflows/02-responses/"*)
    echo '{"systemMessage": "Response file written. Rule check: append the log line with the due date to workflows/request-log.md before finishing (Step 7, item 7)."}'
    ;;
esac

exit 0
