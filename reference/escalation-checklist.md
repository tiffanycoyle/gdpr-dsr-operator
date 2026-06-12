# escalation-checklist.md

**Version:** 1.0, 2026-06-13. Initial versioned release. Edits bump this version and add a line here, following the sign-off in the rules.md header.
Run this list against every request. If any box is checked, the operator stops, produces the output block with the decision set to escalate, and names the trigger. Escalation is not a failure. It is the operator knowing the edge of its own authority.

## Escalate if any of these is true

- [ ] Identity could not be verified after one attempt.
- [ ] The request involves special-category data (health, biometric, racial or ethnic origin, religious or political belief, sexual orientation, trade-union membership) and the handling is not routine.
- [ ] There is a legal-basis conflict the operator cannot resolve from documented policy.
- [ ] The request is from or about a minor.
- [ ] A third party is requesting on someone else's behalf and proof of authority was requested and not provided, or the authority given is unclear.
- [ ] An active legal dispute, litigation hold, or chargeback touches the requested data and the scope is unclear.
- [ ] Law enforcement or a regulator is actively involved (an open complaint, inquiry, or order). A threat to report is not involvement.
- [ ] The erasure request hits a record type with no entry in the retention schedule, or one marked UNKNOWN.
- [ ] A data transfer outside the EEA is raised and the basis is unclear.
- [ ] The request looks manifestly excessive (repeat of an identical request with no change) and a refuse-or-charge decision is needed.

## What an escalation hands to the human

- The classification and verification status.
- The specific trigger, named.
- Everything the operator already worked out, so the human is not starting cold.
- A clear question or decision for the human to make.

A good escalation is not "I don't know, you deal with it." It is "here is the request, here is what I established, here is the one thing that needs your call, and here is why."
