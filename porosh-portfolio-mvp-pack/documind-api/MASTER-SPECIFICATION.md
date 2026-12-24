# MASTER SPECIFICATION

## Product
DocuMind — Document Intake & Review Workspace

## User problem
A practical document intake tool with structured extraction, human review, and traceable revisions.

## Target reviewer
A hiring manager or engineer should be able to understand the problem, run the app locally, complete the core journey in under five minutes, inspect the architecture and execute tests.

## MVP user stories
1. Upload PDF/image with strict size/type validation.
2. Extract text using a pluggable local adapter; include deterministic demo extractor when OCR binary is absent.
3. Map fields into a typed document record (vendor, invoice number, dates, subtotal, tax, total).
4. Show extracted values with confidence/needs-review state; never fabricate confidence.
5. Human reviewer corrects fields and saves a revision with before/after audit.
6. Filter/search documents and export reviewed records as CSV/JSON.
7. Document detail shows processing timeline and validation issues.

## Architecture — MVP first
**MVP:** Modular monolith, FastAPI routers → application services → repository interfaces → SQLAlchemy SQLite in-memory adapter. OCR is a provider interface; local deterministic demo mode must run without paid API credentials. Keep file storage local temp/data directory and clearly document retention.

**Growth architecture:** PostgreSQL SQLAlchemy adapter + Alembic migrations, object storage adapter (S3-compatible), optional Redis + worker queue for async OCR, and OpenTelemetry/Grafana stack as opt-in. No vector database or LLM dependency in MVP; add only when a retrieval use case is justified.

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
