# SIRAJ — Master Product Specification

## 1. Product definition

SIRAJ is an offline-first, adaptive Islamic companion. It combines prayer-time awareness, Ramadan Sehri/Iftar routines, configurable audio reminders, guided Salah education, Quran/dua learning, Islamic calendar preparation and personal worship reminders.

## 2. Target platforms

- Android phones and tablets
- iPhone and iPad
- macOS (Apple Silicon and supported Intel versions)
- Windows 10/11
- Optional web companion later; web is not the primary alarm platform

One Flutter/Dart domain and presentation codebase. Platform-specific audio, exact alarm, permission, file import and background scheduling adapters are allowed and expected.

## 3. Personas

- Everyday worshipper who needs reliable local prayer times and reminders.
- Ramadan user who wants a monthly timetable and configurable ship-horn-style siren.
- Child/new learner who benefits from slow, clearly narrated step-by-step instruction.
- Experienced worshipper who wants concise imam/lead-recitation audio or quiet prompts.
- Muslim living where a nearby mosque or community support is unavailable.

## 4. Functional modules

### 4.1 Onboarding and location
- First-run location permission is optional, contextual and explainable.
- Offer GPS, manual city, manual coordinates, and imported timetable as equivalent choices.
- Store a human-readable place label and timezone with the selected location.
- Location change detection must be opt-in/configurable. Do not continuously track.
- When the region changes, show a preview of the new timetable and ask before replacing the active schedule; never silently move alarms.
- Keep last confirmed timetable usable offline.

### 4.2 Prayer timetable
- Daily, weekly and monthly Fajr, Sunrise, Dhuhr, Asr, Maghrib and Isha.
- Calculation method, madhhab/asr school where relevant, high-latitude rule, timezone, offsets and source metadata.
- Display source and last-updated timestamp.
- Manual correction per prayer and local mosque timetable override.
- Ramadan Sehri cutoff and Iftar time must be explicit and configurable. Do not assume Imsak equals Fajr or Sunset equals a local mosque's Iftar announcement without user confirmation.
- Imported monthly timetable: photo/PDF/manual CSV input → OCR candidate extraction → user review/edit → confirm → persist all dates. OCR must never auto-activate unreviewed times.

### 4.3 Ramadan siren and voice reminders
- Three configurable siren events: start, midpoint and end of Sehri window.
- Configurable lead-time announcements: 10, 5, 2 and 1 minute before selected cutoff.
- Iftar reminder at selected Iftar time.
- Per-event enable/disable, sound selection, volume preference (subject to OS), repeat policy, voice language and preview.
- Presets: Full schedule, Start/Mid/End, Last 10 minutes, Last 5/2/1 minutes, Siren only, Voice only, Silent/notification only, Custom.
- User may import their own siren or voice recording. Include only audio with redistribution rights; do not bundle an unlicensed ship recording.
- Audio clips should be normalized and tagged with source, author, license, duration and locale.
- Avoid overlapping events: priority and queue policy must be deterministic; allow snooze/stop from notification where supported.

### 4.4 Adhan and dua
- Select per prayer: full adhan, short excerpt (only if licensed and clearly labelled), notification-only, or off.
- Fajr-specific adhan selection must be independently configurable.
- Adhan dua reminder is separate, opt-in and sourced/verified.
- Never imply that a 20-second excerpt is a universally valid replacement for a full adhan; label it as a reminder/audio snippet.
- Audio playback is subject to platform policies, permission, Focus/DND, battery and user volume settings.

### 4.5 Salah learning and guided mode
- Learning tracks: beginner/child, practice, concise reference.
- Configurable audio layers: imam voice, congregation response, learner narration, transliteration, translation, captions and silent visual guide.
- Show action, posture illustration/video, Arabic, transliteration, translation and source reference in sync.
- User selects a validated prayer template (e.g. Fajr, Dhuhr, Asr, Maghrib, Isha, Witr) and their supported jurisprudential practice.
- Show rak'ah breakdown and distinguish fard/sunnah/nafl/witr according to the selected verified content profile.
- Surah rotation/customization must be a learning preference, not a claim that a specific surah is obligatory in every rak'ah. Clearly mark recommendations vs requirements.
- App-guided recitation is a teaching aid, not a substitute for an imam, congregation, or qualified instruction. Do not claim it makes a home prayer equivalent to mosque congregation.
- Do not generate Arabic prayer text or rulings with an LLM at runtime.

