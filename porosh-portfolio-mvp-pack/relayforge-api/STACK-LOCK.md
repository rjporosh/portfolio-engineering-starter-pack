# STACK-LOCK — mandatory technology decisions

## Selected stack
- Runtime: Node.js 26 LTS
- API: NestJS 12.x + TypeScript 5.x + Fastify adapter
- ORM: TypeORM 0.3.x
- Default DB: SQLite in-memory (`better-sqlite3`, `:memory:`); no external service
- Next DB adapter: PostgreSQL 17+ via TypeORM driver
- Web: Next.js 16.5.x App Router + React 19.3 + TypeScript
- UI: Tailwind CSS 4 + shadcn/ui
- Data fetching: TanStack Query; forms: React Hook Form + Zod
- Tests: Jest + Supertest + Playwright

## Dependency policy
- Use stable supported releases only. Do not use alpha, beta, RC, canary, nightly or preview packages.
- Verify exact mutually compatible patch versions once during bootstrap, pin them in lockfiles/tool manifests, and commit those lockfiles.
- Do not switch framework, ORM, package manager, state manager, navigation or test runner without an ADR and explicit owner approval.
- Prefer the smallest dependency set that meets the MVP requirements.

## Database policy
- Default is an in-process/in-memory database and must run without an external service.
- Keep business logic independent of persistence through repository interfaces.
- A PostgreSQL adapter is a later milestone for backend products; do not build every database adapter in MVP.
- Redis, RabbitMQ and telemetry are disabled by default and must not be prerequisites for local startup.
- Never use in-memory persistence in a deployed production profile without a clear startup warning and explicit opt-in.

## ORM decision
- ORM is the technology listed above (TypeORM / SQLAlchemy / Spring Data JPA-Hibernate / Room / Drift / SQLite-net-pcl).
- For backend products, ORM-backed in-memory relational DB is selected to keep query/relation behavior testable on small PCs without Docker.
- Mobile local databases are the actual durable source of truth on device.

## No stack drift
The AI agent must use this exact stack. If a package is incompatible with the selected stable framework version, stop and report the compatibility issue; do not silently replace the stack.
