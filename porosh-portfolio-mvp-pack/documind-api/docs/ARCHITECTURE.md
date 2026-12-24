# Architecture

## MVP
**MVP:** Modular monolith, FastAPI routers → application services → repository interfaces → SQLAlchemy SQLite in-memory adapter. OCR is a provider interface; local deterministic demo mode must run without paid API credentials. Keep file storage local temp/data directory and clearly document retention.

**Growth architecture:** PostgreSQL SQLAlchemy adapter + Alembic migrations, object storage adapter (S3-compatible), optional Redis + worker queue for async OCR, and OpenTelemetry/Grafana stack as opt-in. No vector database or LLM dependency in MVP; add only when a retrieval use case is justified.

## Dependency direction
Presentation/API → application/use cases → domain contracts. Infrastructure implements repository/provider interfaces. Domain rules must not depend on framework controllers or persistence implementations.

## Decisions
See `adr/`. Record only decisions actually made; each ADR contains context, decision, alternatives and consequences.
