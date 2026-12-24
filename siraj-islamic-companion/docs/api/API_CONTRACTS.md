# API Contracts (planned)

## PrayerTimeProvider

`fetchMonth(LocationProfile location, YearMonth month, PrayerCalculationProfile profile) -> Result<PrayerMonth, PrayerTimeError>`

Adapter responsibilities:
- Build provider request using selected coordinates, date, calculation method and tuning.
- Parse provider response defensively.
- Preserve provider metadata and raw source timestamps for audit/debug.
- Normalize times into typed local-time values using the location timezone.
- Never write directly to active schedule until user confirms changed timings.

## Future domain interfaces

- `LocationRepository`: selected location, manual profile, optional location refresh.
- `PrayerTimetableRepository`: confirmed month, import candidate, manual adjustment.
- `AlarmRuleRepository`: CRUD and per-event preferences.
- `AlarmScheduler`: capabilities, schedule, cancel, preview, test playback.
- `AudioAssetRepository`: bundled/imported/downloaded licensed assets.
- `LearningContentRepository`: versioned approved content bundles.

## Error categories

`networkUnavailable`, `providerUnavailable`, `invalidPayload`, `locationPermissionDenied`, `locationUnavailable`, `timezoneUnknown`, `unsupportedPlatformCapability`, `audioPermissionDenied`, `scheduleLimitReached`, `contentNotReviewed`, `importNeedsReview`.
