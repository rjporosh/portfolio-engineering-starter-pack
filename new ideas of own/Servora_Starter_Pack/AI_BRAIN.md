# AI_BRAIN — Servora project memory

## Product identity
Servora is a subscription-based electrical home-service operation, initially proposed for Gulshan and Banani, Dhaka. It has three roles: Admin/Dispatcher, Technician and Customer.

## Technical direction
- Kotlin Multiplatform + Compose Multiplatform for shared app UI/domain where practical.
- ASP.NET Core modular monolith backend.
- PostgreSQL as canonical transactional database.
- EF Core default persistence; Dapper only for measured read/query needs.
- Local DB + durable outbox for offline-first workflows.
- Private object storage for evidence.
- OpenAPI contracts and Postman collection.
- Redis/message broker are optional, not mandatory MVP dependencies.

## Invariants
1. Server owns shared workflow, approvals, subscriptions and payment truth.
2. Every sensitive transition is authorized server-side and audited.
3. Technician sees assigned jobs only.
4. Customer and technician personal phone numbers are not exposed.
5. Material proposal approval is bound to an immutable version and total.
6. Changed material cost requires a new approval.
7. GPS is supporting context, never sole proof of work.
8. Never claim an ordinary app can prevent GPS/network/power being disabled.
9. Location is transparent, purpose-limited, access-controlled and retention-limited.
10. Offline UI must not claim server approval/payment/completion before confirmation.

## Engineering principles
Vertical slices, clean boundaries, DTOs not EF entities, idempotent commands, optimistic concurrency, structured logs, tests, accessible adaptive UI, explicit assumptions and honest build/test reporting.

## Current first milestone
Deliver request → dispatch → technician job execution → material proposal → customer approval → admin review → completion.
