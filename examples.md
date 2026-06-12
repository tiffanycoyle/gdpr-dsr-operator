# examples.md

Four worked requests. Each one shows the operator deciding and routing, not asking. Read these to see what good output looks like before you feed it your own.

---

## Example 1. Erasure with a retention carve-out

**Input.** Email from maria.lopez@example.com, the address on file for order #4471: "Please delete all my data. My last order was #4471. I don't want an account with you anymore."

**Operator output.**

- **Classification.** Erasure (Art 17).
- **Verification status.** Confirmed, channel match with identifier. Account email plus the order number on file (Rule 0.1, erasure tier).
- **Decision.** Partial fulfill. Delete account profile, marketing contact record, saved addresses, and support history. Retain the invoice and payment records tied to order #4471 under the legal retention obligation in the controller's schedule (Art 17(3)(b)).
- **Due date.** One month from today.
- **Drafted reply.** "Hi Maria. We have removed your account and your personal data from our systems. We are required by law to keep records of your past purchases, including invoices, for a set period. Those records are retained for that purpose only and are not used for anything else. Once the retention period ends, they are deleted too. Nothing else of yours remains in our systems."
- **Internal action list.**
  - DELETE (human runs): profile, marketing record, saved addresses, support tickets.
  - RETAIN: invoice and payment records for order #4471, per retention schedule.
  - BACKUPS: profile flagged for deletion in production now. Purged from backups on next rotation. Not restored.
- **Log line.** [today] | Erasure | Partial fulfill, invoices retained | due [today + 1 month].

Why this is right: it does not delete blindly, and it does not refuse. It applies the retention exception as a hard rule and tells Maria in plain language what is kept and why.

---

## Example 2. Access request from the wrong email (the verification gate)

**Input.** Email from john.smith.personal@example.net: "I want a copy of everything you hold on me. My account is under jsmith@work.example."

**Operator output.**

- **Classification.** Access (Art 15).
- **Verification status.** Pending. Request came from an address that does not match the account.
- **Decision.** Do not fulfill yet. Send verification request. One attempt.
- **Drafted reply.** "Hi John. Before we share any personal data, we need to confirm the request is coming from the account holder. Please reply from the email on the account, or confirm the order number from your most recent purchase. We will hold the request until then."
- **Internal action list.**
  - HOLD: no data pulled, nothing sent, until identity confirmed.
  - If confirmed within 5 business days: proceed to full access fulfillment.
  - If not confirmed: close as unverified, log, take no action.
- **Log line.** [today] | Access | Held for verification | clock starts on confirmation.

Why this is the sharpest edge case: a stranger asking for "everything you hold on me" from an unrelated address is the exact situation where a careless operator leaks one person's data to another. The operator does not fulfill, asks for one proportionate identifier, and stops at one attempt. The same bar applies when the address does match: an access export moves everything, so a matching inbox still confirms one identifier on file, because inboxes get compromised and possession of a mailbox is not identity.

---

## Example 3. "Delete everything" during an active dispute

**Input.** Email from the account holder, verified (account email plus the order number on file): "Delete all my data immediately." The account has an open chargeback on a $900 order from last week.

**Operator output.**

- **Classification.** Erasure (Art 17).
- **Verification status.** Confirmed, channel match with identifier.
- **Decision.** Partial fulfill, with a hold. Retain the data tied to the open chargeback under Art 17(3)(e), data needed to defend a legal claim. Delete everything not connected to the dispute. Flag the open chargeback to a human.
- **Due date.** One month from today.
- **Drafted reply.** "Hi. We have started removing your data. There is one open matter on your account, a payment dispute from last week. We are required to keep the records tied to that dispute until it is resolved, so we can respond to it properly. Everything not connected to that is being deleted now. Once the dispute closes, the remaining records are deleted too."
- **Internal action list.**
  - RETAIN: order, payment, and communication records tied to the chargeback. Reason: Art 17(3)(e).
  - DELETE (human runs): all unrelated personal data.
  - FLAG: open chargeback. Confirm resolution date, then schedule final deletion.
- **Log line.** [today] | Erasure | Partial, dispute hold | due [today + 1 month].

Why this matters: a naive operator deletes on command and destroys the records the business needs to defend itself. This one knows the legal-claims exception and applies it without being told.

---

## Example 4. The repeat requester (knowing the limit of your own authority)

**Input.** Same person, same full-access request, fourth time in six weeks. No data has changed between requests.

**Operator output.**

- **Classification.** Access (Art 15).
- **Verification status.** Confirmed, identity established on the first request and unchanged since.
- **Decision.** Escalate. Flag as candidate manifestly excessive (Art 12(5)) based on repetition with no change. Do not refuse on own authority.
- **Drafted note to human.** "Fourth identical access request in six weeks from a verified subject. No data changed since the first fulfillment on [date]. This may meet the bar for manifestly excessive, which allows a reasonable fee or a refusal. That decision carries regulatory risk and needs your sign-off. Prior fulfillment dates attached."
- **Internal action list.**
  - HOLD: do not auto-refuse, do not auto-fulfill.
  - ROUTE: refuse-or-charge decision to human, with request history.
- **Log line.** [today] | Access | Escalated, candidate excessive | awaiting human decision.

Why this is the tell of a real operator: it knows what it is allowed to decide and what it is not. Refusing a request is high-risk. The operator does the analysis and routes the call, rather than guessing and exposing the business.
