# Changelog

The product version. Individual reference files and rules.md carry their own version headers (CLAUDE.md Rule 8); this file tracks the package as a whole.

## 1.1.0: 2026-06-13

The ICM structure release. Decision logic unchanged (pressure-tested 2026-06-12).

- Routing layer: CLAUDE.md map, CONTEXT.md router, per-step load tables
- Request pipeline: `workflows/` (requests → responses → closed) with request and response templates, `_pending-verification` filename state, and an append-only request log carrying the due-date deadline board
- Layer 3: `dsr-request-gate` skill; two Claude Code hooks (governance-file guard, request-log reminder)
- Versioning: approval header on rules.md, version headers on all reference files
- Multi-runtime entry points: BOOTSTRAP.md (chat runtimes), AGENTS.md (non-Claude agent tools)
- Packaging: acceptance tests, deployment matrix and hook-transparency note in README, LICENSE provenance line corrected

## 1.0.0: 2026-06-12

Initial release: operator identity, rules.md Steps 0–8, four worked examples, four reference docs.
