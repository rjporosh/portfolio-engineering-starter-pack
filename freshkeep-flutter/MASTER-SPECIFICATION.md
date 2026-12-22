# MASTER-SPECIFICATION.md

## Product goal
A household pantry and expiry tracker that reduces food waste through local reminders and optional cloud sync.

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
- Add pantry items with quantity, category and expiry date
- Expiry timeline and use-soon list
- Offline-first local persistence
- Optional account sync with outbox and idempotent operations
- Duplicate detection and explicit conflict resolution
- Local notifications with permission-aware fallback
- Barcode scanning behind an optional plugin boundary
- Data export/import and accessibility support

## Acceptance demo
Add items offline, close/reopen the app, inspect expiry reminders, reconnect and verify one-time sync.

## Non-goals
- Building a full enterprise ERP.
- Requiring always-on internet.
- Storing large collections in preferences.
- Claiming background sync is guaranteed by the OS; explain platform scheduling constraints.
