# ADR 0002 — Offline-first schedule
Status: Accepted

Decision: persist the last user-confirmed valid timetable and schedule reminders locally.
Reason: core reminders must remain useful without network connectivity.
Consequence: show provenance/freshness and validate before replacing last-known-good data.
