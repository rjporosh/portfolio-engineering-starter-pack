# FreshKeep — Pantry & Food Expiry Companion

> An offline-first pantry tracker that reduces forgotten groceries and food waste.

**Author:** MD. IKRAMUL ISLAM SIDDIQUE POROSH  
**Status:** MVP specification / implementation starter

## Why this product
An offline-first pantry tracker that reduces forgotten groceries and food waste. This project demonstrates practical product thinking, maintainable code organization, security basics, testability and an incremental path from a lightweight local MVP to a production deployment.

## Technology stack
- Flutter 3.50.4 stable + Dart 3.14.4
- UI: Material 3 + adaptive layouts
- State/DI: Riverpod 3.x
- Navigation: go_router
- Local DB: Drift 2.x over SQLite
- Preferences: shared_preferences for tiny settings only
- Network (phase 2): Dio
- Notifications: flutter_local_notifications
- Tests: flutter_test + integration_test
- Tooling: Flutter SDK pin via FVM optional

## MVP scope
1. Add pantry item, quantity, unit, category and expiry date.
2. Home screen groups items into expired/expiring soon/fresh.
3. Search, filter, edit, consume and delete items.
4. Local reminders for upcoming expiry.
5. Offline CRUD persists across restarts.
6. Export/import JSON backup.

## Architecture
**MVP:** Feature-first Clean Architecture with presentation/domain/data boundaries, Riverpod providers, repository interface and Drift SQLite as local source of truth. No backend, Firebase, Docker or cloud dependency required.

**Growth architecture:** Add sync API, UUID/outbox, idempotent delta sync, conflict resolution and optional push reminders. Keep shared_preferences limited to theme/onboarding settings.

## Repository structure
```text
lib/
  app/
    router/
    theme/
  core/
    database/
    notifications/
    errors/
  features/
    pantry/
      data/
      domain/
      presentation/
    expiry/
    settings/
  shared/
test/
integration_test/
docs/adr/
```

## Local-first / lightweight rule
The default developer experience must not require Docker, PostgreSQL, Redis, RabbitMQ, Grafana or cloud credentials. Start with the in-memory/local database profile. A production database adapter is a later milestone and must be selected explicitly through configuration. Never silently fall back from a failed production database connection to in-memory storage.

## Quality gates
- Format + lint + build must pass with zero warnings introduced by this project.
- Unit tests for domain/application logic.
- Integration tests for persistence and API boundaries.
- Functional/E2E test for the primary user journey.
- Smoke test for startup and health.
- Load/performance test only after a working MVP; publish measured environment and results.
- Do not claim a test passed unless the exact command was run and its result recorded.

## Documentation
- [AI-BRAIN](AI-BRAIN.md)
- [Stack lock](STACK-LOCK.md)
- [Master specification](MASTER-SPECIFICATION.md)
- [Master prompt](MASTER-PROMPT.md)
- [Roadmap](ROADMAP.md)
- [Release notes](RELEASE-NOTES.md)
- [AI handover](AI-HANDOVER.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Programmer guide](docs/PROGRAMMERS-GUIDE.md)
- [ADR index](docs/adr/README.md)

## Quick start
The exact verified commands must be recorded after the first agent validates the local SDK. Expected entry command: `flutter run`.

## Demo checklist
Include seeded demo pantry, screenshots, emulator setup and a short demo script.

## License
MIT. See [LICENSE](LICENSE).
