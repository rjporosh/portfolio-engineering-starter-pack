# Master Product Specification

## Vision
Deliver reliable, transparent home electrical maintenance through a subscription service, with accountable dispatch, evidence-backed job records and clear approval of extra materials.

## Launch assumptions to validate
- Initial coverage: Gulshan and Banani, Dhaka.
- Initial service category: residential electrical troubleshooting and repair.
- BDT 1,000 and BDT 2,000 monthly plans are pricing hypotheses, not approved offers.
- Define service hours, fair-use/visit limits, response targets, exclusions, emergency charges, parts policy, renewal, refund and cancellation terms before selling subscriptions.

## Goals
1. Simple customer service requests.
2. Admin-controlled assignment and operational visibility.
3. Auditable technician job stages and time records.
4. Itemized materials with customer approval before charge/purchase where practical.
5. Protect customer and technician personal phone numbers.
6. Work reliably through intermittent connectivity.
7. Provide fair dispute handling and operational reporting.

## Roles and permissions
### Customer
Manage own profile/address; view plans/subscription; create and track own requests; receive assigned technician status/ETA; communicate in-app or through masked relay; approve/reject a specific version of material proposal; view invoices/payments; raise disputes.

### Technician
View only assigned jobs and minimum information needed; accept/reject with reason; record en-route/arrival/start/pause/resume/completion; submit itemized materials and receipts; upload task-relevant before/after evidence. Cannot see customer payment credentials or personal number, nor alter finalized audit/payment records.

### Admin/dispatcher
Manage customers, addresses, plans, subscriptions, service coverage, requests, assignment, technician roster, catalogues, vouchers, approvals, invoices, payment reconciliation, reports and support. Sensitive location access must be role-restricted and audited.

## Core workflow
1. Customer selects service address, category, issue description, preferred window and optional media.
2. Backend validates coverage and subscription rules, then creates request.
3. Dispatcher triages and assigns a technician.
4. Technician accepts/rejects; customer gets status update.
5. Technician records job stages as server-validated events.
6. Technician submits a versioned material proposal: item, quantity, unit, unit price, reason and evidence.
7. Customer approves/rejects the exact version and total.
8. Any price/quantity change creates a new proposal version and requires new approval.
9. Technician records actual purchase and receipt; admin reviews variance.
10. Job moves to admin review and closes only when required evidence/approvals are satisfied.

## Job lifecycle
`Requested → Triaged → Assigned → Accepted → EnRoute → Arrived → InProgress → Paused → InProgress → AwaitingCustomerApproval → WorkCompleted → AdminReview → Closed`

Alternative states: `Cancelled`, `NoAccess`, `RescheduleRequired`, `Disputed`. Server validates every transition. Each event records actor, server timestamp, client timestamp, device reference, correlation ID and optional location accuracy.

## Subscriptions
Before launch define exact labour coverage, fair-use limit, visit rules, included/excluded services, parts treatment, after-hours/emergency pricing, address limits, renewal, failed payment, cancellation, refund, tax and invoice rules. Avoid claiming “unlimited” unless contractually and operationally supported.

## Privacy and communication
Do not expose personal phone numbers. Use in-app chat or a verified masked-call/SMS provider with Bangladesh availability and legal review. Share precise address only when required for assigned service.

## Offline behaviour
Allow drafts and queued technician events/evidence offline. Customer approval, dispatch, payment confirmation and final closure require server confirmation. Display pending-sync states. Use idempotency keys and domain-specific conflict resolution; never blanket last-write-wins for money or workflow.

## Adaptive UI
Targets: Android phone/tablet, iPhone/iPad, macOS and Windows. Compact layouts use bottom navigation; medium layouts use navigation rail; expanded layouts use sidebar and master-detail. Support portrait, landscape, split view, resize, keyboard/mouse/touch, screen readers, text scaling and Bangla/English.

## Non-goals for MVP
Open marketplace, autonomous AI diagnosis, full ERP/accounting, microservices, guaranteed continuous GPS, automatic punitive fraud decisions.

## KPIs
Request-to-assignment time, acceptance rate, arrival punctuality, first-visit resolution, job duration by category, approval turnaround, material variance, disputes, renewal/churn, sync failures and satisfaction.
