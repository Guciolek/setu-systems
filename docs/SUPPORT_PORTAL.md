# Setu Support Portal

Setu Support adds an admin IT support and controlled AIOps portal to the Setu Systems product suite.

## Route

- Admin console: `/support`
- Staff auth API: `/api/support/auth/login`, `/api/support/auth/logout`, `/api/support/auth/session`
- Ticket intake API: `POST /api/support/tickets`
- Ticket status API: `GET /api/support/tickets/:number/status`
- Admin state API: `GET /api/support/admin/state`

## Current Implementation

- Uses the lean topology from the support design brief: additive Postgres tables plus an app-level queue/admin console.
- Adds seeded support tickets, reasoning events, KB articles, known errors, problem records, PR links, remediation proposals, and metric snapshots.
- Adds a shared `Report issue` button across Finance, Referral, Discover, Customer, Media, and Support.
- Adds an immediate on-screen ticket number after submission.
- Adds a Setu-branded support admin console with overview, ticket queue/detail, cloud cost, system health, knowledge, and audit tabs.
- Reuses the existing team/admin session for support admin access.

## Guardrails

- AskSetu and the support pipeline are read-only from the user side.
- AI may classify, retrieve guidance, summarize evidence, and propose next steps.
- AI does not merge PRs, mutate production data, grant access, change settings, or approve remediations.
- Data remediation remains human-gated and auditable.
- Reported text is redacted for obvious emails, secrets, tokens, API keys, and sensitive IDs before storage.

## AWS Production Path

The console includes placeholders for the managed AWS target:

- SQS FIFO for durable queueing and priority lanes.
- Step Functions for deterministic state orchestration and human approval task tokens.
- Lambda or ECS tasks for ingest, classify, enrich, route, communicate, and close states.
- Amazon Bedrock or an equivalent guarded LLM service for scoped reasoning states.
- GitHub App with PR-branch permissions only, no merge authority.
- CloudWatch, X-Ray, RDS Performance Insights, Cost Explorer, CUR, S3, Athena, and cost-allocation tags for health and cost data.
- SES for optional ticket confirmation and status updates.

## Data Tables

- `support_ticket`
- `support_ticket_context`
- `support_ticket_event`
- `support_ticket_message`
- `support_pr_link`
- `support_remediation`
- `support_kb_article`
- `support_known_error`
- `support_problem`
- `support_metric_snapshot`

## Acceptance Checks

- `/support` renders and asks unauthenticated users to sign in.
- Support admin login opens the ticket console.
- `/api/support/tickets` creates a ticket and returns `ticket_number`.
- `/api/support/tickets/:number/status` returns lightweight status.
- Finance, Discover, Customer, Media, Referral, and Support display the shared Report issue button.
- Support admin can see seeded PR/remediation examples and guardrail messaging.
