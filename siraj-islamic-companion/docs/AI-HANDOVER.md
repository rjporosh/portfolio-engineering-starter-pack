# AI-HANDOVER — Current State and Next Actions

## Current repository state

This repository is a documentation-rich Flutter starter, not a feature-complete app. It contains a runnable app shell, a responsive dashboard layout, theme tokens, a test starter, API collection and architecture/product documents.

## Implemented

- Flutter app entry point and Riverpod ProviderScope.
- Material 3 light/dark theme.
- Responsive dashboard: one column on narrow phones, two columns on medium widths, three columns on wide layouts; max content width on large screens.
- Product/architecture specifications and API request examples.

## Not implemented yet

- Real prayer-time fetching, parsing, caching or calculation verification.
- GPS permission flow and manual location UI.
- SQLite/Drift schema and migrations.
- OCR/image import workflow.
- Actual alarm scheduling, siren/adhan playback or background audio.
- Religious learning content, recitation audio or scholar review.
- Platform permission/entitlement setup and store packaging.

## Next engineering sequence

1. Generate platform runners: `flutter create --platforms=android,ios,macos,windows .`.
2. Run `flutter pub get`, `dart format .`, `flutter analyze`, `flutter test`.
3. Add `PrayerTimeProvider` interface and AlAdhan adapter; add fixture-driven parser tests.
4. Add Drift database and store confirmed monthly calendar + calculation profile.
5. Build onboarding: manual city first, GPS optional, import timetable option.
6. Build timetable confirmation and manual adjustment screen.
7. Implement alarm-rule domain and schedule preview independent of OS plugins.
8. Implement Android alarm adapter; separately implement iOS notification adapter and capability disclosures.
9. Add audio asset licensing pipeline and local user-imported audio.
10. Conduct qualified scholar review before any prayer/dua instructional content is published.

## Do not do

- Do not auto-activate OCR output without user review.
- Do not silently change location or prayer calculation method.
- Do not promise guaranteed alarms under every OS/device state.
- Do not generate religious text or rulings with an LLM.
- Do not add an audio file without license/attribution metadata.
- Do not claim a home guided playback is equivalent to a mosque congregation.

## Definition of done for each feature

- Domain use case and typed errors.
- Local persistence and offline behaviour where relevant.
- Loading/empty/error/success states.
- Responsive phone/tablet/desktop layouts.
- Accessibility labels and localization keys.
- Unit + widget tests.
- Documentation and ADR update if architecture changes.
