# MASTER SPECIFICATION

## Product
PocketLedger — Offline-First Personal Finance Tracker

## User problem
A privacy-minded expense tracker that works without a network connection.

## Target reviewer
A hiring manager or engineer should be able to understand the problem, run the app locally, complete the core journey in under five minutes, inspect the architecture and execute tests.

## MVP user stories
1. Add income/expense with amount, category, date, note.
2. Monthly summary with totals and category breakdown.
3. Search/filter transactions and edit/delete.
4. All CRUD works in airplane mode and survives app restart.
5. CSV export and local backup/restore.
6. Optional account/sync toggle can be a clearly labelled phase-2 placeholder; do not fake cloud sync.

## Architecture — MVP first
**MVP:** Single Android app, feature-based packages, MVVM/UDF, Repository pattern, Room as the source of truth. No backend, login, Redis, RabbitMQ or Docker required to demonstrate value.

**Growth architecture:** Add a small sync API, transactional outbox table, UUID client IDs, idempotency keys, delta sync and conflict policy. WorkManager sync is optional and must never block offline CRUD.

## Security baseline
- Validate input at API and domain boundaries.
- Enforce authorization on the server, not only in the UI.
- Use parameterized ORM queries; never concatenate user input into SQL.
- Hash passwords using Argon2id or the framework's maintained password encoder.
- Rate-limit authentication and sensitive endpoints.
- Lock account after configurable consecutive failed attempts; provide safe recovery flow.
- Use short-lived access tokens, refresh-token rotation and revocation where applicable.
- Support correlation IDs and idempotency keys for retried write operations.
- Redact credentials, tokens, personal data and sensitive monetary values from logs.
- Return stable error codes and user-safe messages; keep stack traces only in protected developer logs.

## Logging baseline
Configurable per category: application, error, exception, audit, query and slow-query. Root folder configurable. Daily files under `ApplicationLogs/YYYY-MM-DD/` or a documented equivalent. Query duration and slow-query threshold configurable. Do not write ANSI red escape sequences to files; use structured severity levels so terminals/viewers can colorize warnings. Log downloads must be superadmin-only if implemented.

## UI quality
Responsive, polished, branded UI; useful screen density; consistent typography; accessible contrast and touch targets; no clipped content or horizontal overflow at 360px, tablet and desktop widths. Include loading, empty, error, success and offline states. Do not use dead buttons, fake charts or hardcoded business metrics.

## Release and handover
Each milestone updates RELEASE-NOTES.md with date, changes, migrations, and QA steps. Before context/token exhaustion, stop feature work and update AI-HANDOVER.md, ROADMAP.md and RELEASE-NOTES.md with exact completed work, tests/commands, failures/root causes/fixes, tradeoffs, remaining tasks and one exact next command.
