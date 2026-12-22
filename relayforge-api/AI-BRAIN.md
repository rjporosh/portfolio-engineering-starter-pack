# AI-BRAIN.md — Project Operating Memory

## Mission
Build a small, polished, production-minded portfolio product that solves the documented problem. Prefer a complete, verifiable vertical slice over broad unfinished scope.

## Non-negotiable rules
1. Read `AI-BRAIN.md`, `MASTER-SPECIFICATION.md`, `ROADMAP.md`, `RELEASE-NOTES.md`, and `AI-HANDOVER.md` before changing code.
2. Continue from the current repository state. Do not recreate, overwrite, or refactor working code without evidence and a clear reason.
3. Do not claim a test/build passed unless you ran it and captured the result. Never fabricate coverage, benchmarks, screenshots, deployments, or production scale.
4. Keep dependencies minimal and pinned. Choose one ORM/data access approach; do not mix libraries without an ADR.
5. Keep optional infrastructure optional. The default local profile must run without Redis, RabbitMQ, Grafana, cloud credentials, or paid APIs.
6. Use safe defaults, least privilege, tenant isolation, input validation, parameterized database access, rate limiting, secure headers, and secret redaction.
7. Never log passwords, access/refresh tokens, API secrets, authorization headers, raw document contents, or unmasked sensitive financial/PII fields.
8. Preserve offline-first behavior in mobile projects. Local database is the source of truth; preferences are only for small settings.
9. Every feature must include tests, docs, API/UI states, and release-note entries appropriate to its scope.
10. Keep UI polished, responsive, accessible, consistent, and content-dense without cramped controls or artificial whitespace.

## Token/time exhaustion protocol
When context/token budget is getting low, STOP starting new work. Finish the current safe operation, run the smallest relevant verification, then:
- Update `AI-HANDOVER.md` with exact completed work, files changed, commands run, pass/fail output, known bugs, root causes, fixes, trade-offs, and unverified items.
- Update `ROADMAP.md` checkboxes and `RELEASE-NOTES.md` only for work actually completed.
- Record the exact next command(s), working directory, environment/profile and expected result for the next agent.
- State the first file and first task the next agent must inspect/do.
- Do not commit half-broken code merely to create a checkpoint. Do not say “done” when incomplete.

## Git identity and commits
Use author/committer identity:
- Name: `MD. IKRAMUL ISLAM SIDDIQUE POROSH`
- Email: `poroshdeveloper@gmail.com`
Before committing, inspect `git config user.name` and `git config user.email`; set locally if needed. Never rewrite existing history unless explicitly requested. Use meaningful Conventional Commit messages, e.g. `feat(webhooks): add signed delivery retries`.
Do not include AI vendor/agent names in source files, commits, docs, UI, or product branding. Do not falsify authorship of third-party contributions.

## Definition of done
A milestone is done only when its acceptance criteria, automated tests, docs, and verification evidence are complete. Report limitations honestly. Build warnings/errors must be zero where toolchains permit; if third-party/toolchain warnings remain, document exact source rather than hiding them.
