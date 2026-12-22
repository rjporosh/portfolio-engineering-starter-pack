# MASTER-SPECIFICATION.md

## Product goal
A hyperlocal marketplace where farmers and fishers publish fresh lots and nearby customers reserve available quantities with traceability.

## Target users and measurable demo outcome
A reviewer must understand the problem in under 30 seconds and complete the documented demo in under 5 minutes. Provide seeded demo data and a repeatable local setup.

## Architecture
- Modular monolith first; avoid premature microservices.
- API versioning (`/api/v1`), DTO validation, consistent Problem Details-style errors.
- Domain/application/infrastructure/presentation boundaries appropriate to the framework.
- Repository/provider interfaces for persistence. InMemory is the zero-dependency demo profile; durable DB is the recommended persistent profile.
- InMemory is explicitly ephemeral and must never be represented as durable production storage.
- Relational adapters: PostgreSQL, MySQL, SQL Server, Oracle Database (PL/SQL is its procedural SQL language, not a separate database engine). MongoDB is a document-store adapter with documented feature differences.
- Vector search is a separate optional capability adapter (e.g. pgvector or a dedicated vector store), not a drop-in replacement for transactional storage.
- Redis and RabbitMQ are optional acceleration/messaging adapters. With them disabled, use a bounded in-process implementation suitable for single-instance local demo. Document that in-process queues are not durable across restarts and are not multi-instance safe.
- Configuration through environment variables and `.env.example`; never commit real secrets.

## Required platform capabilities
### Security
- Authentication: short-lived access tokens, rotating refresh tokens, refresh-token family reuse detection and revocation.
- OAuth Google sign-in using standard OIDC validation; local development callback documented.
- RBAC and tenant scoping enforced server-side on every resource query.
- Configurable failed-login threshold (default 3) with temporary lockout/progressive delay, generic auth errors, secure password reset tokens, one-time use and expiry.
- API key creation, hashing at rest, scoped permissions, rotation and revocation where relevant.
- Rate limiting by IP and authenticated tenant/user; return standard 429 with retry metadata.
- Idempotency keys for non-idempotent writes; persist request fingerprint and response safely.
- CORS allowlist, security headers, request size limits, upload validation and safe error responses.
- SQL injection prevention through parameterized queries/ORM; never concatenate untrusted input into SQL.
- Threat model and security checklist. Do not claim a security audit has occurred unless performed.

### Observability and logs
- Configurable log root and independent switches for ApplicationLog, ErrorLog, ExceptionLog, QueryLog, SlowQueryLog, AuditLog, RegularLog, PerformanceLog.
- Daily folders/files under a configurable root, e.g. `ApplicationLogs/dd-MM-yyyy/application.log`, `error.log`, `exception.log`, `query.log`, `slow-query.log`, `audit.log`, `performance.log`.
- Structured JSON logs with UTC timestamps, severity, service, environment, traceId, correlationId, requestId and duration.
- Query telemetry records query fingerprint/operation, start/end timestamps, elapsed milliseconds, provider and outcome. Parameter values are redacted by default.
- Configurable slow-query threshold in milliseconds; slow events use WARNING/ERROR severity and terminal coloring only when supported. Persist machine-readable severity; color is a console presentation concern.
- Audit logs are append-only from application perspective and access-controlled. Never expose arbitrary log paths or allow path traversal.
- Mask secrets and sensitive values before any sink. Log encryption at rest should be provided by encrypted volume/KMS; do not invent custom cryptography.
- Log download endpoint requires privileged role, date/type allowlists, pagination/size caps and audit event. No arbitrary filesystem download.
- OpenTelemetry traces/metrics/log correlation. Optional Prometheus/Grafana/Loki/Tempo profile with documented docker compose.
- Health endpoints distinguish liveness and readiness and report optional dependencies without crashing default profile.

### API quality
- OpenAPI/Swagger with professional title, version, descriptions, tags, auth schemes, request/response examples, validation and error schemas.
- Pagination, filtering, sorting allowlists, consistent response envelopes only where useful.
- Correlation ID accepted/generated and returned in response headers.
- Graceful error handling: safe client message + stable error code + correlation ID; detailed stack trace only in protected server logs.
- Release notes include date, changes, migrations, test instructions and known limitations.
- Postman collection + environment, pre-request token refresh, scripts to capture tokens/IDs, assertions and cleanup where safe.

### Quality gates
- Unit, integration, functional/API, smoke, load, stress and performance test suites.
- Tests must run locally with documented commands and deterministic seed data.
- CI runs format/lint, build, unit/integration tests, dependency/security checks and container build.
- Load/stress tests are opt-in and bounded; include baseline methodology and measured results only after execution.
- Dockerfile and docker-compose for default profile; optional profile for Redis/RabbitMQ/observability.
- No hidden dependency on paid services.

## Product-specific scope
- Producer, customer, operator and superadmin roles
- Producer profiles and verified status workflow
- Fresh lot listing with quantity, unit, harvest/catch time and best-before
- Atomic reservation to prevent overselling
- Order state machine: placed, accepted, packed, ready, completed, cancelled
- Idempotent order creation and cancellation
- Lot traceability and immutable audit events
- Geo-radius search behind a provider interface; simple area search fallback
- Optional notification worker; in-app notification fallback
- Admin export with audited authorization

## Acceptance demo
Create a producer, publish a fish lot, reserve stock as a customer, attempt a competing reservation, and demonstrate no overselling.

## Explicit non-goals for MVP
- Multi-region distributed deployment.
- Kubernetes unless the MVP demonstrably needs it.
- Claims of compliance (PCI, HIPAA, ISO, SOC2) without formal controls/audit.
- Real money movement or production payment processing.
- Unbounded plugin/provider matrix. Implement one durable DB adapter first, plus InMemory; add other adapters only after tests and ADRs.

## UI and presentation
If an admin/demo UI is included: use a coherent design system, clear typography, accessible contrast, responsive desktop/tablet/mobile layouts, meaningful icon labels, loading/empty/error/success states, no horizontal overflow, and no fake analytics. Prefer a small high-quality demo console over a sprawling dashboard.
