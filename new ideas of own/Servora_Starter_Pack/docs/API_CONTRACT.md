# API Contract Outline — /api/v1

Auth: `POST /auth/login`, `/auth/refresh`, `/auth/logout`  
Customer: `GET /me`, `/plans`, `/subscriptions/current`, `POST /service-requests`, `GET /service-requests`, `GET /service-requests/{id}`  
Admin: `GET /admin/dispatch/queue`, `POST /admin/jobs/{id}/assign`, `/reassign`, `GET /admin/jobs/{id}/audit`, `GET /admin/reports/operations`  
Technician: `GET /technician/jobs`, `POST /technician/jobs/{id}/accept`, `/events`, `/material-proposals`, `/evidence`  
Customer approval: `POST /jobs/{jobId}/material-proposals/{proposalId}/decision`

Conventions: DTOs only; stable error codes; correlation ID; idempotency key on retryable commands; optimistic concurrency/version; server returns canonical state. Expand and validate OpenAPI before implementation.
