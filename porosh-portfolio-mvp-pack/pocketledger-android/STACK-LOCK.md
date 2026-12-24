# STACK-LOCK — mandatory technology decisions

## Selected stack
- Kotlin 2.5.0
- Android Gradle Plugin 9.x + Gradle Wrapper (pin compatible stable patch)
- UI: Jetpack Compose + Material 3 + Navigation Compose
- Architecture: MVVM + unidirectional data flow
- Local DB/ORM: Room 2.8.5 (SQLite)
- Preferences: DataStore only for theme/currency/onboarding
- Background sync: WorkManager (phase 2)
- Network: Retrofit + OkHttp + Kotlin Coroutines/Flow
- DI: Hilt; serialization: Kotlinx Serialization
- Tests: JUnit + Compose UI tests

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
