# Platform Limitations: alarms, audio and location

## Android

- Exact alarms are permission- and policy-sensitive on modern Android. Check the platform's exact-alarm capability before promising precise timing.
- Reboot recovery, battery optimization, manufacturer background restrictions, app force-stop and permission revocation require explicit testing.
- A foreground service may be needed for some sustained playback use cases and must comply with current Android foreground-service types and notification rules.

## iOS / iPadOS

- Local notifications are the dependable baseline for scheduled reminders, but they do not provide unrestricted arbitrary long-form background audio at a chosen time.
- Critical Alerts require a special Apple entitlement and are not generally available to ordinary apps.
- Focus, silent mode, notification settings and OS scheduling may affect delivery. Do not claim an iPhone will play a ship siren or full adhan at exact time in every state.
- Design an honest fallback: local notification, optional short approved notification sound within platform limits, and clear capability status.

## macOS / Windows

- Desktop notifications and background playback behaviour differ from mobile. Test sleep/wake, app quit, startup and audio-device changes.
- A desktop companion should not be the only alarm device for users relying on a time-critical reminder.

## GPS and travel

- Request foreground location only when user selects “Use my location”.
- Offer manual location and timetable import.
- Location change detection must be configurable and should prompt before switching the active timetable.
- Timezone change must trigger schedule recomputation and user-visible confirmation.

## Product promise

SIRAJ provides best-effort reminders within each operating system's capabilities. It cannot override hardware mute, Focus/Do Not Disturb, revoked permissions, power-off, force-stop, battery policies or network outages.
