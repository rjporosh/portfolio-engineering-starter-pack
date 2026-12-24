# FieldOps — Offline Field Inspection Companion

> A field inspection checklist app that remains useful in low-connectivity environments.

**Author:** MD. IKRAMUL ISLAM SIDDIQUE POROSH  
**Status:** MVP specification / implementation starter

## Why this product
A field inspection checklist app that remains useful in low-connectivity environments. This project demonstrates practical product thinking, maintainable code organization, security basics, testability and an incremental path from a lightweight local MVP to a production deployment.

## Technology stack
- .NET 11 STS + .NET MAUI 11.x + C# 15
- UI: XAML + CommunityToolkit.Mvvm
- Navigation: Shell
- Local DB: SQLite-net-pcl
- Preferences: Preferences for tiny UI settings only
- Credentials: SecureStorage
- HTTP: HttpClient + System.Net.Http.Json
- DI/config: Microsoft.Extensions.DependencyInjection + Options
- Tests: NUnit + NSubstitute; Appium UI smoke tests where practical

## MVP scope
1. View assigned inspection templates and jobs from seeded local data.
2. Start an inspection and complete checklist items.
3. Add notes and capture photo evidence metadata (file storage local).
4. Autosave drafts and resume after app restart.
5. Generate inspection summary/export.
6. Show offline/sync state explicitly; do not pretend a local draft was uploaded.

## Architecture
**MVP:** Single MAUI app with feature-oriented MVVM, CommunityToolkit.Mvvm, application services and repository interfaces. SQLite is local source of truth. No backend, Docker or message broker required for the demo.

**Growth architecture:** Add API + PostgreSQL, transactional outbox, UUID/idempotency, foreground sync and optional background sync. Platform-specific services remain behind interfaces; OS background work is best-effort.

## Repository structure
```text
src/FieldOps/
  App/
  Core/
    Database/
    Navigation/
    Services/
  Features/
    Jobs/
    Inspections/
    Evidence/
    Settings/
  Infrastructure/
    Local/
    Remote/                 # phase 2
tests/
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
The exact verified commands must be recorded after the first agent validates the local SDK. Expected entry command: `dotnet build`.

## Demo checklist
Include Android emulator setup, platform permission notes, screenshots and a repeatable offline inspection demo.

## License
MIT. See [LICENSE](LICENSE).
