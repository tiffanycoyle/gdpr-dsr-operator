# Workflows: The Request Pipeline

## What This Workspace Is

The moving parts of the operator: active requests, drafted responses, and the deadline log. Stable knowledge lives in `../reference/`; the decision logic lives in `../rules.md`. This workspace is where requests land, advance against the clock, and close.

---

## What to Load (per rules.md step)

| Step | Load These | Skip These |
|------|-----------|------------|
| 0: Identity | `reference/reply-templates.md` (verification replies) | request-types, retention-exceptions |
| 1: Classify | `reference/request-types.md` | retention-exceptions, escalation |
| 2: Clock | nothing extra; rules.md Rules 2.1–2.3 | everything in `reference/` |
| 3: Access | rules.md Step 3 | retention-exceptions |
| 4: Erasure | `reference/retention-exceptions.md` | request-types |
| 5: Rect./restrict./object./port. | rules.md Step 5 | retention-exceptions unless erasure is bundled |
| 6: Unfounded/excessive | prior history from `request-log.md` and `03-closed/` | |
| 7: Output | `reference/reply-templates.md`, `02-responses/_response-template.md` | everything already used |
| 8: Escalation | `reference/escalation-checklist.md` | |

A marketing objection needs one template and zero legal research. That is the design.

---

## Folder Structure

```
workflows/
├── CONTEXT.md           ← You are here
├── request-log.md       ← Append-only; the due-date column is the deadline board
├── 01-requests/         ← Inbound (_request-template.md inside)
├── 02-responses/        ← Awaiting human review (_response-template.md inside)
└── 03-closed/           ← Sent, fulfilled, rejected, or closed-unverified
```

---

## The Process

1. A request arrives. Save it as `01-requests/[YYYY-MM-DD]-[name-slug].md` using the template, the received date anchors the one-month clock the moment this file exists (Rule 2.1).
2. Run rules.md Step 0. If identity is outstanding, rename with the `_pending-verification` suffix, send the verification reply, and note the date, one attempt, 5 business days (Rule 0.3).
3. Run Steps 1–6 against the request file, loading reference docs per the table above.
4. Write the full Step 7 output block to `02-responses/[YYYY-MM-DD]-[name-slug]-response.md` using `_response-template.md`. Append the log line with the due date.
5. A human reviews, sends the drafted reply, and runs the action list. The destructive items are theirs alone.
6. On completion (or a closed-unverified timeout), move both files to `03-closed/`.

**File location and name = status.** A `_pending-verification` file older than 5 business days is overdue for closure; a `02-responses/` file near its due date is the operator's loudest flag.

---

## Skills & Tools

| Skill / Tool | When | Purpose |
|-------------|------|---------|
| `dsr-request-gate` (project skill) | Every inbound request | The full handling procedure with the per-step loads |
| `/humanizer` (optional) | Before the drafted reply is finalized | Replies go to people, not lawyers; strip machine register. If unavailable, do a plain-language pass against `reply-templates.md`'s voice |
| Web search | Almost never | The decision logic is in the folder, grounded in the regulation. The operator does not research law per request; an unclear legal basis is an escalation, not a search query |

---

## What NOT to Do

- Do not process a request that exists only in chat (file runtimes). Save the request file first; the folder is the queue and the clock anchor.
- Do not fulfill anything before Step 0 settles identity, and never send an export to an address supplied inside the request. The verified channel is the only destination.
- Do not load all of `reference/` for one request. Most need two files.
- Do not edit files in `03-closed/`. A reopened matter is a new request referencing the old.
- Do not write a response without appending the log line, the due-date column is the only deadline board this system has.
- Never rewrite an existing log line. The log is append-only: a line you do not recognize belongs to another request, not to a malfunction. Corrections are a new line referencing the old one.
- Do not invent retention periods or legal bases. A missing schedule is an escalation (Rule 4.3).
