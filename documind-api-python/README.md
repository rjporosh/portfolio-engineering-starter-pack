# DocuMind API

> Portfolio MVP specification — implementation has not started.

## Problem
A document intake API that extracts structured fields from invoices/receipts and lets users review and correct uncertain results.

## Technology
Python latest stable, FastAPI, Pydantic, SQLAlchemy, PostgreSQL adapter, local file storage; optional Redis/Celery and OCR provider

## Quick start
The application commands will be added after the framework/toolchain is selected in M0. See `docs/PROGRAMMERS-GUIDE.md` for the setup checklist. Do not assume the application already runs.

## Product demo
Upload a sample invoice, inspect extracted fields and confidence, correct a field, view revision history and export validated data.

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
