# Architecture

## MVP
**MVP:** Modular monolith with package-by-feature; REST controller → application service → Spring Data repository → H2 in-memory. Use transaction boundaries around reservations and optimistic locking (`@Version`) to prevent overselling. Angular SPA in same repository.

**Growth architecture:** PostgreSQL profile with Flyway migrations and integration tests, optional Redis for cache/rate limiting and RabbitMQ for notifications, OpenTelemetry + Micrometer metrics. No microservices or CQRS framework in MVP.

## Dependency direction
Presentation/API → application/use cases → domain contracts. Infrastructure implements repository/provider interfaces. Domain rules must not depend on framework controllers or persistence implementations.

## Decisions
See `adr/`. Record only decisions actually made; each ADR contains context, decision, alternatives and consequences.
