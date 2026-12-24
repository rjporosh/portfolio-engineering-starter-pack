# Architecture Overview

## Architectural style
Start as a modular monolith with clear domain boundaries. Keep interfaces at genuine integration seams (persistence, messaging, storage, OCR, notifications, geolocation). Avoid abstraction for abstraction's sake.

## Cross-cutting flow
Request -> correlation/trace middleware -> authentication/authorization -> validation -> application use case -> domain rules -> provider interface -> persistence/integration -> standardized response.

## Reliability
Use bounded retries with backoff and jitter, idempotency for retried writes, explicit state machines, timeouts and cancellation. Never retry non-idempotent operations without a deduplication strategy.

## Data
Use migrations for durable relational stores. InMemory is for local demo/tests and is ephemeral. Document provider-specific limitations. Tenant IDs must be part of authorization and query scope, not trusted from request body alone.

## Observability
OpenTelemetry-compatible traces and metrics; structured logs correlated by traceId/correlationId. Redact before sending to any sink. Keep optional telemetry stack separate from the default run profile.

## ADRs
Add numbered records in `docs/adr/`. Each ADR includes context, decision, alternatives, consequences and date.
