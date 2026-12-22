# ROADMAP

## M0 — Repository baseline
- [ ] Inspect toolchain, git status and current files
- [ ] Record ADR-0001 architecture and dependency choices
- [ ] Add `.env.example`, `.gitignore`, formatter/linter and CI skeleton
- [ ] Add README quickstart and local run command

## M1 — Runnable foundation
- [ ] App starts with default InMemory/local profile and no optional services
- [ ] Health/liveness/readiness endpoints
- [ ] Structured logs, correlation IDs, safe global error handling
- [ ] OpenAPI/Swagger with examples and auth description
- [ ] Dockerfile and default docker-compose

## M2 — Security baseline
- [ ] Authentication and refresh rotation/revocation
- [ ] RBAC and tenant/resource isolation
- [ ] Password recovery and configurable temporary lockout
- [ ] Rate limiting, validation, idempotency
- [ ] Security tests and threat-model notes

## M3 — Product vertical slice
- [ ] Implement primary user journey end-to-end
- [ ] Persistence abstraction and one durable DB adapter
- [ ] Seeded demo data and repeatable demo script
- [ ] Unit/integration/functional tests

## M4 — Reliability and observability
- [ ] Configurable log categories and redaction
- [ ] Query timing and configurable slow-query threshold (backend projects)
- [ ] Optional Redis/RabbitMQ profile and documented fallback
- [ ] OpenTelemetry and optional Grafana/Loki/Tempo profile
- [ ] Smoke/load/stress/performance scripts with measured baseline

## M5 — Portfolio polish
- [ ] Postman collection/environment and scripts (backend)
- [ ] ADRs, architecture, programmer guide, troubleshooting guide
- [ ] Responsive UI or mobile screenshots/demo recording
- [ ] Release notes and handover verified
- [ ] CI green; container build verified; no unexplained warnings
- [ ] Publish repository and add honest portfolio case study

## Definition of done
A checkbox is marked only after implementation and verification. Never mark a future task complete based on intention.
