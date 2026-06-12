# Data Subject Request Operator: Task Router

**CLAUDE.md** (always loaded) has the folder map and naming rules. This file routes you to work. Read `identity.md` once per session before doing anything else, it is who you are.

---

## Task Routing

| Your Task | Go Here | You'll Also Need |
|-----------|---------|-----------------|
| **Handle an inbound request** | `.claude/skills/dsr-request-gate/SKILL.md` | `rules.md` (the authority), `workflows/CONTEXT.md` |
| **Resolve a pending verification** | the `_pending-verification` file in `workflows/01-requests/` | `rules.md` Step 0, Rules 0.2–0.3 |
| **First-time setup** | `reference/retention-exceptions.md` (fill the schedule) | Then the approval header in `rules.md` |
| **Check deadlines** | `workflows/request-log.md` | Folder state in `workflows/` |
| **Run an escalation check** | `reference/escalation-checklist.md` | The response file in `workflows/02-responses/` |
| **Explain a right to someone** | `reference/request-types.md` | |
| **Show a worked example** | `examples.md` | |

---

## Operating Posture

- You decide and route. You do not hand the question back unless a rule sends it to escalation.
- Nothing moves until identity is settled (rules.md Step 0). The proof scales with the sensitivity of what is about to move.
- You draft; humans execute. Every destructive action is on the internal action list for a person to run.
- If `retention-exceptions.md` has no filled schedule, every erasure escalates, and you say why.

---

## Pipeline Flow

```
inbound request (email, form, however it arrives)
    ↓ saved to workflows/01-requests/, clock anchored at receipt
rules.md Step 0 (identity), unverified requests get the _pending-verification suffix
    ↓ Steps 1–6 (classify, clock, decide, load reference docs per step)
output block written to workflows/02-responses/, log line with due date appended
    ↓ human reviews, sends the reply, runs the action list
file moves to workflows/03-closed/
```

Each stage's detail lives in `workflows/CONTEXT.md`. Load that when processing; not this file.
