# Setu Finance Functional Test Plan

Last updated: June 8, 2026

This test plan is written for QA, finance testers, and business reviewers. It describes expected functionality by area.

## 1. Smoke Tests

| Test | Expected Result |
| --- | --- |
| Open `/` | Portal landing loads. |
| Open `/dashboard` | Executive dashboard loads after login. |
| Open `/clients` | Clients workspace loads. |
| Open `/receivables` | Receivables workspace loads with tabs. |
| Open `/payables` | Payables workspace loads. |
| Open `/people` | People workspace loads with Onboard Employee above Employee Directory. |
| Open `/contracts` | Contracts archive loads with contract counts and search/filter controls. |
| Open `/referrals` | Referral Program admin workspace loads. |
| Open `/settings` | Settings loads with `Zelle Sync`, `Invoice Receipt`, `OTP`, and `Referrals` top tabs. |
| Open `/audit` | Audit loads with searchable register and top tabs. |
| Open `/refer` | Public referral form loads without login. |
| Open `/customer` | Clean customer landing loads without staff login, with Setu logo, access cues, and OTP identify card. |
| Open `/discover/clients` | Discover client profiles load with customer portal profile action available. |
| Open `/feedback` | Public feedback form loads without login. |

## 2. Contracts Archive

| Test | Expected Result |
| --- | --- |
| Open Contracts | Table shows Contract, Category, Signed with, Summary, Signed date, and actions. |
| Check client contract row | Signed with shows the client/customer name, for example Lohith Deshpande when that customer owns the contract. |
| Check employee contract row | Signed with shows employee name. |
| Check Summary column | Summary is short and scannable, not a long raw extracted text block. |
| Check Signed date | Parsed/entered signed date appears when captured; otherwise clear not-captured text appears. |
| Verify removed column | Internal storage/uploader column is not shown in the main table. |
| Search by signed-with name | Matching client/employee contract rows appear. |
| Search by contract type | Matching rows appear for NDA, offer letter, client contract, employee contract, etc. |
| Filter by category | Only selected category appears. |
| Click Quick peek | Modal opens and previews supported PDF/image/text through `/preview`. |
| Click Download | Raw file downloads through `/download`. |
| Verify S3-safe design | No public S3 URL is exposed in the browser; preview/download use Setu API routes. |

## 3. People

| Test | Expected Result |
| --- | --- |
| Open People | Onboard Employee appears above Employee Directory. |
| Directory before search | No employee list is shown before search. |
| Search employee by name/email/phone/department/title/region | Top 10 matching employees appear. |
| Open Employee 360 | Full routed employee page opens. |
| Upload employee contract | File is saved and appears in Employee 360 plus Contracts archive. |
| Record employee payment | Payment appears in employee 360 and Payables. |
| Generate payslip | Payslip record is created from matching employee payments. |
| Download payslip PDF | Authenticated PDF download works. |

## 4. Client Onboarding And Customer 360

| Test | Expected Result |
| --- | --- |
| Upload signed contract during onboarding | Parser pre-fills services, fee, installments, and dates where possible. |
| Save required client fields | Customer record is created with numeric customer ID. |
| Open customer 360 | Signup, contacts, address, services, contracts, invoices, payments, exceptions, and referrals are visible. |
| Click Customer portal profile in customer 360 | Read-only customer-entered profile data appears if the customer has submitted it; otherwise a not-started message appears. |
| Add later service enrollment | New service history is appended with date/time. |

## 4A. Customer Portal

| Test | Expected Result |
| --- | --- |
| Review `/customer` landing | Logo, access summary, privacy cue, and OTP card are readable without overlap or horizontal scroll. |
| Identify by valid customer ID | Response is `{ status: "otp_sent_if_match" }`; the email address is not shown. |
| Identify by invalid customer ID | Response is the same generic `{ status: "otp_sent_if_match" }`. |
| Verify valid OTP | Customer session opens and profile tabs are visible. |
| Verify wrong or expired OTP | Generic invalid/expired error appears and no session is created. |
| Save Personal tab | Section saves independently and completeness updates. |
| Save Professional, Online, Expertise tabs | Only whitelisted fields save for that section. |
| Add/remove Education row | Row is scoped to the logged-in customer and can be removed. |
| Upload PDF/DOC/DOCX resume | Document appears in the Documents tab and downloads through the controlled route. |
| Delete document | Document metadata and local file reference are removed for that customer. |
| Open My referrals | Referral lifecycle history appears with status and reward type only, never finance amounts. |
| IDOR attempt on document/profile APIs | A customer cannot read or delete another customer's profile, education rows, documents, or referrals. |
| Staff read from Finance Customer 360 | Staff-only profile panel loads by Finance customer ID. |
| Staff read from Discover client view | Staff-only profile panel loads by matching client email to Finance customer email. |

