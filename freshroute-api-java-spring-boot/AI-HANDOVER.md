# AI-HANDOVER

## Current checkpoint
- Status: NOT STARTED — documentation starter pack only.
- Last verified commit: none.
- Working directory: repository root.
- Current branch: record after repository creation.

## Completed
- Product concept, requirements and acceptance demo documented.
- Engineering rules, token exhaustion protocol and roadmap prepared.

## Not completed
- All application code, infrastructure, tests, deployment and runtime verification.

## Verification evidence
- No build/test commands have been run. Do not infer success.

## Risks / decisions
- InMemory is ephemeral and intended for demo/test only.
- Implement InMemory plus one durable DB provider first. Add other providers incrementally with contract tests.
- Vector search is a separate capability, not a transactional DB adapter.
- In-process queue fallback is single-instance and non-durable.
- Mobile background sync is OS-scheduled and cannot be promised to run at an exact time.

## Exact continuation instruction
From the repository root, run:
`git status --short && find . -maxdepth 3 -type f | sort`
Then read `AI-BRAIN.md`, `MASTER-SPECIFICATION.md`, `ROADMAP.md`, `RELEASE-NOTES.md`, and this file. Inspect installed toolchain versions. Start M0 only. Do not claim any feature is implemented until code and tests exist.

## Next agent must NOT
- Recreate these documentation files.
- Add every database/cache/broker adapter in the first milestone.
- Introduce Kubernetes or paid services for the MVP.
- Rewrite history or change the required Git author identity.
