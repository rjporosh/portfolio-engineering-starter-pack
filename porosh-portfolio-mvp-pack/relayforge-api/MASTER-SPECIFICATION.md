# MASTER SPECIFICATION

## Product
RelayForge — Webhook Delivery & Reliability Console

## User problem
A lightweight webhook delivery platform with retries, signatures, replay, and observability.

## Target reviewer
A hiring manager or engineer should be able to understand the problem, run the app locally, complete the core journey in under five minutes, inspect the architecture and execute tests.

## MVP user stories
1. Create workspace and API endpoint.
2. Create and publish a webhook event with an idempotency key.
3. Sign outgoing payloads with HMAC-SHA256.
4. Deliver to a configurable test receiver; show attempt timeline and response status.
5. Retry failed delivery with bounded exponential backoff; manual replay.
6. Search/filter event history and inspect safe request/response metadata.
7. Dashboard shows real counts derived from stored data.

## Architecture — MVP first
**MVP:** Modular monolith, feature/module boundaries, controller → application service → repository port → in-memory SQLite TypeORM adapter. Keep delivery execution synchronous/background-in-process for MVP; no Redis/RabbitMQ required. Next.js is a separate web app in the same repository and calls the Nest API.

**Growth architecture:** Keep the same modular monolith; add PostgreSQL TypeORM adapter + migrations, then optional Redis for distributed rate limiting/cache and RabbitMQ for durable delivery jobs. Add OpenTelemetry Collector + Prometheus/Grafana/Loki/Tempo as an optional observability profile. No microservices until measured scaling pressure exists.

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
