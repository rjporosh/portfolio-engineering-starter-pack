# Roadmap

Estimates assume one experienced developer working full-time, with design/content review support when needed. Calendar time grows with device testing, content sourcing and review. Do not treat these estimates as a delivery promise.

| Phase | Scope | Estimate | Exit gate |
|---|---|---:|---|
| 0. Foundation | Flutter shell, CI, theme, responsive navigation, architecture | 2–4 days | Android/iOS/macOS/Windows build skeleton; tests green |
| 1. Prayer times | Location/manual city, API adapter, monthly calendar, local cache, adjustments | 4–7 days | Verified fixture tests and offline timetable |
| 2. Ramadan MVP | Timetable photo import + review, siren/voice rules, preview, local reminders | 7–12 days | Android device tests; iOS fallback behaviour documented |
| 3. Adhan & routines | Per-prayer adhan settings, dua, fasting intentions, Tahajjud | 5–8 days | Audio rights and content review complete |
| 4. Salah learning MVP | Verified Fajr + one configurable template, synchronized learner/practice modes | 2–4 weeks | Scholar review, accessibility and usability test |
| 5. Extended worship | Other prayers, Tarawih, Eid, Jumu'ah, Janazah, occasion calendar | 4–8+ weeks | Each module separately reviewed and signed off |
| 6. Release hardening | Localization, store assets, privacy, security, device matrix, crash monitoring | 2–4 weeks | Release checklist and beta feedback closed |

## Fastest sensible delivery

- **Demo/prototype:** 3–5 days (static UI + mocked timetable + configurable reminder preview; not dependable alarms).
- **Useful Ramadan MVP:** roughly 3–5 weeks for one experienced developer, assuming API integration and no extensive scholar-reviewed learning library.
- **Reliable multi-platform release:** roughly 8–14+ weeks, depending on iOS audio requirements, device matrix, content/audio licensing and review.
- **Full “personal Huzur” learning library:** additional months; content accuracy and audio production are the bottleneck, not just coding.

## Release gates

- Alpha: prayer times and timetable import, no public religious instruction.
- Beta: tested alarm/reminder paths, audio license ledger, content review workflow.
- 1.0: all published religious modules have named reviewers, references, versioning and rollback path.
