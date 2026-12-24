# Programmer's Guide

## Client
Use the current official Kotlin Multiplatform/Compose Multiplatform templates. Pin mutually compatible Kotlin, Compose, Gradle, Android Gradle Plugin, JDK and Xcode versions. Keep domain/use-case/repository code in shared modules. Put camera, location, secure storage, push, background tasks and file access behind platform interfaces.

Suggested modules:
`shared:core`, `shared:domain`, `shared:data`, `shared:designsystem`, `shared:features:auth`, `shared:features:customer`, `shared:features:technician`, `shared:features:admin`, `androidApp`, `iosApp`, `desktopApp`.

## Backend
Suggested solution projects: `Servora.Api`, `Servora.Application`, `Servora.Domain`, `Servora.Infrastructure`, `Servora.Contracts`, `Servora.Worker`, `Servora.Tests`. Use PostgreSQL, EF Core migrations, DTOs, OpenAPI, structured logs, health checks and server-side authorization.

## Code rules
- No business logic in Composables/controllers.
- Validate state transitions in domain/application layer.
- Every retryable POST command accepts idempotency key.
- Use optimistic concurrency for aggregate updates.
- Keep immutable audit events for sensitive operations.
- Never log passwords, tokens, payment secrets or unnecessary personal data.
- Add unit, integration and UI tests.
- Build every supported target in CI; report unavailable targets explicitly.

## Local run
Create the solution using installed SDK/tooling versions, configure local PostgreSQL and environment variables, then run backend tests and app targets. Do not commit secrets or real customer data.
