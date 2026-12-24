# AI-BRAIN — Product and Engineering Context

## Mission
Build SIRAJ, a reliable, respectful Islamic companion. Android and iOS are separate native apps with aligned product behavior and documentation.

## Product priorities
1. Correctness and trust over feature count.
2. Offline-first: reminders use a locally stored, user-confirmed timetable.
3. Show timetable source, calculation method, timezone, and last update.
4. OCR results are suggestions; never schedule from OCR without user review and confirmation.
5. Bangla and English; accessible typography and screen-reader support.
6. Adaptive UI for portrait/landscape, phones and tablets. No fixed-width layouts.

## MVP scope
- Region/location and calculation-method selection.
- Monthly timetable provider adapter and local cache.
- Timetable image import, OCR, editable preview and confirmation.
- Configurable Sehri alerts: 10, 5, 2, 1 minutes; custom offsets later.
- Iftar reminder and sound selection.
- Fajr, Dhuhr, Asr, Maghrib, Isha reminders; optional Adhan sound.
- Settings, offline/error states and privacy-conscious diagnostics.

## Later roadmap
Salah learner/normal modes, guided recitations, Tahajjud, Jumu'ah, Janazah,
Tarawih, Eid guidance, Islamic special-day reminders, richer audio and dua content.

## Architecture
Presentation -> application/use cases -> domain -> data/platform adapters.
Domain rules must not depend on UI, persistence, network, analytics or vendor SDKs.
Put notifications, audio, OCR, timetable providers and diagnostics behind interfaces.
Use idempotent scheduling and stable event identifiers.

## Reliability
Handle date/timezone changes, schedule edits, app upgrades, reboot on Android,
permission revocation, offline use and stale data. Validate a new timetable before
replacing the last-known-good copy. Never promise exact delivery where the OS cannot.

## Privacy and diagnostics
Default diagnostic data: random report ID, app version, OS version, device model,
locale, timezone, error category and timestamp. Do not collect email, phone,
precise location, tokens, passwords or private user content by default.
Show a preview and obtain explicit consent before uploading. Never auto-email raw logs.
Use an authenticated HTTPS backend; never embed SMTP or server credentials in the app.

## AI agent contract
Read all core docs, ADRs and platform docs before coding. Do not ask the user to repeat
documented context. Do not invent credentials, endpoints, legal approvals or audio rights.
Run tests/builds and report exact commands/results. Never claim a clean build unless run.
At token/context limit: STOP, update AI-HANDOVER with completed work, files, tests,
failures, trade-offs, remaining work and exact next commands. AI tools/models must not
be repository authors or co-authors.
