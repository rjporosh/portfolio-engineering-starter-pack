# QueueCare — Clinic Appointment & Queue Companion

> A lightweight appointment companion with offline drafts and clear queue status.

**Author:** MD. IKRAMUL ISLAM SIDDIQUE POROSH  
**Status:** MVP specification / implementation starter

## Why this product
A lightweight appointment companion with offline drafts and clear queue status. This project demonstrates practical product thinking, maintainable code organization, security basics, testability and an incremental path from a lightweight local MVP to a production deployment.

## Technology stack
- React Native 0.88.x + React 19.3 + TypeScript
- Expo SDK 58 stable (do not use SDK 59 beta)
- Navigation: Expo Router
- UI: React Native Paper (Material 3) + custom design tokens
- Local DB: expo-sqlite
- Secrets: expo-secure-store
- API: TanStack Query + fetch/ky (one HTTP client only)
- Forms: React Hook Form + Zod
- Notifications: Expo Notifications
- Tests: Jest + React Native Testing Library + Maestro
- Package manager: npm

## MVP scope
1. Browse seeded clinics and available appointment slots.
2. Create an appointment request and save it locally.
3. Offline mode clearly shows draft/pending status; never invent a confirmed queue token.
4. When online, sync request to API and show server-confirmed status/token.
5. View appointment history, cancel request and notification preferences.
6. Demo mode can use bundled clinic data and a local mock API adapter, visibly labelled.

## Architecture
**MVP:** Feature-first mobile app, MVVM-style hooks/view-model layer, repository pattern, SQLite local persistence, typed API client. One small backend can be added after mobile UX is proven; use local demo data first.

**Growth architecture:** Add backend API + PostgreSQL, UUID/idempotency outbox sync, conflict handling, push notifications and optional worker queue. Expo SDK 58 is selected because SDK 59 is still beta on 2026-12-24.

## Repository structure
```text
app/                         # Expo Router routes
src/
  core/
    api/
    database/
    theme/
    navigation/
  features/
    clinics/
    appointments/
    queue/
    settings/
  data/
    local/
    remote/
    repositories/
  shared/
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
The exact verified commands must be recorded after the first agent validates the local SDK. Expected entry command: `npx expo start`.

## Demo checklist
Use development build for native features; add Android emulator and physical-device test steps.

## License
MIT. See [LICENSE](LICENSE).
