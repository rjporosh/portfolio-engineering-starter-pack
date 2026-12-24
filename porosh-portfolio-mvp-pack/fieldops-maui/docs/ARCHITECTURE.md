# Architecture

## MVP
**MVP:** Single MAUI app with feature-oriented MVVM, CommunityToolkit.Mvvm, application services and repository interfaces. SQLite is local source of truth. No backend, Docker or message broker required for the demo.

**Growth architecture:** Add API + PostgreSQL, transactional outbox, UUID/idempotency, foreground sync and optional background sync. Platform-specific services remain behind interfaces; OS background work is best-effort.

## Dependency direction
Presentation/API → application/use cases → domain contracts. Infrastructure implements repository/provider interfaces. Domain rules must not depend on framework controllers or persistence implementations.

## Decisions
See `adr/`. Record only decisions actually made; each ADR contains context, decision, alternatives and consequences.
