# STACK-LOCK — mandatory technology decisions

## Selected stack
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
