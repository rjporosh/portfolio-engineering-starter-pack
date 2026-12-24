# Architecture

## MVP
**MVP:** Feature-first Clean Architecture with presentation/domain/data boundaries, Riverpod providers, repository interface and Drift SQLite as local source of truth. No backend, Firebase, Docker or cloud dependency required.

**Growth architecture:** Add sync API, UUID/outbox, idempotent delta sync, conflict resolution and optional push reminders. Keep shared_preferences limited to theme/onboarding settings.

## Dependency direction
Presentation/API → application/use cases → domain contracts. Infrastructure implements repository/provider interfaces. Domain rules must not depend on framework controllers or persistence implementations.

## Decisions
See `adr/`. Record only decisions actually made; each ADR contains context, decision, alternatives and consequences.
