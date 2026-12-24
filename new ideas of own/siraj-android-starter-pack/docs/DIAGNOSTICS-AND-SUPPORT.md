# Diagnostics and Support

Default fields: random report ID, app/build version, OS version, device model, locale,
timezone, error category and timestamp. Coarse region is optional and needs separate consent.
Do not collect contact details, precise GPS, credentials, tokens or private content by default.

Show a plain-language explanation and report preview. Upload only after explicit user action
to an authenticated HTTPS endpoint with rate limits and retention/deletion policy. Offer
local export where feasible. Fatal crashes cannot reliably show an immediate in-app prompt;
offer a report on next launch. Never auto-email raw logs or embed SMTP credentials.
