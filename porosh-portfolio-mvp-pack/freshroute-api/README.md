# FreshRoute — Local Produce Inventory & Reservation Portal

> A small marketplace workflow that helps producers list fresh lots and customers reserve available stock safely.

**Author:** MD. IKRAMUL ISLAM SIDDIQUE POROSH  
**Status:** MVP specification / implementation starter

## Why this product
A small marketplace workflow that helps producers list fresh lots and customers reserve available stock safely. This project demonstrates practical product thinking, maintainable code organization, security basics, testability and an incremental path from a lightweight local MVP to a production deployment.

## Technology stack
- Runtime: Java 25 LTS
- API: Spring Boot 4.2.x + Spring Security 7.x
- Persistence: Spring Data JPA + Hibernate
- Default DB: H2 in-memory (`jdbc:h2:mem:freshroute`); no external service
- Next DB adapter: PostgreSQL 17+ using the same JPA entities/repositories
- Web: Angular 22.x + TypeScript + Angular Material 22.x
- Tests: JUnit 5 + MockMvc + Testcontainers (PostgreSQL profile) + Playwright
- Build: Maven Wrapper

## MVP scope
1. Producer creates a product lot with quantity, unit, harvest date, price and availability.
2. Public catalogue filters by category, location and availability.
3. Customer reserves a quantity; server validates stock and prevents overselling in a transaction.
4. Producer confirms/cancels; customer sees reservation state.
5. Lot detail shows producer, harvest date and traceability timeline.
6. Admin view manages users/lots and reviews audit events.
7. Seed demo users and lots; clearly label demo credentials.

## Architecture
**MVP:** Modular monolith with package-by-feature; REST controller → application service → Spring Data repository → H2 in-memory. Use transaction boundaries around reservations and optimistic locking (`@Version`) to prevent overselling. Angular SPA in same repository.

**Growth architecture:** PostgreSQL profile with Flyway migrations and integration tests, optional Redis for cache/rate limiting and RabbitMQ for notifications, OpenTelemetry + Micrometer metrics. No microservices or CQRS framework in MVP.

## Repository structure
```text
apps/api/src/main/java/.../
  common/                    # config, errors, security, logging
  modules/
    identity/
    producers/
    catalogue/
    lots/
    reservations/
    audit/
apps/web/src/app/
  core/
  shared/
  features/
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
The exact verified commands must be recorded after the first agent validates the local SDK. Expected entry command: `./mvnw spring-boot:run`.

## Demo checklist
Postman collection with login, producer lot creation, catalogue search, reservation, cancellation and concurrency checks.

## License
MIT. See [LICENSE](LICENSE).
