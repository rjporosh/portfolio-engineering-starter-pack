# QA Test Plan

## Device/layout matrix
Android phone portrait/landscape, Android tablet, iPhone, iPad portrait/landscape/split view, macOS resized window, Windows resized window, large text, screen reader, keyboard-only, weak network and offline/reconnect.

## Functional
- Customer can create eligible request.
- Dispatcher assigns/reassigns.
- Technician sees assigned jobs only.
- Invalid state transitions rejected server-side.
- Personal phone numbers never exposed.
- Proposal version and total displayed; stale approval rejected.
- Cost change requires new approval.
- Completion blocked until required evidence/approval.
- Payment callbacks idempotent and reconciled.
- Offline actions sync without duplicates.

## Security
IDOR, cross-customer access, technician unassigned-job access, role escalation, token expiry/revocation, refresh replay, upload URL expiry, rate limiting, enumeration and admin MFA.

## Reliability
Duplicate commands, app killed mid-upload, network change, clock skew, timeout after server commit, worker restart, dead-letter recovery, backup restore.

## Release gates
No production release until critical security issues are closed, restore drill succeeds, privacy/legal review is complete and pilot sign-off is recorded.
