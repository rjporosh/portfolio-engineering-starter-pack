# MASTER SPECIFICATION

## Product
QueueCare — Clinic Appointment & Queue Companion

## User problem
A lightweight appointment companion with offline drafts and clear queue status.

## Target reviewer
A hiring manager or engineer should be able to understand the problem, run the app locally, complete the core journey in under five minutes, inspect the architecture and execute tests.

## MVP user stories
1. Browse seeded clinics and available appointment slots.
2. Create an appointment request and save it locally.
3. Offline mode clearly shows draft/pending status; never invent a confirmed queue token.
4. When online, sync request to API and show server-confirmed status/token.
5. View appointment history, cancel request and notification preferences.
6. Demo mode can use bundled clinic data and a local mock API adapter, visibly labelled.

## Architecture — MVP first
**MVP:** Feature-first mobile app, MVVM-style hooks/view-model layer, repository pattern, SQLite local persistence, typed API client. One small backend can be added after mobile UX is proven; use local demo data first.

**Growth architecture:** Add backend API + PostgreSQL, UUID/idempotency outbox sync, conflict handling, push notifications and optional worker queue. Expo SDK 58 is selected because SDK 59 is still beta on 2026-12-24.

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
