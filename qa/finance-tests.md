# Finance (SF-*) — Executed Cases

Repo @ e20bb35 · Local · simulated email (SMTP unconfigured) · DB asserts via `docker exec setu-postgres psql`.
Baseline snapshot: `qa/snapshots/baseline.sql` (restored after suite).

| ID | Category | Title | Result | Evidence / Note | BugRef |
| --- | --- | --- | --- | --- | --- |
| SF-AUTH-1..5 | A | Unauth GET state / POST invoices/customers/payments/admin → 401 | PASS | all 401 | |
| SF-AUTH-6..8 | A/N | Login empty body / no password / empty password → 401 | PASS | | |
| SF-AUTH-INT | A | engagement-status no key / wrong key → 401 `{"error":"unauthorized"}` | PASS | header X-Api-Key enforced | |
| SF-ONB-P1..P2 | N | Contract preview no content / empty base64 → 400 graceful | PASS | requires auth (not public) | |
| SF-ONB-P3..P5 | E/S | Preview non-PDF / corrupt bytes / `<script>` filename → 400 "Invalid PDF structure", no crash, no reflection | PASS | parser degrades gracefully | |
| SF-ONB-P6 | N | Preview invalid .docx → 400 leaks raw jszip error | FAIL | "Can't find end of central directory…" | #3 |
| SF-INV-NEG | N/D | Create invoice amount=-500 → 200, stored base_amount -500 | FAIL | no amount validation | #1 |
| SF-INV-NAN | N/D | Create invoice amount="not-a-number" → 200, silent $0 | FAIL | | #1 |
| SF-INV-DISC150 | N/D | discountPct=150 accepted | FAIL | | #2 |
| SF-INV-DISCNEG | N/D | discountPct=-50 → zelle 1500 vs base 1000 (overcharge) | FAIL | money mis-calc | #2 |
| SF-INV-BADDATE | N/S | Invalid dueDate → 400 raw Postgres error; row NOT written (atomic) | FAIL(leak)/PASS(atomic) | | #3 |
| SF-INV-SENDNOW-NOEMAIL | N | sendNow=true, no email → 400 "email required", no write | PASS | | |
| SF-INV-3 (send no email) | N | Send draft for customer w/o email → 400 "no deliverable email", stays draft | PASS | flagship case handled | |
| SF-INV-SEND-HAPPY | H | Send draft (valid email) | BLOCKED | SMTP unconfigured → 400 "Email is not configured"; no sim/log mode for Finance | |
| SF-PAY-MANUAL-NEG/ZERO/NOCUST/BADROUTE | N | Manual payment neg/zero/no-customer/bad-route → 400 | PASS | well validated (stateStore.js:6126) | |
| SF-PAY-6 (dedup) | D | Duplicate Zelle source_message_id | PASS (by inspection) | unique partial index `payments_source_message_id_idx`; seed has kind=duplicate exception; confirm-all has dup→exception logic | |
| SF-EXC-NOACTION/NOCUST/NOEXC | N | Exception resolve missing action/customer/bad id → 400 graceful | PASS | | |
| SF-CUS-REQ | N | Onboarding missing firstName/email/services → 400 | PASS | | |
| SF-CUS-EMAILFMT | N | Onboarding email "not-an-email" → 200 accepted | FAIL | email format not validated | #4 |
| SF-CUS-INJ | S | SQL `");DROP TABLE invoices;--` + `<script>` in name → stored verbatim, tables intact | PASS | parameterized; SQL-safe | |
| SF-CUS-HAPPY | H | Clean onboarding → customer 100021 created | PASS | | |
| SF-CUS-DUPEMAIL | D | Re-onboard same email → 400 "already exists" | PASS | | |
| SF-EMP-REQ | N | Employee create empty form → 400 required-fields | PASS | | |
| SF-AUD-1 | D | auth_audit_events: hashed ip/ua, no raw secrets (metadata scan 0 hits) | PASS | safe audit | |

## Not yet covered / blocked (Finance)
- Invoice send / send-all / resend **happy** paths, receipt PDF content — BLOCKED (no SMTP; Finance has no simulated-email fallback).
- Payslip PDF generate+download content; refunds/operating-expenses deep edges — partial.
- Referral review (Finance side) — deferred to Referral suite (uses referral_* tables; queue empty in seed).
- AskSetu read-only assertion — no Finance API found (likely UI/Discover); not tested.
