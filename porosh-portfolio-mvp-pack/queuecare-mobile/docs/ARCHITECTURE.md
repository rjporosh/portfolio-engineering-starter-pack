# Architecture

## MVP
**MVP:** Feature-first mobile app, MVVM-style hooks/view-model layer, repository pattern, SQLite local persistence, typed API client. One small backend can be added after mobile UX is proven; use local demo data first.

**Growth architecture:** Add backend API + PostgreSQL, UUID/idempotency outbox sync, conflict handling, push notifications and optional worker queue. Expo SDK 58 is selected because SDK 59 is still beta on 2026-12-24.

## Dependency direction
Presentation/API → application/use cases → domain contracts. Infrastructure implements repository/provider interfaces. Domain rules must not depend on framework controllers or persistence implementations.

## Decisions
See `adr/`. Record only decisions actually made; each ADR contains context, decision, alternatives and consequences.
