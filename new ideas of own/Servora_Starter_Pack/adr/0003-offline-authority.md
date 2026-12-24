# ADR 0003 — Server-Authoritative Offline Sync
Status: Proposed

Persist local drafts and commands in a durable outbox with idempotency keys. Server validates transitions and returns canonical state. Approval, payment and closure cannot be finalized solely on-device. Conflicts are domain-specific, not blanket last-write-wins.