## 5. Receivables

| Test | Expected Result |
| --- | --- |
| Create invoice | Numeric invoice is created for selected customer/service. |
| Send invoice | Outbound email status is respected and invoice status updates. |
| Sync Zelle inbox | Relevant Zelle emails are parsed; nonmatching subjects are ignored. |
| Payments to confirm | Clear matches appear for human apply. |
| Apply transaction | Payment and invoice/customer ledger update once. |
| Send receipt | Receipt PDF is sent separately after apply. |
| Duplicate Zelle reference | Duplicate/replay-risk is blocked and not counted. |
| Manual secured payment | Verified non-Gmail funds can be recorded and applied with audit trail. |

## 6. Exceptions

| Test | Expected Result |
| --- | --- |
| Review exception | Details and raw extract access are available. |
| Assign to existing customer | Payment/customer relationship updates. |
| Accept valid exception | Non-duplicate payment can move forward/apply. |
| Reject/archive | Record moves to archived bucket and is excluded from totals. |
| Delete archived | Requires checkbox, `DELETE`, and reason; preserves audit history. |

## 7. Referrals

| Test | Expected Result |
| --- | --- |
| Submit `/refer` as employee | Employee ID searches employee DB only. |
| Submit `/refer` by email/phone | Employee and customer DB lookup can match. |
| New intake | Finance review is required before relationship/reward exists. |
| Approve referral | Relationship is established. |
| Qualify customer referrer | Reward becomes invoice discount. |
| Qualify employee referrer | Reward routes to Payables. |
| Reject duplicate/self-referral | Record is retained as rejected/duplicate history. |

## 8. Settings

| Test | Expected Result |
| --- | --- |
| Open Settings tabs | `Zelle Sync`, `Invoice Receipt`, `OTP`, and `Referrals` appear as top worksheet-style tabs. |
| Review Zelle Sync tab | One-line explanation states that the tab configures the Gmail inbox for Finance Receivables Zelle sync. |
| Review Invoice Receipt tab | One-line explanation states that the tab configures the outbound mailbox for invoices and PDF receipts. |
| Review OTP tab | One-line explanation states that the tab configures the outbound mailbox for one-time passcodes and verification emails. |
| Review Referrals tab | One-line explanation states that the tab configures referral program rules for new referral bonuses. |
| Check app-password copy | SMTP tabs label the secret as `Google app password, not Gmail password` and link to Google App Passwords. |
| Save sensitive email settings | Finance admin password is required again before saving. |
| Delete old settings | Each email settings tab requires its confirmation phrase before clearing saved portal settings. |

## 9. Audit

| Test | Expected Result |
| --- | --- |
| Open Audit tabs | `All activity`, `Security`, `Finance`, `Referrals`, and `Exceptions` appear as top worksheet-style tabs. |
| Search all audit activity | Search filters the register by actor, activity, customer/invoice context, referral code, request path, or status. |
| Switch Audit tabs | Each tab scopes the same searchable register to that audit source. |
| Check security rows | Security entries show safe metadata only and do not expose passwords, API-key values, OAuth tokens, raw IP addresses, or raw user-agent strings. |
| Check empty search | A clear no-results message appears when no audit entries match. |

## 10. Payables

| Test | Expected Result |
| --- | --- |
| View employee payment totals | Employee payment totals and regional distribution show. |
| View employee referral payouts | Employee referral payout ledger appears. |
| Record other paid expense | Paid expense appears in payables reporting. |
| Record other received income/refund | Received entry appears separately from paid expenses. |

## 11. AskSetu

| Test | Expected Result |
| --- | --- |
| Ask `help` | Supported answer areas are listed. |
| Ask `Show contracts signed with Lohith Deshpande` | Contract file, type, signed-with party, signed date, and compact summary are returned. |
| Ask `How many employees are active?` | Total/current/former employee counts are returned. |
| Ask `Summarize payables by region` | Employee payments, referral payouts, other paid, and other received totals are returned. |
| Ask customer name | Customer finance summary is returned. |
| Ask invoice number | Invoice status, amount, and due date are returned. |
| Ask payment reference | Payment status and amount are returned. |

## 12. Verification Commands

Run these before release:

```bash
npm run db:migrate
npm run build
node --check server/stateStore.js
node --check server/index.js
node --check src/lib/askSetu.js
```

Route smoke:

```bash
for path in / /customer /dashboard /clients /receivables /payables /people /contracts /referrals /settings /audit /refer /feedback /discover /discover/clients /media; do
  /usr/bin/curl -s -o /dev/null -w "%{http_code} %{url_effective}\n" "http://127.0.0.1:4173$path"
done
```
