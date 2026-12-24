# ADR 0002: Offline-first local source of truth

- Status: Accepted
- Date: 2026-12-23

## Decision
Confirmed prayer timetables, user alarm rules, location profile, preferences and downloaded licensed content are stored locally. Network providers update candidate data; users confirm changes when they materially affect prayer/alarm times.

## Consequences
- Core features can work offline after setup/download.
- Requires schema migrations, conflict policy and explicit stale-data indicators.
- Cloud sync is deferred until there is a clear privacy and account model.
