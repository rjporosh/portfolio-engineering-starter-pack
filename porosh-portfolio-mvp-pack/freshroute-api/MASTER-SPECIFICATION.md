# MASTER SPECIFICATION

## Product
FreshRoute — Local Produce Inventory & Reservation Portal

## User problem
A small marketplace workflow that helps producers list fresh lots and customers reserve available stock safely.

## Target reviewer
A hiring manager or engineer should be able to understand the problem, run the app locally, complete the core journey in under five minutes, inspect the architecture and execute tests.

## MVP user stories
1. Producer creates a product lot with quantity, unit, harvest date, price and availability.
2. Public catalogue filters by category, location and availability.
3. Customer reserves a quantity; server validates stock and prevents overselling in a transaction.
4. Producer confirms/cancels; customer sees reservation state.
5. Lot detail shows producer, harvest date and traceability timeline.
6. Admin view manages users/lots and reviews audit events.
7. Seed demo users and lots; clearly label demo credentials.

## Architecture — MVP first
**MVP:** Modular monolith with package-by-feature; REST controller → application service → Spring Data repository → H2 in-memory. Use transaction boundaries around reservations and optimistic locking (`@Version`) to prevent overselling. Angular SPA in same repository.

**Growth architecture:** PostgreSQL profile with Flyway migrations and integration tests, optional Redis for cache/rate limiting and RabbitMQ for notifications, OpenTelemetry + Micrometer metrics. No microservices or CQRS framework in MVP.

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
