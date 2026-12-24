# AI-BRAIN — read first every session

- Product: FreshRoute — Local Produce Inventory & Reservation Portal
- Read STACK-LOCK.md first. Stack is fixed; no substitutions without ADR + owner approval.
- MVP is the priority. Do not implement future architecture before MVP acceptance.
- Default profile must run without Docker, PostgreSQL, Redis, RabbitMQ or cloud credentials.
- Use the specified ORM and in-memory/local database; isolate persistence behind repository interfaces.
- Do not build all database providers. PostgreSQL is phase 2 for backend apps.
- Redis/RabbitMQ/OpenTelemetry/Grafana are optional future integrations, disabled by default.
- UI must be real and usable; no static-only mockup, dead buttons or fake business metrics.
- Inspect git status and AI-HANDOVER.md before changing files. Resume exactly; do not redo completed work.
- Update tests and docs with each feature. Never claim tests/builds passed without running commands.
- When context is low (~15% remaining), stop coding, run focused checks, update AI-HANDOVER.md, ROADMAP.md and RELEASE-NOTES.md, then give the next agent one exact command.
- Git author: MD. IKRAMUL ISLAM SIDDIQUE POROSH <poroshdeveloper@gmail.com>.
- Use meaningful Conventional Commits. Never mention AI vendor names in repository content or commit messages.
