# MASTER SPECIFICATION

## Product
FieldOps — Offline Field Inspection Companion

## User problem
A field inspection checklist app that remains useful in low-connectivity environments.

## Target reviewer
A hiring manager or engineer should be able to understand the problem, run the app locally, complete the core journey in under five minutes, inspect the architecture and execute tests.

## MVP user stories
1. View assigned inspection templates and jobs from seeded local data.
2. Start an inspection and complete checklist items.
3. Add notes and capture photo evidence metadata (file storage local).
4. Autosave drafts and resume after app restart.
5. Generate inspection summary/export.
6. Show offline/sync state explicitly; do not pretend a local draft was uploaded.

## Architecture — MVP first
**MVP:** Single MAUI app with feature-oriented MVVM, CommunityToolkit.Mvvm, application services and repository interfaces. SQLite is local source of truth. No backend, Docker or message broker required for the demo.

**Growth architecture:** Add API + PostgreSQL, transactional outbox, UUID/idempotency, foreground sync and optional background sync. Platform-specific services remain behind interfaces; OS background work is best-effort.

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
