# Architecture

## MVP
**MVP:** Single Android app, feature-based packages, MVVM/UDF, Repository pattern, Room as the source of truth. No backend, login, Redis, RabbitMQ or Docker required to demonstrate value.

**Growth architecture:** Add a small sync API, transactional outbox table, UUID client IDs, idempotency keys, delta sync and conflict policy. WorkManager sync is optional and must never block offline CRUD.

## Dependency direction
Presentation/API → application/use cases → domain contracts. Infrastructure implements repository/provider interfaces. Domain rules must not depend on framework controllers or persistence implementations.

## Decisions
See `adr/`. Record only decisions actually made; each ADR contains context, decision, alternatives and consequences.
