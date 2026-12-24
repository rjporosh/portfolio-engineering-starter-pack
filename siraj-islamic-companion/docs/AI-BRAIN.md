# AI-BRAIN — SIRAJ Product and Engineering Brain

## North star

Build a dependable, respectful, offline-first Islamic companion. Trust is the product. Correct timings, transparent sources, licensed audio, privacy and scholarly review outrank feature count or visual effects.

## Product identity

- Name: SIRAJ
- Repository: siraj-islamic-companion
- Tagline: Your Personal Islamic Companion
- Audience: Muslims worldwide, including families, learners and people without nearby mosque access.
- Platforms: Android, iOS/iPadOS, macOS, Windows; Flutter single codebase with native adapters.

## Architectural rules

1. Feature-first Clean Architecture: presentation → application/use cases → domain → data.
2. Domain must not import Flutter, Dio, SQLite or platform plugin types.
3. Repositories expose typed results and domain models, not raw JSON.
4. Local DB is source of truth for confirmed schedules and user settings.
5. Remote prayer-time provider is replaceable; never couple UI to AlAdhan response shape.
6. Alarm scheduling is an adapter with platform capability reporting and a dry-run preview.
7. Every scheduled event has a stable ID and idempotency key; rescheduling cancels old IDs first.
8. All times are stored as local date + local wall-clock time + IANA timezone + source metadata. Keep UTC instant for each resolved occurrence.
9. Do not assume exact alarms are possible on every OS/device state.
10. Religious content is data, not generated prompt text. Store source, reviewer, version, locale, school/profile and review date.

## Audio policy

- AudioAsset metadata: id, category, locale, duration, checksum, source, creator, license, attribution, offlineAllowed, reviewStatus.
- Never commit audio unless license and redistribution rights are documented.
- Ship horn / siren may be user-imported or sourced from a verified permissive license. User recordings stay local unless explicitly shared.
- User-selected audio must be previewable. Never unexpectedly play loud audio during setup.
- Voice announcement templates must be editable and reviewed for Bangla/English pronunciation.

## Religious content governance

- No LLM-authored Arabic prayer text, hadith grading, fatwa, or fiqh rule in production.
- Content bundle changes require source URL/book reference, exact edition/page where possible, translator/reciter license, reviewer identity/qualification, and second review for high-impact rulings.
- Clearly distinguish fard, wajib, sunnah, recommended, optional, and local custom according to a named reviewed profile.
- Support differences respectfully. Do not label a valid differing practice as wrong.
- “Practice mode” must not claim to replace congregational prayer or an imam.

## Privacy

- Ask GPS only at the moment location is needed.
- Manual location must remain available.
- Location change detection is opt-in and coarse/geofence-based where possible; no continuous tracking by default.
- Do not upload location, prayer completion, audio recordings or personal notes without explicit consent.

## Engineering quality gates

- `dart format --output=none --set-exit-if-changed .`
- `flutter analyze`
- `flutter test`
- Unit tests for date/time, timezone/DST, alarm idempotency, OCR parsing and calculation profile.
- Device matrix tests: Android 13+, Android 14+, iOS current + previous supported, iPad split view, macOS, Windows.
- Test reboot, force-stop, battery saver, timezone change, daylight saving, permission denied, offline and audio interruption.

## MVP priority

P0: responsive shell, onboarding, location/manual city, prayer timetable, local persistence, Ramadan import/review, siren/voice rules, audio preview, notifications/alarm capability UI.
P1: adhan settings, dua library, fasting reminders, Tahajjud and Islamic calendar.
P2: scholar-reviewed Salah learning, audio synchronization, special prayers, Quran integration, offline content packs.
P3: accounts/backup/sync, widgets, wearables, community timetables, advanced accessibility.
