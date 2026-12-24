# Servora
**Working name:** Servora — *Smart Service. Trusted People. Complete Control.*  
**Launch hypothesis:** subscription-based home electrical services in Gulshan and Banani, Dhaka.

Servora connects customers with company-employed/contracted electricians. Customers raise service requests, admins dispatch technicians, technicians record work and itemized materials, customers approve extra costs, and admins review jobs and expenses.

> This is an AI-ready product/engineering starter pack with illustrative starter code and contracts. It is not a finished or production-certified application. Validate the brand, business rules, legal requirements, integrations and platform compatibility before launch.

## Stack decision
- **Apps:** Kotlin Multiplatform + Compose Multiplatform.
- **Backend:** ASP.NET Core modular monolith.
- **Database:** PostgreSQL; EF Core by default, Dapper only for measured query needs.
- **Offline:** local persistence + durable outbox + idempotent server commands.
- **Media:** private object storage with signed uploads.
- **Optional:** Redis for cache/rate-limit/coordination when justified.

## Roles
- **ADMIN/DISPATCHER:** customers, subscriptions, requests, dispatch, technicians, approvals, audits, reports.
- **TECHNICIAN:** assigned jobs, job events, duty status, evidence and material vouchers.
- **CUSTOMER:** subscription, service request, job tracking, material approval, invoices and support.

## First vertical slice
Customer request → admin triage/dispatch → technician accept/en-route/arrive/start → material proposal → customer approval/rejection → admin review → completion.

## Repository map
- `docs/` product specification, architecture, data model, offline sync, security/privacy, QA, deployment and operations.
- `client/` KMP architecture guidance.
- `backend/` ASP.NET Core starter scaffold and domain example.
- `contracts/` OpenAPI and Postman starter files.
- `prompts/` master coding prompt, AI brain, handover and task template.
- `adr/` architecture decisions.

## Start here
1. Read `docs/MASTER_SPECIFICATION.md`.
2. Read `AI_BRAIN.md`, `AI_HANDOVER.md`, `docs/ARCHITECTURE.md`.
3. Confirm open business decisions in `docs/DECISIONS_TO_CONFIRM.md`.
4. Create the KMP solution using current official templates and verify the Kotlin/Compose/Gradle/Xcode compatibility matrix.
5. Implement one vertical slice at a time; build and test every milestone.

## Important GPS limitation
A normal app cannot guarantee that a person cannot disable GPS, internet, or power. Managed company devices and MDM can enforce selected policies, but cannot defeat dead zones, power loss, OS restrictions or tampering. Use transparent, proportionate, legally reviewed duty-time tracking.
