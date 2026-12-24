# Programmer's Guide

## Prerequisites
Install the current stable/LTS SDK for this repository's framework, Git and Docker Desktop/Engine. Record exact versions in `docs/ARCHITECTURE.md`. For mobile projects install the matching IDE and platform SDK (Android Studio/Android SDK, Xcode on macOS for iOS, Flutter SDK, or .NET MAUI workloads).

## First-time setup
1. Clone the repository.
2. Copy `.env.example` to `.env` if the project uses environment configuration.
3. Never put production secrets in `.env` committed to Git.
4. Start with the default profile; optional Redis/RabbitMQ/observability services must remain disabled.
5. Run formatter, lint, build and unit tests before making changes.
6. Follow README for framework-specific commands once M0 records the verified commands.

## Optional infrastructure
Use the optional Docker Compose profile only when testing the corresponding adapter. The default profile must not require external services.

## Troubleshooting
- Port already in use: inspect the process and change the local port through environment configuration.
- Database unavailable: verify selected provider and connection string; do not silently switch to InMemory in production.
- OAuth unavailable: use the documented local/mock auth flow; never hardcode client secrets.
- Mobile sync pending: inspect connectivity, outbox state and server response; retry must be idempotent.

## Before submitting a change
Run format, lint, build, unit/integration tests, relevant smoke tests and `git diff --check`. Update docs, release notes and handover.
