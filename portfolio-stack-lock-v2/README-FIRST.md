# Portfolio Starter Pack — Full-Stack Stack-Locked Addendum (v2)

This addendum closes an important gap in the original starter pack: each backend now has a mandatory, named frontend and an explicit stack contract.

## Apply this addendum
For each matching repository folder from the original ZIP, copy that project's `STACK-LOCK.md` and `FRONTEND-SPECIFICATION.md` into the repository root. Replace its `MASTER-PROMPT.md` with the `MASTER-PROMPT-ADDENDUM.md` content appended to the existing prompt, or append the file verbatim. The agent must read these files before implementation.

## Fixed mapping
- RelayForge: NestJS API + React/Vite web console.
- DocuMind: FastAPI + Next.js web workspace.
- FreshRoute: Spring Boot API + Angular web application.

## Version policy
Versions listed are target major/minor baselines based on official release information available on 2026-12-24. At project bootstrap, verify the latest stable security patch within that selected major line, then pin exact versions in lockfiles. Do not upgrade to a new major or switch libraries without a written ADR and explicit owner approval. Do not use alpha, beta, RC, canary or nightly packages.

## Why not pin every patch here?
Patch releases move quickly. A fixed architecture and major line prevent stack drift; lockfiles capture exact reproducible package versions at implementation time.
