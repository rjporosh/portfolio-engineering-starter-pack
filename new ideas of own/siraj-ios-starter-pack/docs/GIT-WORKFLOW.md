# Git Workflow

Configure the primary human author:
```bash
git config user.name "MD IKRAMUL ISLAM SIDDIQUE POROSH"
git config user.email "poroshdeveloper@gmail.com"
```

When the co-founder genuinely contributed to a commit, add:
```text
Co-authored-by: MD NAHIDUL ISLAM SODDIQUE PRINCE <mnisiddique30@gmail.com>
```
Do not falsely attribute work. AI agents/models are never authors or co-authors.

Use branches `feature/<name>` and `fix/<name>`. Conventional commits:
`feat(scope):`, `fix(scope):`, `docs(scope):`, `test(scope):`, `chore(scope):`.
Review diff, run checks, update docs/handover, and scan for secrets before committing.
