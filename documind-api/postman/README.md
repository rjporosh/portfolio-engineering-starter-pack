# Postman Collection Guide

Create and maintain `postman/collection.json` and `postman/local.environment.json` (commit only placeholder values). Requirements:
- Collection-level auth uses `{{accessToken}}`.
- Login request test script stores `accessToken` and `refreshToken` in the active environment.
- Refresh request updates both tokens automatically.
- Create-resource scripts store generated IDs for later requests.
- Pre-request scripts refresh only when expiry metadata is known; avoid infinite refresh loops.
- Tests assert status, content type, schema essentials, correlation ID and stable error codes.
- Never export real credentials, tokens, personal data or production URLs.
- Include a reset/cleanup workflow safe for local seeded data only.
