# PocketLedger

> Portfolio MVP specification — implementation has not started.

## Problem
An offline-first personal expense tracker that remains useful without internet and synchronizes safely when connectivity returns.

## Technology
Kotlin, Jetpack Compose, Room, DataStore, WorkManager, Retrofit/Ktor client (choose one), Material 3

## Quick start
The application commands will be added after the framework/toolchain is selected in M0. See `docs/PROGRAMMERS-GUIDE.md` for the setup checklist. Do not assume the application already runs.

## Product demo
Create transactions in airplane mode, restart app, reconnect, sync once, and prove no duplicate records.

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
