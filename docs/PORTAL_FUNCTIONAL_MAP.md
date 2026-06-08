# Portal Functional Map

## setu systems

Route: `/`

The Setu Systems landing page presents the live product family and links to the active portals. It is intentionally simple and operational, not a marketing splash page.

## setu finance

Route: `/finance`

Core functions:

- Contract-first customer onboarding.
- Customer register and 360 views.
- Draft invoices and billing schedule.
- Payment confirmation and exception resolution.
- Gmail/Zelle sync.
- Receipt PDFs.
- Employee records, employee payments, contracts, and payslips.
- Operating expenses, refunds, and payables.
- Contract archive and downloads.
- Referral review and rewards.
- Feedback intake.
- Auth/security audit logs.
- AskSetu read-only operational assistant.

## setu referral

Route: `/referral`

Core functions:

- No-login public referral intake.
- Referrer gateway links.
- Existing customer or team-member identification.
- Prospect service selection.
- Finance-side review before reward routing.
- Relationship and reward history inside Finance.

## setu discover

Route: `/discover`

Core functions:

- Opportunity inventory.
- Client records and evidence criteria coverage.
- Hybrid matching with transparent score evidence.
- Email push and email log.
- Source registry.
- Daily source refresh.
- Review queue for low-confidence or changed opportunities.
- Finance engagement status gating.
- Media tracker for client-to-writer article assignments.
- Publisher/live-link capture and client media panel.

## setu customer

Route: `/customer`

Core functions:

- Customer identification by Finance customer ID or on-file email.
- Email one-time-password login using a customer-specific session.
- Self-managed profile tabs for personal, professional, education, online presence, documents, expertise, and referral history.
- Resume/CV upload with private storage and controlled download through customer-session routes.
- Read-only referral lifecycle history for the logged-in customer with no finance amounts.
- Staff read-only comprehensive profile view from Finance Customer 360 and Discover/Profile Build client views.
- Strict tenant isolation: customer reads and writes derive the customer ID from the server-side customer session.

## setu media

Route: `/media`

Core functions:

- Dedicated media-writer login surface.
- Writer-specific assignment list.
- Article brief, EB-1A criterion, due date, and status tracking.
- Start, save work, and submit workflow.
- Work-log history for notes, drafts, and submissions.
- Completed assignment history.
- Server-side writer ownership enforcement.

## setu support

Route: `/support`

Core functions:

- Admin IT support console for every Setu portal.
- Shared Report issue intake button for Finance, Discover, Customer, Media, Referral, and Support.
- Ticket queue with status, type, priority, portal, SLA, and search filters.
- Ticket detail with user report, AI reasoning trail, messages, linked PRs, and remediation proposals.
- Human-gated code path: AI may draft a PR, but never merges it.
- Human-gated data path: diagnostics are read-only until an admin approves a remediation.
- Knowledge base, known-errors, and problem-record views.
- Cloud cost dashboard designed for Cost Explorer/CUR integration.
- System health dashboard designed for CloudWatch, X-Ray, queue, deploy, and latency telemetry.
- Audit trail for AI, system, and admin events.

## Planned Portals

Reserved system identities will be added here when future Setu portals are designed.
