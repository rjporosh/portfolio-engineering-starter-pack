#!/usr/bin/env bash
set -euo pipefail
OWNER="rjporosh"
AUTHOR_NAME="MD. IKRAMUL ISLAM SIDDIQUE POROSH"
AUTHOR_EMAIL="poroshdeveloper@gmail.com"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
command -v git >/dev/null || { echo "Install Git first"; exit 1; }
command -v gh >/dev/null || { echo "Install GitHub CLI: https://cli.github.com/"; exit 1; }
gh auth status >/dev/null || { echo "Run gh auth login and authenticate as rjporosh"; exit 1; }
publish() {
  local name="$1" desc="$2" dir="$ROOT/$1" full="$OWNER/$1"
  cd "$dir"
  [[ -d .git ]] || git init -b main
  git config user.name "$AUTHOR_NAME"
  git config user.email "$AUTHOR_EMAIL"
  git add .
  if ! git diff --cached --quiet; then git commit -m "chore: initialize MVP project specification"; fi
  if ! gh repo view "$full" >/dev/null 2>&1; then
    gh repo create "$full" --public --description "$desc"
  else
    echo "Repository already exists: $full"
  fi
  if git remote get-url origin >/dev/null 2>&1; then
    git remote set-url origin "https://github.com/$full.git"
  else
    git remote add origin "https://github.com/$full.git"
  fi
  git push -u origin main
  gh repo edit "$full" --description "$desc" --add-topic portfolio --add-topic software-engineering || true
  echo "Published https://github.com/$full"
}
publish relayforge-api "RelayForge — NestJS and Next.js webhook delivery and reliability console." 
publish documind-api "DocuMind — FastAPI and Next.js document intake and review workspace."
publish freshroute-api "FreshRoute — Spring Boot and Angular fresh produce inventory and reservation portal."
publish pocketledger-android "PocketLedger — offline-first Kotlin and Jetpack Compose personal finance tracker."
publish queuecare-mobile "QueueCare — React Native and Expo clinic appointment and queue companion."
publish freshkeep-flutter "FreshKeep — Flutter pantry and food expiry companion."
publish fieldops-maui "FieldOps — .NET MAUI offline field inspection companion."
