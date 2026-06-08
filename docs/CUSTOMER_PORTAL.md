# Setu Customer Portal

## Purpose

`setu customer` is the customer-facing portal at `/customer`. It lets a customer identify with their Finance customer ID or on-file email, verify by email OTP, maintain their own profile, upload resume/CV documents, and review referral lifecycle history.

## Routes

| Route | Purpose |
| --- | --- |
| `/customer` | Clean customer landing, OTP identify/verify flow, and authenticated profile workspace. |
| `/api/customer/auth/identify` | Enumeration-safe identify and OTP send. |
| `/api/customer/auth/verify` | OTP verification and customer session creation. |
| `/api/customer/auth/session` | Current customer session and CSRF token. |
| `/api/customer/auth/logout` | Revoke customer session. |
| `/api/customer/profile` | Session-scoped profile read. |
| `/api/customer/profile/:section` | Session-scoped tab save. |
| `/api/customer/profile/education` | Session-scoped additional education add. |
| `/api/customer/profile/education/:id` | Session-scoped additional education delete. |
| `/api/customer/documents` | Session-scoped document list/upload. |
| `/api/customer/documents/:id/download` | Ownership-checked document download. |
| `/api/customer/documents/:id` | Ownership-checked document delete. |
| `/api/customer/referrals` | Session-scoped referral lifecycle history. |
| `/api/customer/admin/profile` | Staff-only read view for Finance Customer 360 and Discover/Profile Build. |
| `/api/finance/customer-identity` | Token-protected identity/email provider for server-to-server use. |

## Data Ownership

Finance owns customer identity, customer code, and on-file emails. Customer portal tables own only:

- OTP login codes.
- Customer sessions.
- Self-entered profile details.
- Additional education rows.
- Customer document metadata and storage references.
- Customer profile audit rows.

The Customer portal never stores or displays invoice amounts, balances, payment amounts, payment memos, or finance ledgers.

## Authentication

1. Customer submits customer ID or on-file email.
2. Server resolves exactly one Finance customer.
3. Server sends a 6-digit OTP to the email already on file.
4. Browser receives only `{ status: "otp_sent_if_match" }`.
5. Customer verifies OTP.
6. Server creates a revocable `customer_session` and returns a CSRF token.
7. Mutations require the customer session cookie and `x-customer-csrf`.

If SMTP is not configured locally, the dev server logs the OTP for local testing. Production must configure the OTP SMTP channel in Finance `Settings`.

## Landing UX

The unauthenticated `/customer` page is designed as a simple passwordless entry surface:

- Setu logo and `setu customer` portal label remain the first visual signal.
- Short access goal explains customer ID/email lookup and email OTP without exposing account details.
- Three compact cues show the flow: identify, verify, manage.
- The login card stays focused on the selected identifier method and primary action.
- The page must render without horizontal overflow on desktop, tablet, and mobile.

## Staff Views

Finance Customer 360 has a secondary `Customer portal profile` button. Discover/Profile Build client rows and the Match & Send selected-client banner have the same action.

These staff views:

- Are read-only.
- Resolve by Finance customer ID or matching on-file email.
- Show customer-entered profile, education, expertise, links, and document metadata.
- Do not allow staff to edit customer-entered profile data from staff portals.
- Do not expose customer-session routes or customer-owned document downloads.

## Local Verification

```bash
npm run db:migrate
npm run build
npm run dev
```

Route smoke:

```bash
for path in / /customer /finance /discover /discover/clients /media /referral /feedback; do
  /usr/bin/curl -s -o /dev/null -w "%{http_code} %{url_effective}\n" "http://127.0.0.1:4173$path"
done
```

Customer identify should return the same JSON for both valid and invalid identifiers:

```bash
/usr/bin/curl -s -H 'Content-Type: application/json' \
  -d '{"method":"customer_id","value":"100002"}' \
  http://127.0.0.1:4173/api/customer/auth/identify
```

Expected:

```json
{"status":"otp_sent_if_match"}
```
