# STACK-LOCK.md — freshroute-api

## Locked backend stack
Java 25 LTS + Spring Boot 4.0.x + Spring Security + Spring Data JPA + Hibernate + Flyway + PostgreSQL 17

## Locked frontend stack
Angular 22 + TypeScript + Angular Material + RxJS + Angular Router + Reactive Forms

## Persistence and infrastructure decisions
- Primary local profile: InMemory only for tests/quick demo; it is ephemeral and must be labelled as such.
- Primary durable database: PostgreSQL 17 with migrations.
- First release implements PostgreSQL plus InMemory. Other database adapters are deferred until a real use case and contract tests exist.
- Redis and RabbitMQ are optional profiles; default local startup must not require them.
- Observability: OpenTelemetry SDK/exporter integration; optional Docker Compose profile for Grafana, Prometheus, Loki and Tempo.
- Docker Compose default profile starts the API, frontend and PostgreSQL. Optional profile starts Redis/RabbitMQ/observability.
- Authentication: secure server-side session or short-lived access + rotating refresh strategy, with documented CSRF/XSS considerations. Google OIDC is optional local configuration; local demo login must work without Google credentials.

## Fixed engineering choices
- Backend owns business rules, validation, authorization and persistence.
- Frontend is a separate application under `apps/web/`; backend lives under `apps/api/` (or conventional framework root if generator constraints require it, but document the choice).
- API prefix `/api/v1`.
- OpenAPI is the contract. Generate or validate frontend API types from it.
- Use one ORM and one migration tool only.
- Use exact dependency versions and commit lockfiles.
- No extra backend, frontend or state-management framework without ADR and explicit approval.

## Product reason
Angular demonstrates enterprise-style structure, typed forms, routing and maintainable feature modules.

## Prohibited stack drift
Do not replace the assigned frontend with another React meta-framework, Angular, Vue, Svelte or plain HTML. Do not replace the backend framework, ORM, database, package manager or test framework. Do not add GraphQL alongside REST for MVP.