### 4.6 Special prayers and occasions
- Guided learning modules for Jumu'ah, Tarawih, Tahajjud, Eid al-Fitr, Eid al-Adha, Janazah and other selected occasions.
- Separate “Learn the method” and “Start guided practice” flows.
- Janazah content must distinguish relevant cases (adult male/female, child) only where verified sources support the distinction; show school-specific differences and local scholar review.
- Shab-e-Barat and Shab-e-Qadr practices are presented with source notes and scholarly differences, not as universally agreed fixed rak'ah prescriptions.
- Jumu'ah and Eid content should distinguish khutbah, congregation, conditions and local mosque practice.
- Do not market the app as ensuring nobody misses Eid/Jumu'ah; show local date/time and remind users to confirm community announcements.

### 4.7 Daily routines and notifications
- Prayer preparation sequence and completion checklists (e.g. Fajr sunnah before fard) only from selected verified content profile.
- User-controlled reminders; completion state is private and local by default.
- Tahajjud reminder based on configurable interval before Fajr, with sleep-friendly quiet mode.
- Islamic occasions calendar with advance preparation reminders; local moon-sighting announcements override computed dates.
- Fasting intention and Iftar dua: display Arabic, transliteration, translation, source and local practice note; allow audio and text independently.

### 4.8 Quran, dua and learning library
- Quran text/translation/recitation from approved providers with attribution and license metadata.
- Bookmark, repeat, playback speed, offline download where rights allow.
- Dua library with source grading/attribution reviewed by content editors.

## 5. Non-functional requirements

- Offline-first: timetable, alarm plan, settings, saved learning modules and downloaded licensed audio work without network.
- Reliability: idempotent scheduling, duplicate prevention, timezone/DST handling, reboot recovery where supported, schedule audit log.
- Privacy: collect minimum location data; no account required for core features; export/delete local data.
- Accessibility: text scaling, RTL, contrast, captions, screen reader labels, reduced motion.
- Performance: avoid loading all audio into memory; stream or decode short clips efficiently; paginate content.
- Responsive: no fixed screen width; use breakpoints and adaptive navigation; no stretched desktop UI on phone or vice versa.
- Security: validate imported files, limit size, avoid arbitrary remote audio URLs, use HTTPS, no secrets in client.

## 6. UX design direction

Visual identity: deep emerald, warm ivory, muted brass/gold accents, restrained geometric patterns, calm typography. Avoid clutter and excessive ornament. Phone: bottom navigation; tablet: navigation rail; desktop: sidebar + constrained content width. Landscape uses two-column content when useful. All layouts scroll safely and respect system text scale.

## 7. Data entities (initial)

- UserPreferences
- LocationProfile
- PrayerCalculationProfile
- PrayerDay / PrayerTime
- RamadanDay / SehriWindow / IftarTime
- AlarmRule / ScheduledOccurrence / PlaybackQueueItem
- AudioAsset / AudioLicense
- LearningTrack / PrayerTemplate / PrayerStep / RecitationSegment
- ContentSource / ReviewRecord / JurisprudenceProfile
- Occasion / Reminder / CompletionRecord

## 8. Acceptance criteria for MVP

1. User can choose GPS or manual location and see a full month of prayer times.
2. User can manually adjust a time and see source/adjustment metadata.
3. Timetable survives app restart and airplane mode.
4. User can configure at least three Sehri siren events and the 10/5/2/1-minute announcements independently.
5. User can test audio immediately and see a schedule preview before activation.
6. Android exact alarm capability and iOS notification limitations are clearly explained in onboarding/settings.
7. Imported timetable OCR requires human confirmation before activation.
8. No unreviewed religious text or unlicensed recording ships in release.

## 9. Out of scope for MVP

- AI-generated fatwa or prayer rulings.
- Social network, public user profiles or location sharing.
- Cloud sync/account system unless later justified.
- Guaranteed alarm override of device silent mode or OS restrictions.
- Automatically deciding a user's madhhab or local religious authority.
