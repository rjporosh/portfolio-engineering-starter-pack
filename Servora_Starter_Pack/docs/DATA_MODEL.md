# Initial Domain Model

User, CustomerProfile, TechnicianProfile, ServiceAddress, Plan, Subscription, ServiceRequest, Job, JobEvent, MaterialProposal, MaterialProposalLine, MaterialApproval, Evidence, Invoice, InvoiceLine, Payment, Notification, AuditRecord.

Invariants:
- One active assigned technician per job unless team assignment is explicitly designed.
- Technician can act only on assigned job.
- Customer can approve only own job's current proposal version.
- Approved proposal is immutable; edits create a new version.
- Payment amount/currency must match invoice before settlement.
- Closed job is not edited; correction is a separately audited event.
- Sensitive transitions record actor and server timestamp.
