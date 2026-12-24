# Mandatory Stack-Lock and Full-Stack Completion Addendum

This document is part of the project contract and overrides any ambiguous wording in the older prompt.

1. Read `STACK-LOCK.md` and `FRONTEND-SPECIFICATION.md` before coding.
2. Use exactly the backend and frontend stack specified for this repository. No substitutions, framework experiments, parallel implementations or extra frontend frameworks.
3. Deliver a complete full-stack product: API, database migrations/seed, responsive frontend, authentication flow, error/loading/empty states, demo credentials/seed data, tests, Docker setup, documentation and a repeatable demo.
4. The frontend must call the real local API. No fake hardcoded dashboard metrics or mock-only primary workflows. A deterministic demo seed is allowed and must be clearly identified.
5. Use the API's generated OpenAPI contract as the source of truth. Keep frontend API types synchronized; document the generation/update command.
6. Use one package manager and commit its lockfile. Pin exact direct dependency versions and use reproducible installs.
7. Do not silently omit scope. If a feature is too large, cut it according to the MVP priorities and document the trade-off in ADR and handover.
8. Never claim production readiness, security certification, benchmark results or test success without evidence.
9. Build and test frontend and backend independently and through the integrated Docker Compose demo.
10. Before context exhaustion, stop and update `AI-HANDOVER.md`, `ROADMAP.md`, and `RELEASE-NOTES.md`, including the exact next command and first task. Do not redo completed milestones.

Definition of complete: a new reviewer can clone the repository, follow README, start the complete product locally, sign in with documented demo credentials, perform the main workflow in the browser, inspect API docs, run tests, and understand known limitations.
