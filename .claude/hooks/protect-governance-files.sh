#!/bin/bash
# PreToolUse hook: governance self-modification guard.
#
# rules.md header: changes to the rules follow the controller's sign-off.
# identity.md: the operator does not edit its own mandate.
# retention-exceptions.md: the retention schedule is the controller's law, not the operator's.
# This hook makes those statements enforceable instead of aspirational.
# A human edits these files after approval (or temporarily disables this hook).

INPUT=$(cat)
FILE=$(echo "$INPUT" | python3 -c "import json,sys; print(json.load(sys.stdin).get('tool_input',{}).get('file_path',''))" 2>/dev/null) || exit 0

case "$FILE" in
  *"/rules.md"|rules.md|*"/identity.md"|identity.md|*"reference/retention-exceptions.md")
    echo "BLOCKED: $FILE is governance-controlled. The operator does not modify its own rules, identity, or retention schedule. Route the proposed change to the controller's privacy owner per the rules.md approval header." >&2
    exit 2
    ;;
esac

exit 0
