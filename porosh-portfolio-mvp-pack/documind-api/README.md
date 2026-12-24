# DocuMind — Document Intake & Review Workspace

> A practical document intake tool with structured extraction, human review, and traceable revisions.

**Author:** MD. IKRAMUL ISLAM SIDDIQUE POROSH  
**Status:** MVP specification / implementation starter

## Why this product
A practical document intake tool with structured extraction, human review, and traceable revisions. This project demonstrates practical product thinking, maintainable code organization, security basics, testability and an incremental path from a lightweight local MVP to a production deployment.

## Technology stack
- Runtime: Python 3.15.x
- API: FastAPI 0.168.x + Pydantic 2.x
- ORM: SQLAlchemy 2.x + Alembic
- Default DB: SQLite in-memory (`sqlite://` with StaticPool); no external service
- Next DB adapter: PostgreSQL 17+ via SQLAlchemy
- Web: Next.js 16.5.x App Router + React 19.3 + TypeScript
- UI: Tailwind CSS 4 + shadcn/ui
- Data fetching: TanStack Query; forms: React Hook Form + Zod
- Tooling: uv; tests: Pytest + HTTPX + Playwright

## MVP scope
1. Upload PDF/image with strict size/type validation.
2. Extract text using a pluggable local adapter; include deterministic demo extractor when OCR binary is absent.
3. Map fields into a typed document record (vendor, invoice number, dates, subtotal, tax, total).
4. Show extracted values with confidence/needs-review state; never fabricate confidence.
5. Human reviewer corrects fields and saves a revision with before/after audit.
6. Filter/search documents and export reviewed records as CSV/JSON.
7. Document detail shows processing timeline and validation issues.

## Architecture
**MVP:** Modular monolith, FastAPI routers → application services → repository interfaces → SQLAlchemy SQLite in-memory adapter. OCR is a provider interface; local deterministic demo mode must run without paid API credentials. Keep file storage local temp/data directory and clearly document retention.

**Growth architecture:** PostgreSQL SQLAlchemy adapter + Alembic migrations, object storage adapter (S3-compatible), optional Redis + worker queue for async OCR, and OpenTelemetry/Grafana stack as opt-in. No vector database or LLM dependency in MVP; add only when a retrieval use case is justified.

## Repository structure
```text
apps/api/app/
  core/                      # config, errors, logging, security
  modules/
    auth/
    documents/
    extraction/
    review/
    audit/
  persistence/
    ports/
    adapters/sqlite_memory/
    adapters/postgres/       # phase 2
  providers/ocr/
apps/web/app/
apps/web/features/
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
The exact verified commands must be recorded after the first agent validates the local SDK. Expected entry command: `uv run uvicorn app.main:app --reload`.

## Demo checklist
Postman collection with upload, list, detail, review correction, revision history and export requests.

## License
MIT. See [LICENSE](LICENSE).
