# PocketLedger — Offline-First Personal Finance Tracker

> A privacy-minded expense tracker that works without a network connection.

**Author:** MD. IKRAMUL ISLAM SIDDIQUE POROSH  
**Status:** MVP specification / implementation starter

## Why this product
A privacy-minded expense tracker that works without a network connection. This project demonstrates practical product thinking, maintainable code organization, security basics, testability and an incremental path from a lightweight local MVP to a production deployment.

## Technology stack
- Kotlin 2.5.0
- Android Gradle Plugin 9.x + Gradle Wrapper (pin compatible stable patch)
- UI: Jetpack Compose + Material 3 + Navigation Compose
- Architecture: MVVM + unidirectional data flow
- Local DB/ORM: Room 2.8.5 (SQLite)
- Preferences: DataStore only for theme/currency/onboarding
- Background sync: WorkManager (phase 2)
- Network: Retrofit + OkHttp + Kotlin Coroutines/Flow
- DI: Hilt; serialization: Kotlinx Serialization
- Tests: JUnit + Compose UI tests

## MVP scope
1. Add income/expense with amount, category, date, note.
2. Monthly summary with totals and category breakdown.
3. Search/filter transactions and edit/delete.
4. All CRUD works in airplane mode and survives app restart.
5. CSV export and local backup/restore.
6. Optional account/sync toggle can be a clearly labelled phase-2 placeholder; do not fake cloud sync.

## Architecture
**MVP:** Single Android app, feature-based packages, MVVM/UDF, Repository pattern, Room as the source of truth. No backend, login, Redis, RabbitMQ or Docker required to demonstrate value.

**Growth architecture:** Add a small sync API, transactional outbox table, UUID client IDs, idempotency keys, delta sync and conflict policy. WorkManager sync is optional and must never block offline CRUD.

## Repository structure
```text
app/src/main/java/.../
  core/
    database/
    datastore/
    navigation/
    ui/
  feature/
    transactions/
    categories/
    reports/
    settings/
  data/
    local/
    repository/
  domain/
    model/
    usecase/
app/src/test/
app/src/androidTest/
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
The exact verified commands must be recorded after the first agent validates the local SDK. Expected entry command: `./gradlew test`.

## Demo checklist
Provide emulator demo script, screenshots, sample data and exact Android Studio/JDK setup.

## License
MIT. See [LICENSE](LICENSE).
