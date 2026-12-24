# ADR 0001: Flutter as the shared application framework

- Status: Accepted for MVP
- Date: 2026-12-23

## Context
SIRAJ targets Android, iOS/iPadOS, macOS and Windows with a highly adaptive custom UI. The team wants one primary codebase and fast iteration.

## Decision
Use Flutter/Dart for shared domain and UI. Use platform-specific native adapters for alarms, audio focus, exact-alarm permissions, file import and OS integrations where required.

## Consequences
- Shared UI and most business logic across targets.
- Platform-specific behaviour remains unavoidable, especially alarms and background audio.
- Desktop and mobile layouts must be tested separately.
- Native runner setup, signing and permissions remain per platform.
