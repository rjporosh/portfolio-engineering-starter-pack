# FRONTEND-SPECIFICATION.md

## Product requirement
The frontend is a first-class deliverable, not a placeholder, Swagger substitute or screenshot-only mockup. A reviewer must be able to understand and use the product through the browser.

## Required screens
- Branded public landing/sign-in experience with clear product value proposition.
- Authenticated application shell with responsive navigation.
- Dashboard with real API-backed metrics and recent activity.
- Complete primary business workflow from create through detail/update/status transitions.
- Search, filtering, sorting and pagination where relevant.
- Profile/security settings, session logout and error handling.
- Audit/activity view appropriate to the product.
- API connection/health status and useful empty/loading/offline/error states.

## UX quality
- Create a cohesive brand: name, logo mark, color tokens, typography, spacing and component rules.
- Follow Material Design principles without blindly copying default component appearance.
- Responsive at 360px mobile, tablet and desktop widths. No horizontal overflow, clipped forms, stretched cards or excessive blank space.
- Readable body text, meaningful icon labels, comfortable touch targets, keyboard navigation and accessible contrast.
- Use skeletons sparingly, clear empty states, actionable validation messages and confirmation for destructive actions.
- Use charts only when backed by real API data and useful to the workflow.
- Include seeded demo account and sample data; clearly mark it as demo data.

## Integration
- Frontend uses the real backend base URL from environment configuration.
- Central API client handles correlation ID, auth, refresh, timeout, cancellation and normalized errors.
- Never store refresh tokens in localStorage when a safer httpOnly cookie flow is available. Document the selected browser token strategy and CSRF protections.
- No secrets in frontend bundles.
- API schema is the contract; add a documented OpenAPI client generation step.
- Include component tests and end-to-end smoke tests for the primary journey.

## Acceptance
A reviewer can clone, run the documented command, sign in with demo credentials, complete the primary workflow, refresh the page and see persisted data. The application must not rely on hardcoded fake data for core workflows.

## Product-specific frontend workflow
The UI must expose the real user journey for freshroute api. Implement every core workflow in the product's `MASTER-SPECIFICATION.md`, not just a generic dashboard. The main demo flow must be achievable entirely in the browser.
