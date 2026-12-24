# Publish the seven repositories

The connected GitHub actions available in this session can inspect repositories and write files to existing repositories, but cannot create new repositories. Therefore this pack includes a safe GitHub CLI script to create and push all seven repositories from your authenticated machine.

## One-time setup
1. Install Git.
2. Install GitHub CLI: https://cli.github.com/
3. Run `gh auth login` and authenticate as `rjporosh`.
4. Extract this ZIP and open a terminal in the extracted root folder.

## Windows PowerShell
```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\scripts\publish-all.ps1
```

## macOS / Linux / Git Bash
```bash
bash ./scripts/publish-all.sh
```

The script initializes each repository, sets your requested local Git author identity, commits the starter documents, creates the public GitHub repository if absent, sets `origin`, pushes `main`, and applies the description/topics.

The script does not force-push. If an existing remote has unrelated history, it stops on push so you can reconcile safely. Review the `--public` setting before running; change to `--private` if needed.

Git author:
- `MD. IKRAMUL ISLAM SIDDIQUE POROSH`
- `poroshdeveloper@gmail.com`

These are documentation/specification starters, not finished apps. Do not claim implementation, zero warnings or passing tests until verified.
