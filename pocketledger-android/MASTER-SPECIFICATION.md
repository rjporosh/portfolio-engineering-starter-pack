# MASTER-SPECIFICATION.md

## Product goal
An offline-first personal expense tracker that remains useful without internet and synchronizes safely when connectivity returns.

## Architecture and offline-first rules
- Local SQLite database is the source of truth for all user-created business data.
- Use preferences/DataStore only for tiny settings (theme, onboarding completion, last selected filter); never store transaction/entity collections there.
- Repository pattern with local and remote data sources.
- Outbox pattern: each pending mutation has stable UUID, operation, entity ID, createdAt, retry state and idempotency key.
- Sync is connectivity-aware, retryable, bounded and safe to run repeatedly. Server must enforce idempotency.
- Define conflict policy per entity (server version, updatedAt, merge rules or explicit user choice). Never silently duplicate or overwrite.
- Offline mode remains fully usable for supported local workflows. Show a quiet, clear offline/pending-sync indicator; do not spam notifications while offline.
- Store credentials only in platform secure storage. Do not log secrets or sensitive content.
- Handle permission denial gracefully. Core app must not depend on a paid service.
- Keep app size and data usage small: lazy-load, compress uploads, cache carefully, avoid polling, sync deltas, and document limits.

## UX / visual quality
- Material-inspired, polished, modern and distinctive brand identity.
- Responsive phone/tablet layouts, adaptive navigation, safe areas and keyboard-aware forms.
- No clipped content, stretched screens, unexplained blank space, tiny tap targets, unlabeled icons or low-contrast text.
- Include loading, empty, offline, pending sync, validation, failure and success states.
- Accessibility: semantic labels, scalable text, contrast and touch target sizing.
- Provide app icon, splash screen and a short screenshot/demo checklist.

## Security and reliability
- Input validation on device and server.
- Secure token storage, refresh/revocation handling and logout cleanup.
- Avoid storing sensitive values in plain preferences.
- Protect local database backups according to platform capabilities and document residual risks.
- Use idempotent API calls and server-side authorization; client-side role checks are not security boundaries.

## Testing
- Unit tests for domain logic and sync/conflict policy.
- Repository/database tests.
- UI/component tests for key workflows and error states.
- Offline/online transition tests, duplicate-sync tests and process-restart persistence tests.
- Smoke test on at least one emulator/simulator; document platform/device limitations.
- Accessibility and responsive-layout checklist.

## Product-specific features
- Fast expense/income entry with categories
- Room as source of truth; DataStore only for small preferences
- Offline-first list, search, monthly summaries and filters
- Outbox-based sync with stable UUIDs and idempotency keys
- Conflict policy documented and testable
- Connectivity-aware sync with quiet offline state
- CSV export and local backup/restore
- Accessible Material 3 responsive layouts for phone/tablet
- No sensitive financial values in logs or analytics

## Acceptance demo
Create transactions in airplane mode, restart app, reconnect, sync once, and prove no duplicate records.

## Non-goals
- Building a full enterprise ERP.
- Requiring always-on internet.
- Storing large collections in preferences.
- Claiming background sync is guaranteed by the OS; explain platform scheduling constraints.
