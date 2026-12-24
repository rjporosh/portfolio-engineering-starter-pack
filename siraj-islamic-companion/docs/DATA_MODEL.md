# Initial Data Model (conceptual)

## LocationProfile

`id, label, latitude?, longitude?, timezoneId, source(gps|manual|import), isActive, updatedAt`

## PrayerCalculationProfile

`id, provider, methodId, asrSchool, highLatitudeRule, offsetsByPrayer, localAuthorityLabel, verifiedAt`

## PrayerDay

`dateLocal, locationProfileId, timezoneId, source, fetchedAt, confirmationState, prayerTimes[]`

## PrayerTime

`kind, localTime, providerTime, userOffsetMinutes, isManuallyOverridden`

## AlarmRule

`id, eventType(sehriStart|sehriMid|sehriEnd|sehriOffset|iftar|adhan|tahajjud), offsetMinutes, enabled, audioAssetId?, voiceTemplateId?, priority, quietHoursPolicy`

## ScheduledOccurrence

`id, ruleId, localDate, timezoneId, scheduledInstant, scheduleVersion, platformId, state`

## AudioAsset

`id, category, locale, uri, durationMs, sha256, source, license, attribution, offlineAllowed, reviewStatus`

## LearningContent

`id, version, topic, locale, profileId, sourceRefs[], reviewer, reviewDate, status, steps[]`

All schemas require migration versioning. Store local wall-clock time and timezone, not only UTC offsets.
