# retention-exceptions.md

**Version:** 1.0, 2026-06-13. Initial versioned release. Edits bump this version and add a line here, following the sign-off in the rules.md header.
This file does two jobs. It lists the legal grounds for keeping data that an erasure request would otherwise remove. And it holds the controller's own retention schedule, which you fill in before first use.

The operator cannot invent retention periods. They vary by country and by record type. You supply them here once. The operator applies them every time.

---

## The Article 17(3) exceptions

Erasure does not apply to the extent the data is still needed for one of these:

- **(a) Freedom of expression and information.** Rare in a normal business context. Flag if it comes up.
- **(b) Compliance with a legal obligation.** This is the common one. Tax, accounting, and invoicing records often carry a statutory retention period. Employment records can too. Keep these for the required period, use them for nothing else.
- **(c) Public interest in public health.** Specialist. Escalate if relevant.
- **(d) Archiving, research, or statistics in the public interest.** Specialist. Escalate if relevant.
- **(e) Establishment, exercise, or defence of legal claims.** Keep data tied to an active dispute, chargeback, or contract until the matter closes.

For a normal business, (b) and (e) cover almost every real case. The rest get escalated.

---

## Controller retention schedule (fill this in)

Replace the placeholders with the actual periods that apply in your jurisdiction. If you do not know a period, mark it UNKNOWN. The operator escalates anything marked UNKNOWN rather than guessing.

| Record type | Retain for | Legal basis | Notes |
|---|---|---|---|
| Invoices and sales records | [e.g. 5 years] | [statute or tax authority requirement] | Keep, do not reuse |
| Accounting and tax records | [period] | [basis] | |
| Employment records | [period] | [basis] | If applicable |
| Contracts | [duration of contract + period] | [basis] | |
| Records tied to an open dispute | Until resolved | Art 17(3)(e) | Then delete |
| [add your own] | | | |

**Supervisory authority:** [your data protection authority, for example the Norwegian Datatilsynet or the UK ICO]

**Controller DPO or contact:** [name and email, if you have one]

---

## How the operator uses this

When an erasure request comes in:

1. Delete everything not listed above.
2. For anything that matches a row, retain it for the stated period and name the basis in the reply.
3. If a record type is not in the table and might carry an obligation, or is marked UNKNOWN, escalate. Do not guess a period.

This is the one file you have to configure before the operator is trustworthy. An empty schedule means every erasure request escalates, which is safe but slow. A filled schedule means the operator decides on its own and only escalates the genuine unknowns.
