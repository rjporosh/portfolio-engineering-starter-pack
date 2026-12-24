# Offline Sync Design

Local persistence is a cache and durable command outbox; server is authoritative for shared business state.

Persist queued operations with UUID idempotency key, aggregate ID/type, operation, payload, created time, retry count, status and last error. Persist media metadata and local URI until upload completes.

Sync sequence: save locally → show pending state → upload evidence using signed URL → send idempotent command → server validates auth/state/version → return canonical entity/version → reconcile local store. Retry transient failures; do not retry validation/auth failures forever.

Conflict examples:
- Draft text: merge independent fields or ask user.
- Job transition: server validates current state and assigned technician.
- Material approval: exact immutable proposal version; stale approval rejected.
- Payment: gateway callback plus server reconciliation.
- Completion: block until required approval/evidence exists.

Keep device timestamp and server received timestamp separately. Device clock is untrusted. Never use blanket last-write-wins for financial/workflow data. iOS background execution is opportunistic; perform catch-up on foreground.
