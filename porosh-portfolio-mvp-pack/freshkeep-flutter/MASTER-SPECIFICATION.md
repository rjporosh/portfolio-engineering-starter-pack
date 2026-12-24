# MASTER SPECIFICATION

## Product
FreshKeep — Pantry & Food Expiry Companion

## User problem
An offline-first pantry tracker that reduces forgotten groceries and food waste.

## Target reviewer
A hiring manager or engineer should be able to understand the problem, run the app locally, complete the core journey in under five minutes, inspect the architecture and execute tests.

## MVP user stories
1. Add pantry item, quantity, unit, category and expiry date.
2. Home screen groups items into expired/expiring soon/fresh.
3. Search, filter, edit, consume and delete items.
4. Local reminders for upcoming expiry.
5. Offline CRUD persists across restarts.
6. Export/import JSON backup.

## Architecture — MVP first
**MVP:** Feature-first Clean Architecture with presentation/domain/data boundaries, Riverpod providers, repository interface and Drift SQLite as local source of truth. No backend, Firebase, Docker or cloud dependency required.

**Growth architecture:** Add sync API, UUID/outbox, idempotent delta sync, conflict resolution and optional push reminders. Keep shared_preferences limited to theme/onboarding settings.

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
