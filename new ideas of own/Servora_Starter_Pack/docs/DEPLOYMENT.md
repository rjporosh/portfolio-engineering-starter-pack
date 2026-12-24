# Deployment and CI

Environments: local, CI, staging/UAT, production. Separate DB, storage bucket, gateway credentials and signing keys. Use environment variables/secret manager; commit only placeholders.

CI: restore → format/lint → build → unit/integration tests → dependency/security scan → package artifacts → deploy staging → smoke tests → manual production approval → progressive rollout/rollback.

Review migrations; backup before production migration; prefer expand/contract schema changes. Never commit secrets. Test backup restoration, not merely backup creation.
