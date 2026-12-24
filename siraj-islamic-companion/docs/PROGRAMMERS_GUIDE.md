# Programmer's Guide

## Setup

1. Install Flutter stable and run `flutter doctor -v`.
2. Install Xcode (for iOS/macOS) and Android Studio/SDK (for Android). Windows packaging requires Windows + Visual Studio C++ build tools.
3. Generate platform runners if absent: `flutter create --platforms=android,ios,macos,windows .`.
4. Run `flutter pub get`.
5. Run `dart format .`, `flutter analyze`, `flutter test`.

## Architecture

Use feature-first folders:

```text
lib/
  app/                 app composition, routing, dependency injection
  core/                shared primitives, errors, clock, logging, theme
  features/
    prayer_times/
      domain/           entities, repository contracts, use cases
      data/             API DTOs, adapters, local persistence
      application/      providers/controllers
      presentation/     screens/widgets
    alarms/             alarm rules, planner, platform adapters
    learning/           reviewed content models and playback timeline
```

### Dependency direction

`presentation → application → domain ← data`

The domain layer must not import Flutter, Dio, SQLite, platform plugins or UI packages.

## Time correctness

- Use IANA timezone identifiers (e.g. `Asia/Dhaka`), not a fixed UTC offset.
- Store a prayer date separately from its local wall-clock time.
- Resolve each occurrence to an instant using the selected timezone.
- Test midnight boundaries, DST changes, travel, timezone changes, leap days and month/year boundaries.
- Keep original provider values and user-adjusted values separately.
- Do not infer Sehri end from a generic “Imsak” field without an explicit user-selected rule.

## Alarm design

1. `AlarmRule` expresses intent (event, offset, audio, enabled state, priority).
2. `AlarmPlanner` turns a confirmed timetable into deterministic occurrences.
3. `AlarmScheduler` interface exposes platform capabilities and schedule/cancel operations.
4. Android and Apple implementations are separate adapters.
5. Store occurrence IDs and schedule version; cancel stale entries before scheduling replacements.
6. Provide a schedule preview and “test sound” before enabling.
7. Handle app update, device reboot, timezone change and permission revocation.

## Responsive design

- Use `LayoutBuilder` and breakpoints, not device-name checks.
- Phone: compact navigation and one-column content.
- Tablet: navigation rail and two-column panels where useful.
- Desktop: sidebar, constrained max-width content and keyboard focus support.
- Use `SafeArea`, scrollable content, flexible constraints and scalable text.
- Test portrait, landscape, split-screen, resizable windows and large system font settings.

## API integration

Keep provider DTOs in `data/`. Map to domain entities. Validate HTTP status, payload shape, date/time formats and metadata. Add fixture tests for success, malformed data, provider errors and empty days. Never use network response directly in widgets.

## Religious content workflow

Content records require: stable ID, Arabic source text, transliteration, translation, source citation, locale, selected jurisprudential profile, reviewer, review date, version and rights metadata. High-impact prayer-method content requires a second reviewer. Keep editorial workflow outside runtime AI generation.

## Git workflow

- Branch: `feat/<short-name>` or `fix/<short-name>`.
- Commit style: `feat(prayer-times): add monthly timetable cache`.
- Every PR includes tests, screenshots for UI, docs update and risk notes.
- Do not commit generated build output, secrets or unlicensed media.
