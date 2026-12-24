# Postman

Create an importable collection for the MVP workflow: Postman collection with login, producer lot creation, catalogue search, reservation, cancellation and concurrency checks.

Use collection-level base URL and auth variables. Pre-request scripts should create/request tokens only when auth exists; test scripts should assert status, response schema, correlation ID and business invariants. Capture IDs from responses automatically. Never commit live credentials or tokens.
