# Programmer's Guide

## Layers
Presentation (screens/state) -> application (use cases) -> domain (models/rules/interfaces)
-> data/platform (API, persistence, notifications, audio, OCR, diagnostics).
Avoid direct SDK calls from UI and avoid god classes.

## Errors and logs
Use typed expected errors: offline, permission denied, invalid timetable, provider failure,
storage failure. Unexpected exceptions get correlation IDs and safe user-facing messages.
Use structured levels and bounded storage. Redact secrets and sensitive data.

## Tests
Unit-test validation and date/time logic; test scheduling with deterministic clocks/timezones;
test repository cache/offline behavior; UI-test loading/empty/error states. Manually test
reboot, permission revoke, timezone change, Doze/background restrictions, low battery,
large text and multiple device sizes.

## Performance / UI
Keep startup work small, avoid main-thread I/O, use lazy lists and profile before optimizing.
Use adaptive layouts, safe areas/insets, flexible grids and scalable typography. Test
portrait, landscape, phones, tablets, split screen and large fonts.

## Security
No client secrets. Use TLS, least privilege, validation, secure storage when needed,
dependency review and privacy-by-default telemetry.

## Content
Do not bundle siren, Adhan, Qur'an, dua, translation, fonts or artwork without documented
distribution rights. Maintain an asset/license register.
