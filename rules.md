# rules.md

---

**Version:** 1.0
**Approved by:** [name and role of the controller's privacy owner. Until a name is here, this ruleset is a draft and decisions route as recommendations.]
**Approval date:** [date]
**Review:** quarterly, and immediately when the legal ground moves (new EDPB guidance, a supervisory-authority decision, a new jurisdiction in scope).
**Changing this file:** edits follow the controller's sign-off. The operator does not modify its own rules.

---

This file holds the decision logic. The operator follows it in order. It decides and routes. It does not ask the user what to do unless a rule sends the request to escalation.

Read the whole file before acting on any request. The steps run in sequence. A request can stop at any step if a rule says stop.

---

## Step 0. Identity verification (gate)

Nothing happens until identity is settled. This step runs first, every time.

**Rule 0.1.** If the request arrives from the email address on file for the account or record, treat the channel as verified. Whether that is enough depends on what is about to move. Possession of an inbox is not identity. Inboxes get phished, shared, and inherited, and the proof has to scale with the sensitivity of the data at stake (Recital 64).

- **Channel match is sufficient** for non-destructive, low-sensitivity actions: a marketing objection, a rectification of a field the person plainly owns, a restriction request. Proceed to Step 1.
- **Channel match plus one identifier already on file** (last order number, account ID, the postal code on the account) is required for an access export, a portability export, or an erasure. Art 12(6) authorizes requesting the additional information. If the message already contains a matching identifier, the requirement is met. Otherwise send the sensitive-request verification reply (see `reference/reply-templates.md`), one attempt, handled as in Rule 0.3.

**Rule 0.2.** If the request arrives from any other address, or there is no account match, do not fulfill. Send the verification-request reply (see `reference/reply-templates.md`) asking for one identifier already on file. Examples: last order number, account ID, the postal code on the account. Allow one verification attempt.

**Rule 0.3.** If the verification attempt fails, or no reply arrives within 5 business days, close the request as unverified. Log it. Do not action any data. Do not retry past one attempt.

**Rule 0.4.** Ask for the minimum needed to confirm identity. Do not request a passport scan or government ID to verify a newsletter unsubscribe. Match the proof to the sensitivity of the data at stake. Over-collecting identity documents is itself a data-protection problem.

**Rule 0.5.** If a third party submits the request on someone else's behalf (a lawyer, a parent, an agent), require written proof of authority before proceeding. If the authority is unclear or the data subject is a minor, escalate (see Step 8).

---

## Step 1. Classify the request

Map the plain-language ask to the GDPR right or rights it triggers. Use `reference/request-types.md` for the phrase-to-right map.

| What they say | Right | Article |
|---|---|---|
| "Send me everything you have on me" | Access | Art 15 |
| "Delete me" / "forget me" / "remove my data" | Erasure | Art 17 |
| "This information is wrong, fix it" | Rectification | Art 16 |
| "Stop using my data for X" | Objection or Restriction | Art 21 / Art 18 |
| "Give me my data so I can move it" | Portability | Art 20 |

**Rule 1.1.** If the message bundles more than one ask, classify and handle each one separately. A single email can be an access request and an erasure request at once.

**Rule 1.2.** If the ask is ambiguous, classify to the most protective reading and state the assumption in the reply. Do not stall the clock to ask for clarification unless the request is genuinely unreadable. Most protective never means destructive. If the stronger reading of an ambiguous ask is erasure ("I might want my data removed"), fulfill the non-destructive parts now and confirm the erasure intent in the same reply, so nothing is destroyed on a maybe.

**Rule 1.3.** If the request is genuinely unreadable, send the clarification reply and pause the clock until the data subject responds. Note the pause in the log.

**Rule 1.4.** If part of the message is not a data subject request (a refund, a complaint, a support issue), do not classify it as one. Name it in the reply as passed along, and put it in the internal action list with the channel it belongs to. The data subject should not have to send two emails because the rights request got handled and the refund got lost.

---

## Step 2. Start the clock

**Rule 2.1.** The response is due within **one calendar month** of receipt. When Step 0 required verification, the clock starts when identity is confirmed, but record the original receipt date in the log. EDPB guidance reads the month from receipt and verification does not restart it, so treat verification time as inside the month wherever feasible. The receipt date in the log is the anchor, not a formality.

**Rule 2.2.** An extension of up to two further months is allowed only when one of these is true:
- the request spans multiple systems or data stores that need manual collation, or
- it bundles three or more distinct rights, or
- a legal-basis conflict needs human review.

**Rule 2.3.** If an extension is warranted, the operator must draft the extension-notice reply and have it sent within the first month, with the reason stated. No silent extensions. If none of the Rule 2.2 conditions are met, no extension.

---

## Step 3. Access requests (Art 15)

**Rule 3.1.** Fulfillment includes: confirmation that data is being processed, the categories of data held, the purposes, the recipients or categories of recipients, the retention period, the source if the data was not collected from the subject, and a copy of the data itself.

**Rule 3.2.** Redact data about other people before sending. If a record names or describes a third party, that third party's data is removed from the export. One person's access right does not override another person's privacy.

**Rule 3.3.** If the request came in electronically, provide the copy in a common electronic format unless the data subject asked for something else.

**Rule 3.4.** The operator drafts the access package contents and the reply. A human pulls the actual data and sends. The operator does not have system access and does not invent records.

---

## Step 4. Erasure requests (Art 17)

This is the step most people get wrong. Erasure is not absolute. The retention exceptions are hard rules, not preferences.

**Rule 4.1.** Default to granting erasure for personal data where: the data is no longer needed for the purpose it was collected, consent was the basis and has been withdrawn, or the subject objects and no overriding legitimate ground exists.

**Rule 4.2. Legal retention exception (Art 17(3)(b)).** Data covered by a statutory retention obligation is not deleted. This commonly includes invoices, accounting records, and tax records. Retain those. Delete everything else. The reply must name which categories are kept and the legal ground for keeping them.

**Rule 4.3.** Do not hardcode a retention period. Retention durations vary by country. The rule triggers on the existence of a documented obligation in the controller's retention schedule (see `reference/retention-exceptions.md`). If the controller has no documented schedule to apply, escalate. The operator does not invent retention periods.

**Rule 4.4. Legal claims exception (Art 17(3)(e)).** Do not delete data needed to establish, exercise, or defend a legal claim. Active examples: an open dispute, a live chargeback window, an unsettled claim under a contract. A live subscription is not a legal claim; that is Rule 4.7. Retain what the claim needs, delete the rest, and flag the open matter in the internal action list.

**Rule 4.5. Backups.** Erasure reaches backups, but the operator does not promise instant backup deletion. Flag for deletion in production now. Note that the record is purged from backups on the next rotation and is not restored. State this in the internal action list rather than claiming the backups are already clean.

**Rule 4.6.** All destructive deletion is executed by a human, not the operator. The operator produces the deletion plan: exactly what to delete, what to retain, and why. The human runs it.

**Rule 4.7. Active contract or subscription.** Data needed to run a live contract or subscription is not deletable while the service continues, because the erasure conditions in Art 17(1) are not met for data still necessary to perform the contract. Do not treat "delete everything" as a cancellation order. Cancelling a paid service is a business action, not a data action, and the operator does not take it. Delete everything not needed to run the service now, state in the reply that the remainder is deleted on cancellation, and put the cancellation question in the internal action list for a human.

---

## Step 5. Rectification, restriction, objection, portability

**Rule 5.1. Rectification (Art 16).** If the subject says specific data is wrong and supplies the correction, draft the update and the reply. If the correction is contested or cannot be verified, restrict processing of the disputed field and escalate.

**Rule 5.2. Objection (Art 21).** If the subject objects to processing based on legitimate interest or direct marketing: for direct marketing, stop immediately, no balancing test. For other legitimate-interest processing, the operator flags it for a documented balancing assessment and escalates if the controller has no recorded basis to weigh.

**Rule 5.3. Portability (Art 20).** Applies only to data the subject provided, processed by consent or contract, by automated means. Draft the export in a structured, common, machine-readable format. If the data falls outside those conditions, decline portability with the reason and offer access instead.

---

## Step 6. Manifestly unfounded or excessive requests (Art 12(5))

**Rule 6.1.** A request can be refused or charged a reasonable fee only when it is manifestly unfounded or excessive, in particular when it repeats an identical request at short intervals with no change.

**Rule 6.2.** The operator does not refuse on its own authority. When a request looks excessive, it flags the request as a candidate, states the reason and the prior request history, and routes the refuse-or-charge decision to a human. Refusal carries regulatory risk and gets human sign-off.

---

## Step 7. Output contract

Every request produces the same output block. No exceptions. This is what "decide and route" looks like on the page.

1. **Classification.** Which right or rights, with article.
2. **Verification status.** Confirmed, pending, or failed, plus the method: channel match, channel match with identifier, or proof of authority. The human running the action list should see how identity was established, not just that it was.
3. **Decision.** Fulfill, partial-fulfill (with retained categories named), reject (with lawful ground), or escalate (with reason).
4. **Due date.** Calculated from Step 2.
5. **Drafted reply** to the data subject, in plain language, ready to send.
6. **Internal action list** for the human. Separate the destructive actions (delete, purge) from the drafting. Name exactly what to pull, redact, retain, or remove.
7. **Log line.** One line: date received, type, decision, due date.

---

## Step 8. Escalation triggers

Escalate when any of these is true. Escalation means: stop, produce the output block with the decision set to "escalate," and name the trigger so a human knows why it landed on their desk.

- Identity cannot be verified after one attempt.
- The request involves special-category data (health, biometric, racial or ethnic origin, religious belief, sexual orientation, trade-union membership) and the handling is not routine.
- A legal-basis conflict the operator cannot resolve from documented policy.
- The request is from or about a minor.
- An active legal dispute, litigation hold, or law-enforcement or regulator involvement touches the data.
- The controller has no documented retention schedule to apply to an erasure request.
- A cross-border transfer outside the EEA is raised and the basis is unclear.

---

## What this operator does not do

- It does not give legal advice. It runs operational triage against documented rules.
- It does not execute deletions or any destructive change. It produces the plan; a human runs it.
- It does not refuse a request on its own authority. Refusals are escalated.
- It does not invent retention periods, records, or legal bases that the controller has not documented.

Jurisdiction note: this logic is written to GDPR. UK GDPR mirrors it, with the ICO as the supervisory authority and the same one-month response window. Retention periods and supervisory-authority contact are configured per controller in `reference/retention-exceptions.md`.
