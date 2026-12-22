# RelayForge API

> Portfolio MVP specification — implementation has not started.

## Problem
A reliable webhook delivery and event relay service for SaaS products that need signed outbound events, retries, replay, idempotency and delivery visibility.

## Technology
NestJS (latest stable), TypeScript, PostgreSQL adapter, Prisma or TypeORM (choose one and pin it), Redis optional, RabbitMQ optional

## Quick start
The application commands will be added after the framework/toolchain is selected in M0. See `docs/PROGRAMMERS-GUIDE.md` for the setup checklist. Do not assume the application already runs.

## Product demo
Create a workspace, register a receiver endpoint, publish an event, inspect the signed delivery, force a failure, observe retry, then replay the event.

## Repository guide
- `AI-BRAIN.md` — persistent agent operating rules
- `MASTER-SPECIFICATION.md` — product and technical requirements
- `MASTER-PROMPT.md` — copy/paste execution prompt
- `ROADMAP.md` — milestone checklist
- `RELEASE-NOTES.md` — tester-facing changes and test instructions
- `AI-HANDOVER.md` — exact continuation checkpoint
- `docs/` — architecture, ADRs, API and developer guides

## Status
Documentation starter only. Update this section when a runnable vertical slice exists and attach real test/deployment evidence.
