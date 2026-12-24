# Architecture

```text
KMP + Compose Multiplatform apps
  Customer / Technician / Admin
           HTTPS + OpenAPI
                 |
       ASP.NET Core modular monolith
       Identity | Customers | Plans
       Requests | Dispatch | Jobs
       Materials | Approvals | Billing
       Notifications | Audit | Reports
          |          |           |
      PostgreSQL  Object store  Worker/outbox
                   Redis optional
```

## Backend boundaries
Start with one deployable modular monolith. Each module owns its domain logic and persistence boundary. Communicate through application services/domain events; use transactional outbox for reliable external events. Extract services only when independent scaling/team ownership justifies it.

## Client layers
UI → ViewModel/state holder → use case → repository → local/remote data source. Shared business rules should not depend on Compose. Platform adapters handle OS capabilities.

## Security
OIDC/OAuth2-compatible auth, short-lived access tokens, refresh rotation, admin MFA, server-side object authorization, rate limiting, signed uploads, encryption, secret manager, audit and dependency scanning.

## Reliability
Idempotency keys, retry with backoff/jitter, outbox, dead-letter handling, health/readiness, structured logs/traces/metrics, backup and restore drills.
