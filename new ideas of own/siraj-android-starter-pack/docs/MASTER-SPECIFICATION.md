# Master Specification

## Product
SIRAJ is an offline-first Islamic companion. The first release is focused on dependable
prayer/Ramadan timetable and reminders, not the full learning platform.

## First-launch flow
1. Explain optional location and notification permissions.
2. Offer manual region selection if location is declined.
3. Select calculation method and language.
4. Fetch timetable when online; show source, method, timezone and coverage.
5. User confirms schedule before reminders are activated.

## Timetable image import
Pick/capture image -> OCR candidates -> show image and editable rows -> validate
date/time chronology and coverage -> explicit user confirmation -> persist provenance.
Never silently trust OCR or auto-schedule unreviewed values.

## Reminders
- Sehri: selectable 10/5/2/1-minute presets and configurable siren.
- Iftar: notification and optional sound.
- Five daily prayers: configurable notification and supported Adhan sound.
- Test-preview must not create real scheduled events.
- Stable identifiers; refresh must not duplicate alarms.

## Minimum data model
PrayerDay: localDate, timezoneId, fajr, sunrise, dhuhr, asr, maghrib, isha,
source, calculationMethod, fetchedAt, confirmationStatus.
Use timezone-aware date/time values and retain provenance.

## Non-functional requirements
Offline-first, Bangla/English, accessible, adaptive layouts, secure networking,
bounded logs, safe migrations, graceful permission/offline states.

## Analytics / crash / push
Firebase Analytics, Crashlytics and FCM/APNs are optional later integrations. Configure
only with owner-controlled projects and privacy disclosures. Push must originate from an
authenticated backend, never a client-held server key. Avoid precise location and prayer
schedule contents in analytics.

## Ads and updates
AdMob is off for MVP. Revisit after user growth and privacy/UX review.
Android: Play In-App Updates when eligible, otherwise supported user-approved install.
iOS: App Store updates. Never silently install or bypass OS security. Do not lock users
out of offline prayer schedules just because an update exists.

## Acceptance
Confirmed timetable persists offline; OCR requires confirmation; refresh is idempotent;
permission denial has manual fallback; timezone/date changes reconcile schedules;
diagnostics are previewed and consented; core journeys have automated and device tests.
