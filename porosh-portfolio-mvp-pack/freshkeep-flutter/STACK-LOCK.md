# STACK-LOCK — mandatory technology decisions

## Selected stack
- Flutter 3.50.4 stable + Dart 3.14.4
- UI: Material 3 + adaptive layouts
- State/DI: Riverpod 3.x
- Navigation: go_router
- Local DB: Drift 2.x over SQLite
- Preferences: shared_preferences for tiny settings only
- Network (phase 2): Dio
- Notifications: flutter_local_notifications
- Tests: flutter_test + integration_test
- Tooling: Flutter SDK pin via FVM optional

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
