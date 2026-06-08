# Operations Runbook

## Daily Operator Checks

- Open `/finance` and confirm the finance dashboard loads after login.
- Open `/referral` and confirm public referral intake is reachable without finance login.
- Open `/customer` and confirm the customer OTP identify screen loads.
- Open `/discover` and confirm inventory, clients, matches, source registry, daily refresh, review queue, and Media tracker load.
- Open `/media` and confirm a media writer can see only their own assignments and work history.
- Check recent auth audit events in Finance Audit using the Security tab and audit search.
- Check Discover review queue for open ingestion items.
- Check submitted Media assignments for admin publication/return decisions.
- Confirm Finance `Settings` has the expected `Zelle Sync`, `Invoice Receipt`, `OTP`, and `Referrals` tabs.
- Confirm email mode: sent through configured SMTP channels or logged locally as simulated.

## Deployment Smoke Tests

```bash
/usr/bin/curl -I http://127.0.0.1:4173/
/usr/bin/curl -I http://127.0.0.1:4173/finance
/usr/bin/curl -I http://127.0.0.1:4173/referral
/usr/bin/curl -I http://127.0.0.1:4173/customer
/usr/bin/curl -I http://127.0.0.1:4173/discover
/usr/bin/curl -I http://127.0.0.1:4173/media
/usr/bin/curl -s http://127.0.0.1:4173/api/auth/status
/usr/bin/curl -s http://127.0.0.1:4173/api/customer/auth/session
/usr/bin/curl -s http://127.0.0.1:4173/api/discover/auth/session
/usr/bin/curl -s http://127.0.0.1:4173/api/media/auth/session
```

Expected result: page routes return HTTP `200`, unauthenticated API checks return a JSON auth/session shape rather than a server error.

## Database Tasks

Run migrations:

```bash
npm run db:migrate
```

Seed or reseed Finance:

```bash
npm run db:seed
```

Set up Discover and Media:

```bash
npm run db:discover:setup
```

Full local setup:

```bash
npm run db:setup
```

## Discover Ingestion

Manual run:

```bash
npm run phase2:run
```

Scheduler:

```bash
npm run phase2:schedule
```

The runner calls `/api/discover/ingestion/run` and requires `PHASE2_RUN_TOKEN`.

## Finance To Discover Engagement Sync

Run:

```bash
npm run finance:sync
```

Requirements:

- `FINANCE_BASE_URL`
- `FINANCE_INTEGRATION_KEY`
- `INTEGRATION_API_KEY` set to the same Finance-side key

Discover stores only the engagement status and timestamp. Media inherits the same boundary and does not store Finance payment, invoice, balance, or amount fields.

## Finance Email Settings

Use Finance `Settings` for portal-managed email configuration:

- `Zelle Sync` stores the Google OAuth JSON, Gmail authorization token, sync schedule, and receivables mailbox identity for Zelle payment ingestion.
- `Invoice Receipt` stores the SMTP values used to send customer invoices and PDF receipts.
- `OTP` stores the SMTP values reserved for one-time passcodes and verification emails.
- `Referrals` stores referral program rules for new referral relationships.

Operator rules:

- Re-enter the finance admin password before saving or deleting email settings.
- Use a Google-generated app password for Gmail SMTP, not the user's normal Gmail or Workspace password.
- Type the tab-specific confirmation phrase before clearing saved settings.
- Do not commit OAuth JSON, Gmail tokens, SMTP passwords, or generated app passwords to Git.
- For AWS production, store these secrets in AWS Secrets Manager or SSM Parameter Store and mount them into the runtime with least-privilege access.

## Customer Portal

Customer login uses email OTP:

- Customers identify by Finance customer ID or on-file email.
- The identify response is intentionally generic for both matches and misses.
- OTP is always sent to the email on file for the resolved Finance customer.
- If local SMTP is not configured or rejects the message, the dev server logs the OTP for local verification only.
- Customer profile documents are stored under `CUSTOMER_DOCUMENT_STORAGE_DIR` or `server/storage/customer-documents` locally; production should use private S3 behind the same controlled download route.
- Finance Customer 360 and Discover Client Profiles expose a staff-only `Customer portal profile` button that reads profile/document metadata through `/api/customer/admin/profile`.

## Incident Response

| Symptom | First checks |
| --- | --- |
| App does not start | Confirm `.env`, `DATABASE_URL`, and port availability. |
| Finance login fails | Confirm `PORTAL_USERNAME`, `PORTAL_PASSWORD`, and `AUTH_SESSION_SECRET`. |
| Discover login fails | Confirm Discover seed/setup ran and `SESSION_SECRET` is set. |
| Media login fails | Confirm `npm run db:discover:setup` ran and `media_users` are seeded. |
| Discover APIs return Finance payloads | Confirm requests use `/api/discover/*`, not `/api/*`. |
| Media APIs return Finance auth errors | Confirm `server/unified.js` routes `/api/media/*` to Next before the Finance Express API. |
| Customer APIs return Finance auth errors | Confirm `server/unified.js` routes `/api/customer/*` to Next before the Finance Express API. |
| Customer OTP identify never verifies | Confirm OTP SMTP settings or check local dev logs for simulated OTP delivery. |
| Customer staff profile is missing | Confirm the Finance customer email matches the Discover client email or query by Finance customer ID from Customer 360. |
| Writer sees no assignment | Confirm the assignment is still assigned to that writer and was not reassigned. |
| Ingestion fails | Confirm `PHASE2_RUN_TOKEN`, outbound network, source registry, and optional `OPENAI_API_KEY`. |
| Gmail/Zelle sync fails | Confirm `Settings` > `Zelle Sync` is authorized for the expected Workspace mailbox and the OAuth callback URI matches Google Cloud. |
| Invoice/receipt email is simulated | Confirm `Settings` > `Invoice Receipt` has SMTP host, port, user, Google app password, and from address. |
| OTP email is simulated | Confirm `Settings` > `OTP` has SMTP host, port, user, Google app password, and from address. |
| Downloads fail | Confirm local storage path or S3 bucket permissions. |

## Backup And Restore

- Use RDS automated backups and point-in-time recovery.
- Export critical document storage from S3 with versioning enabled.
- Before destructive local reseeds, archive `server/storage` and take a database dump.

## Logging

- Application logs go to stdout/stderr.
- Production container logs should be captured in CloudWatch.
- Auth audit events are persisted in PostgreSQL with secret-safe request metadata.
