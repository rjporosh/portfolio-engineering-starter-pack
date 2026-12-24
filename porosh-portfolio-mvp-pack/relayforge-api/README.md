# RelayForge — Webhook Delivery & Reliability Console

> A lightweight webhook delivery platform with retries, signatures, replay, and observability.

**Author:** MD. IKRAMUL ISLAM SIDDIQUE POROSH  
**Status:** MVP specification / implementation starter

## Why this product
A lightweight webhook delivery platform with retries, signatures, replay, and observability. This project demonstrates practical product thinking, maintainable code organization, security basics, testability and an incremental path from a lightweight local MVP to a production deployment.

## Technology stack
- Runtime: Node.js 26 LTS
- API: NestJS 12.x + TypeScript 5.x + Fastify adapter
- ORM: TypeORM 0.3.x
- Default DB: SQLite in-memory (`better-sqlite3`, `:memory:`); no external service
- Next DB adapter: PostgreSQL 17+ via TypeORM driver
- Web: Next.js 16.5.x App Router + React 19.3 + TypeScript
- UI: Tailwind CSS 4 + shadcn/ui
- Data fetching: TanStack Query; forms: React Hook Form + Zod
- Tests: Jest + Supertest + Playwright

## MVP scope
1. Create workspace and API endpoint.
2. Create and publish a webhook event with an idempotency key.
3. Sign outgoing payloads with HMAC-SHA256.
4. Deliver to a configurable test receiver; show attempt timeline and response status.
5. Retry failed delivery with bounded exponential backoff; manual replay.
6. Search/filter event history and inspect safe request/response metadata.
7. Dashboard shows real counts derived from stored data.

## Architecture
**MVP:** Modular monolith, feature/module boundaries, controller → application service → repository port → in-memory SQLite TypeORM adapter. Keep delivery execution synchronous/background-in-process for MVP; no Redis/RabbitMQ required. Next.js is a separate web app in the same repository and calls the Nest API.

**Growth architecture:** Keep the same modular monolith; add PostgreSQL TypeORM adapter + migrations, then optional Redis for distributed rate limiting/cache and RabbitMQ for durable delivery jobs. Add OpenTelemetry Collector + Prometheus/Grafana/Loki/Tempo as an optional observability profile. No microservices until measured scaling pressure exists.

## Repository structure
```text
apps/
  api/src/
    common/                 # errors, config, correlation, logging, security
    modules/
      auth/
      workspaces/
      endpoints/
      events/
      deliveries/
      audit/
    persistence/
      ports/
      adapters/
        sqlite-memory/
        postgres/            # phase 2
  web/app/                   # Next.js App Router
  web/components/
  web/features/
packages/contracts/          # shared OpenAPI-generated types
docs/adr/
tests/
postman/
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
The exact verified commands must be recorded after the first agent validates the local SDK. Expected entry command: `npm run dev`.

## Demo checklist
Postman collection with auth/token capture, endpoint creation, event publish, idempotency replay and assertions.

## License
MIT. See [LICENSE](LICENSE).
