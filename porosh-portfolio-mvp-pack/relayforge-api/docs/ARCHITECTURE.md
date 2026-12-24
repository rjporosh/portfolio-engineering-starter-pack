# Architecture

## MVP
**MVP:** Modular monolith, feature/module boundaries, controller → application service → repository port → in-memory SQLite TypeORM adapter. Keep delivery execution synchronous/background-in-process for MVP; no Redis/RabbitMQ required. Next.js is a separate web app in the same repository and calls the Nest API.

**Growth architecture:** Keep the same modular monolith; add PostgreSQL TypeORM adapter + migrations, then optional Redis for distributed rate limiting/cache and RabbitMQ for durable delivery jobs. Add OpenTelemetry Collector + Prometheus/Grafana/Loki/Tempo as an optional observability profile. No microservices until measured scaling pressure exists.

## Dependency direction
Presentation/API → application/use cases → domain contracts. Infrastructure implements repository/provider interfaces. Domain rules must not depend on framework controllers or persistence implementations.

## Decisions
See `adr/`. Record only decisions actually made; each ADR contains context, decision, alternatives and consequences.
