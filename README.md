# Data Subject Request Operator

A folder-based AI operator that handles inbound GDPR data subject requests end to end. Drop it into a Claude project and Claude becomes the operator. It classifies the request, verifies identity, decides what the law allows, drafts the reply, and writes the action list for a human to run. It decides and routes. It does not kick the question back to you.

Built on **Interpretable Context Methodology (ICM)**. It is markdown and folders, so it runs on any model with a context window. No vendor lock.

---

## What it does

A customer emails your business and says "delete my data" or "send me everything you have on me." Most teams handle that by hand, slowly, and sometimes wrong. This operator takes the request and produces:

- the right classification, with the GDPR article
- an identity check scaled to the sensitivity of the data, before anything moves
- a decision: fulfill, partial fulfill, reject, or escalate
- a drafted reply to the customer, in plain language
- an internal action list telling a human exactly what to pull, redact, retain, or delete
- the due date, on the one-month clock

The decision logic lives in `rules.md`. It is grounded in the regulation, not in taste. That is the point. You are not trusting the operator's opinion. You are trusting the law it encodes.

---

## The files

```
gdpr-dsr-operator/
  CLAUDE.md        the map: folder structure, naming rules, where tools hook in
                   (auto-loaded by Claude Code and other agent tools)
  CONTEXT.md       the router: "what's your task? load this, skip that"
  BOOTSTRAP.md     paste-able entry prompt for claude.ai, ChatGPT, Gemini
  AGENTS.md        entry pointer for non-Claude agent tools
  CHANGELOG.md     product version history
  acceptance-tests.md  three re-verification scenarios for maintainers
  identity.md      who the operator is and what it owns
  rules.md         the decision logic, in order. the part that matters
  examples.md      four worked requests, including the hard edge cases
  README.md        this file
  LICENSE
  .claude/
    settings.json            hook registration (Claude Code picks this up automatically)
    skills/dsr-request-gate/SKILL.md
                             the handling procedure packaged as a project skill
    hooks/                   enforcement: blocks edits to rules/identity/retention config,
                             reminds the operator to append the request log line
  workflows/
    CONTEXT.md               pipeline routing: what to load at each step
    01-requests/             inbound requests (template inside)
    02-responses/            output blocks awaiting human review (template inside)
    03-closed/               sent, fulfilled, rejected, or closed-unverified
    request-log.md           append-only; the due-date column is the deadline board
  reference/
    request-types.md         plain-language ask to GDPR right
    retention-exceptions.md   the legal grounds to keep data, plus your schedule
    reply-templates.md        ready-to-adapt customer replies
    escalation-checklist.md   when to route to a human, and what to hand over
```

Each file does one job. That is the methodology. Stable things stay separate from things that change.

---

## Setup (one required step)

Open `reference/retention-exceptions.md` and fill in the retention schedule. This is the one thing only you can supply, because retention periods vary by country and record type.

Two outcomes:
- **Schedule filled in.** The operator decides erasure requests on its own and only escalates genuine unknowns.
- **Schedule empty.** Every erasure request escalates. Safe, but slow. Fill it in to get the speed.

That is the whole configuration. Everything else works out of the box.

---

## How to use it

1. Pick your runtime, they are not equivalent:

| Runtime | What works |
|---------|-----------|
| **Claude Code** | Everything. Open the folder: `CLAUDE.md` auto-loads and routes to the rest, the gate skill loads, the hooks enforce, requests move through `workflows/` as files and the log tracks the deadlines. |
| **claude.ai Projects** | Upload the files as project knowledge and paste the block from `BOOTSTRAP.md` into the project instructions. The rules bind by instruction, not enforcement, no hooks or skills run here. Output comes back in chat; you file it and own the deadline board. |
| **Other LLMs (ChatGPT, Gemini, anything with a context window)** | Same as Projects, via `BOOTSTRAP.md`. Agent tools that read `AGENTS.md` (Codex, Cursor) get routed automatically. |

2. Fill in the retention schedule (the one required setup step above), and put a name in the `rules.md` approval header, the rules govern the operator, and somebody has to govern the rules.
3. Paste an inbound request. For example: *"Email from jane@example.com, the address on her account: please delete everything you have on me."*
4. Claude returns the output block: classification, verification status, decision, due date, drafted reply, internal action list, and a log line.
5. A human reviews the action list and runs any deletions. The operator drafts. People execute the destructive steps.
6. Audit the first few outputs against `rules.md` before trusting the instance unattended. The output contract exists so a human can check the reasoning, not just admire the formatting.

Feed it three real requests in a row. The output should be complete enough to act on without rewriting it.

---

## What it will not do

- It does not give legal advice. It runs operational triage against documented rules. For anything that needs a licensed professional, it escalates.
- It does not execute deletions or any destructive change. It writes the plan. A human runs it.
- It does not refuse a request on its own authority. Refusals carry regulatory risk and get human sign-off.
- It does not invent retention periods, records, or legal bases you have not documented.

This is a triage and drafting aid, not a compliance certification. Identified issues should be reviewed with the appropriate licensed professional for your jurisdiction.

## Trust, but read the hooks

You should audit anything you download before letting an AI run it, including this. The two hooks in `.claude/hooks/` are each about twenty lines of bash; read them before first use.

- `protect-governance-files.sh` blocks the operator from editing `rules.md`, `identity.md`, and `reference/retention-exceptions.md`.
- `request-log-reminder.sh` nudges the operator to append the log line whenever a response file is written.

Honest limits: they are guardrails, not security boundaries. They watch the Write and Edit tools, not shell commands; the guard needs `python3` and quietly allows everything without it; and they only run in Claude Code. The rules they enforce are also written into `CLAUDE.md` and the gate skill, so the operator follows them in any runtime, the hooks just remove the trust requirement where they can.

---

## Why this is built the way it is

GDPR gives this operator something most workflows do not have: external, verifiable decision logic. The one-month clock, the erasure exceptions in Article 17(3), the identity-verification duty. These are rules a stranger can trust on sight, because the trust comes from the regulation rather than from the person who wrote the folder.

That is also why the hard rules are written as hard rules. "Use good judgment" is not a rule. "Data under a legal retention obligation is not deleted, retain it and name the basis in the reply" is.

---

Version 1.1.0, see `CHANGELOG.md`. Built by Tiffany Coyle, Coyle Co. ([coyleco.no](https://coyleco.no))

*Make it make sense. Fix the right problem first.*
