$ErrorActionPreference = "Stop"
$Owner = "rjporosh"
$AuthorName = "MD. IKRAMUL ISLAM SIDDIQUE POROSH"
$AuthorEmail = "poroshdeveloper@gmail.com"
$Root = Split-Path -Parent $PSScriptRoot
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw "Install Git first." }
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) { throw "Install GitHub CLI: https://cli.github.com/" }
gh auth status | Out-Null
$Projects = @(
@{N="relayforge-api";D="RelayForge — NestJS and Next.js webhook delivery and reliability console."},
@{N="documind-api";D="DocuMind — FastAPI and Next.js document intake and review workspace."},
@{N="freshroute-api";D="FreshRoute — Spring Boot and Angular fresh produce inventory and reservation portal."},
@{N="pocketledger-android";D="PocketLedger — offline-first Kotlin and Jetpack Compose personal finance tracker."},
@{N="queuecare-mobile";D="QueueCare — React Native and Expo clinic appointment and queue companion."},
@{N="freshkeep-flutter";D="FreshKeep — Flutter pantry and food expiry companion."},
@{N="fieldops-maui";D="FieldOps — .NET MAUI offline field inspection companion."}
)
foreach ($p in $Projects) {
  $full="$Owner/$($p.N)"
  Push-Location (Join-Path $Root $p.N)
  try {
    if (-not (Test-Path ".git")) { git init -b main }
    git config user.name $AuthorName
    git config user.email $AuthorEmail
    git add .
    git diff --cached --quiet
    if ($LASTEXITCODE -ne 0) { git commit -m "chore: initialize MVP project specification" }
    gh repo view $full *> $null
    if ($LASTEXITCODE -ne 0) { gh repo create $full --public --description $p.D }
    $remote = git remote get-url origin 2>$null
    if ($LASTEXITCODE -eq 0) { git remote set-url origin "https://github.com/$full.git" }
    else { git remote add origin "https://github.com/$full.git" }
    git push -u origin main
    gh repo edit $full --description $p.D --add-topic portfolio --add-topic software-engineering
    Write-Host "Published https://github.com/$full" -ForegroundColor Green
  } finally { Pop-Location }
}
