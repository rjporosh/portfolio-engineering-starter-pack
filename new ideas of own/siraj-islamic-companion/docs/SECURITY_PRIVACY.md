# Security and Privacy Baseline

- No account is required for core local features.
- Ask for location only when needed and provide manual location.
- Do not transmit precise coordinates unless required for the selected provider and user consent is clear.
- Prefer storing location locally; avoid analytics containing coordinates or prayer completion.
- Validate imported image/PDF/audio files; enforce size and duration limits; reject unsupported MIME types.
- Use HTTPS; do not embed API secrets in the app.
- Provide export and delete-local-data controls.
- If cloud sync is added, document retention, encryption, deletion, data residency and breach handling before launch.
- Analytics, if introduced, must be opt-in or privacy-preserving and must never collect prayer audio or precise location by default.
