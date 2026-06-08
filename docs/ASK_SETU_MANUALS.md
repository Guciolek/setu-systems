# AskSetu Portal Manuals

AskSetu is a read-only guidance layer across the Setu Systems product suite. It is intended to answer user education and functionality questions, explain where work belongs, and describe portal boundaries without changing records.

## Coverage

| Portal | AskSetu Coverage |
| --- | --- |
| setu finance | Finance overview, Customer 360, receivables, Zelle/Gmail sync, SMTP app-password guidance, invoice receipts, referral finance controls, settings, and audit. |
| setu discover | Opportunity inventory, clients, Match & Send, finance gating, source registry, daily refresh, review queue, media handoff, and profile-building evidence education. |
| setu customer | OTP login, self-managed profile tabs, education, online presence, documents, referrals, and staff read-only visibility in Customer 360/profile-build views. |
| setu media | Writer assignments, briefs, EB-1A-style criteria context, work logs, drafts, submission flow, history, and writer access boundaries. |
| setu referral | No-login referral intake, referrer identity, manual review, services, client details, duplicate handling, and reward qualification. |
| setu support | IT tickets, Report issue intake, controlled AIOps guardrails, KB answers, PR review gates, data-remediation approval gates, cloud cost, system health, and audit. |

## Behavior

- AskSetu is read-only. It does not submit forms, approve referrals, change settings, send emails, or edit records.
- Finance AskSetu still answers live portal-state questions, such as pending payments, due invoices, customer summaries, contracts, employees, Gmail sync status, and outbound email status.
- When Finance cannot answer from live state, it falls back to the shared manual corpus.
- Discover, Customer, Media, Referral, and Support use the shared manual widget for education and workflow explanations.
- Guidance avoids outcome guarantees. Profile Build explanations describe evidence organization and operational support, not guaranteed immigration results or attorney replacement.

## Maintenance

The shared manual source is `src/lib/askSetuManuals.ts`.

When a new portal feature ships:

1. Add or update the relevant portal topic.
2. Include simple user-language keywords users are likely to type.
3. Keep the answer operational and concise.
4. Update this document if the functional coverage changes materially.
