# Setu Systems — QA Test Plan

- **Repo:** `dlk710/setu-systems` @ `e20bb35` ("Add Setu Media portal"), branch under test: `main`
- **Harness branch:** `qa/testing` (all artifacts under `qa/`; app source never edited)
- **Environment:** Local only — `http://127.0.0.1:4173`, Postgres in Docker `setu-postgres` (`postgres://setu:setu_dev@127.0.0.1:54322/setu_portal`)
- **DB access for assertions:** `docker exec setu-postgres psql -U setu -d setu_portal -c "<sql>"` (no host `psql`)
- **Author:** QA agent. **Status:** Draft for approval (Phase 1).

---

## 1. Smoke test (Phase 0) — RESULT: PASS

| Check | Result |
| --- | --- |
| `/`, `/finance`, `/referral`, `/discover`, `/media` load | 200 ✓ |
| Unknown route `/nonexistent-xyz` | 404 ✓ |
| `GET /api/auth/status` (Finance) | JSON `{authenticated:false,...}` ✓ |
| `GET /api/discover/auth/session` | JSON `{user:null}` ✓ |
| `GET /api/media/auth/session` | JSON `{user:null}` ✓ |
| Finance login `admin` / `setu-local-demo` | 200, cookie `setu_portal_session` ✓ |
| Finance login wrong password | 401 ✓ |
| Discover login `admin@discover.local` / `discover123` | 200, cookie `discover_session` ✓ |
| Discover login `teammate@discover.local` / `discover123` | 200 ✓ |
| Media login `writer1@media.local` / `media123` | 200, cookie `media_session` ✓ |
| 58 DB tables present; seed counts non-empty | ✓ |

Seed snapshot: customers=13, invoices=22, payments=9, employees=5, discover clients=2, sources=45, media_users=2, media_assignments=5, **referral_submissions=0**, **review_items=0** (the last two are empty — referral-intake and review-queue cases will generate their own data).

---

## 2. Environment guardrails & known setup notes

- **`.env` has `GMAIL_AUTO_SYNC_ENABLED=true`** — the brief wants integrations stubbed. Gmail OAuth creds are not present locally, so auto-sync should no-op/error rather than hit Google, but **before destructive payment suites I will flip this to `false`** (test-side env only) to avoid background mutation of payment state. Not a product bug; a harness guardrail.
- SMTP unset → email is "simulated/logged" mode (per runbook). We assert queue/log/status behavior, not real delivery.
- `OPENAI_API_KEY` empty → AskSetu / LLM extraction paths run in stub/disabled mode. Tests that strictly need a real key are marked **BLOCKED**.
- `PHASE2_RUN_TOKEN=replace-this-local-phase2-token` is set → ingestion run endpoint testable with token; live crawl avoided (use stub/sample, not network).
- DB reset for isolation: `npm run db:reset` (force reseed) exists; destructive suites snapshot first via `pg_dump` inside the container.

---

## 3. Inventory under test (from code, not assumption)

### Portals / auth surfaces (3 independent)
| Portal | UI route | Login API | Cookie | Session table | Roles |
| --- | --- | --- | --- | --- | --- |
| Finance | `/finance` | `POST /api/auth/login` `{username,password}` | `setu_portal_session` (HMAC signed) | none (stateless cookie) | single admin |
| Referral | `/referral` (+ legacy `/refer`, `/r/:code`, `/referral-gateway/:code`) | none (public) | — | — | public |
| Discover | `/discover` | `POST /api/discover/auth/login` `{email,password}` | `discover_session` | `sessions` | `admin`, `team` |
| Media | `/media` | `POST /api/media/auth/login` `{email,password}` | `media_session` | `media_sessions` | `media` only |
| Discover Media admin | `/discover/media` | (Discover admin session) | `discover_session` | `sessions` | `admin` |

### API surface (public URLs)
**Finance Express `/api/*`** (auth = signed `setu_portal_session` unless noted public):
- Auth: `GET /api/auth/status` (pub), `POST /api/auth/login` (pub), `POST /api/auth/logout`
- State: `GET /api/state`
- Customers/onboarding: `POST /api/customers`, `POST /api/contracts/preview` (pub), `GET /api/contracts/:id/download|preview`, `GET /api/business-contracts/:id/download|preview`, `POST /api/admin/employees/:id/contracts`
- Invoices: `POST /api/invoices`, `POST /api/invoices/:id/send`, `POST /api/invoices/send-all`
- Payments: `POST /api/payments/manual`, `POST /api/payments/:id/confirm`, `POST /api/payments/confirm-all`, `POST /api/payments/:id/send-receipt`
- Exceptions: `POST /api/exceptions/:id/resolve`, `POST /api/exceptions/:id/delete-archived`
- People/payables: `POST /api/admin/employees`, `POST /api/admin/employee-payments`, `POST /api/admin/employee-payslips`, `GET /api/admin/employee-payslips/:id/download`, `POST /api/admin/other-expenses`
- Referral (public): `GET /api/public/referral-program`, `POST /api/public/referral/resolve` (rate-limited), `POST /api/public/referral` (rate-limited), `POST /api/public/referrals`
- Referral review (admin): `POST /api/admin/referral-intake/:id/resolve-identity|review|qualify`, `POST /api/admin/referral-submissions/:id/convert|dismiss`, `POST /api/admin/referral-rewards/:id/apply`, `POST /api/admin/referral-program`
- Feedback: `POST /api/public/feedback` (pub), `POST /api/admin/feedback/:id/review|archive`, `GET /api/admin/feedback/:id/attachments/:aid`
- Integration: `GET /api/integration/engagement-status` (header `X-Api-Key`)
- Gmail: `POST /api/gmail/sync`, `POST /api/admin/gmail-sync`

**Discover `/api/discover/*`** (auth = `requireUser` unless noted):
- Auth: `POST /api/discover/auth/login` (pub), `POST .../logout`, `GET .../session` (opt)
- Events: `GET/POST /api/discover/events`, `PUT/DELETE /api/discover/events/:id`
- Clients: `GET/POST /api/discover/clients`, `PUT/DELETE /api/discover/clients/:id`
- Matches: `GET /api/discover/matches?clientId=`
- Review: `PUT /api/discover/review-items/:id`
- Sources: `GET/POST /api/discover/sources`, `PUT /api/discover/sources/:id`
- Ingestion: `POST /api/discover/ingestion/run` (token or user), `GET /api/discover/ingestion/runs`
- Email: `POST /api/discover/email/send`
- State: `GET /api/discover/state`
- Engagement webhook: `POST /api/discover/webhooks/finance/engagement` (HMAC `x-signature`)
- Media admin: `GET/POST /api/discover/media/assignments`, `GET/PATCH /api/discover/media/assignments/:id`, `POST .../:id/{publish,close,incomplete-close,return,reassign,reopen}`, `GET /api/discover/media/clients/:clientId/assignments`, `GET /api/discover/media/writers`

**Media `/api/media/*`** (auth = `requireMediaUser`):
- Auth: `POST /api/media/auth/login` (pub), `POST .../logout`, `GET .../session` (opt)
- Assignments: `GET /api/media/assignments?status=`, `GET /api/media/assignments/:id` (writer-ownership checked)
- Workflow: `POST /api/media/assignments/:id/{start,work,submit}` (writer-ownership checked)

### Media assignment lifecycle (enforced in `src/lib/mediaRepository.ts`)
```
assigned → active → submitted → published → closed
   └────────┴──────────┴──────────────────────→ incomplete_closed
submitted → active (admin return)
closed | incomplete_closed → active (admin reopen)
```
Terminal `closed`/`incomplete_closed` are read-only until reopened. Every transition writes `media_assignment_events`.

### Data-boundary note (verify, don't assume)
- Discover `events` carry `fee_amount`/`fee_currency`/`fee_purpose` — these are **opportunity application/entry fees**, by-design Discover data, NOT Finance invoice/payment amounts. The boundary rule under test is that **no Finance invoice/payment/balance/memo** values appear in Discover or Media UI or JSON. We assert against Finance ledger values, not against opportunity fees.

---

## 4. Coverage targets

| Area | Target |
| --- | --- |
| Page routes (5 + legacy referral) | 100% load + 404 handling |
| API endpoints (~70) | ≥1 positive + ≥1 negative each; 100% have an authz/IDOR probe |
| Auth surfaces (3) | Full cross-surface isolation matrix (3×3) via direct API |
| State transitions (media lifecycle, invoice, payment, exception, referral intake) | Every legal transition + ≥1 illegal-transition block each |
| Data-boundary | Every Discover + Media screen/JSON crawled for Finance amounts |
| Injection | SQL metachars + `<script>` in every text input / query param |
| DB integrity | Every create/edit/delete asserted in DB; audit/event rows checked |

Severity labels: S1 critical / S2 major / S3 minor / S4 trivial (Part E). Bug filing via `gh` to `dlk710/setu-systems` (Part I).

---

## 5. Per-portal test catalogs

Test ID format `<PORTAL>-<AREA>-<n>`; full executable cases (Steps/Expected/Actual/Result/Evidence/BugRef) live in `qa/<portal>-tests.md`. Below is the catalog with categories: H=happy, N=negative/validation, E=edge/boundary, L=lifecycle/state, A=authz, D=data-integrity, X=cross-portal/boundary, U=ui/ux, R=resilience, S=security.

### F0 — Setu Systems landing (`SS-*`)
- SS-NAV-1 (H) tiles render and route to `/finance`,`/referral`,`/discover`,`/media`
- SS-NAV-2 (N) unknown route → 404 handled
- SS-NAV-3 (E) legacy referral routes `/refer`, `/refer/:code`, `/r/:code`, `/referral-gateway/:code` canonicalize to referral portal
- SS-UI-4 (U) brand wordmark/`setu-favicon.svg` present; no horizontal overflow at mobile width
- SS-SEC-5 (S) security headers present (`X-Content-Type-Options`, `Referrer-Policy`, `Permissions-Policy`); `x-powered-by` absent

### F1 — Finance (`SF-*`)
**Onboarding & contracts** (deep example)
- SF-ONB-1 (H) upload signed contract → parser prefills services/fee/installments/start-date → override a field → save → customer + contract row + draft invoices created (assert UI + DB `customers`, `customer_contracts`, `invoices`)
- SF-ONB-2..9 (N/E) non-PDF, 0-byte, oversized (>18MB cap), corrupt, password-protected file; garbled/missing parser fields (degrade, no crash); fee = 0 / negative / non-numeric; installments = 0 / huge; start-date past / far-future / invalid
- SF-ONB-10 (E) unicode names, `<script>`, SQL metachars in every field
- SF-ONB-11 (N) save with required fields blank → blocking error, no DB write
- SF-ONB-12 (L) double-click save → no duplicate customer (idempotency); refresh mid-flow
- SF-ONB-13 (D) duplicate customer detection
**Customer register & 360**
- SF-CUS-1..4 (H/E) search by name / email / phone-last4 — exact, partial, none, special chars
- SF-CUS-5 (H) 360 shows contract link, parsed fields, invoices, payments, referrals
- SF-CUS-6 (N) deep-link to non-existent customer → graceful
**Invoices**
- SF-INV-1 (H) create draft → DB row `status=draft`
- SF-INV-2 (H/L) send invoice (SMTP stubbed) → queue/status, email log
- SF-INV-3 (N) **send invoice to customer with no email → blocked, no send, no bad DB write**
- SF-INV-4 (H) send-all; SF-INV-5 (L) resend idempotent; SF-INV-6 (D) amounts/references correct
**Payments** (Gmail/Zelle stubbed)
- SF-PAY-1 (H) feed sample confirmation payload → matched → "Payments to confirm"; unmatched → Exceptions
- SF-PAY-2 (H/L) confirm a payment → completed/applied (DB `payments.match_status`/`review_status`)
- SF-PAY-3 (H) manual payment entry; SF-PAY-4 (H) confirm-all
- SF-PAY-5 (E) over/underpayment; SF-PAY-6 (D) **duplicate Zelle `source_message_id` deduped** (unique index); SF-PAY-7 (N) unknown sender; SF-PAY-8 (E) amount/format edge cases
**Exceptions**
- SF-EXC-1 (H/L) assign to customer → moves to Payments to confirm; SF-EXC-2 (D) resolution history keeps action+actor+timestamp; SF-EXC-3 (H) reassign; SF-EXC-4 (N) resolve with no customer → blocked; SF-EXC-5 (L) delete-archived requires `understood`+confirmation text
**Receipts**
- SF-RCT-1 (H) apply transaction → send/resend PDF receipt; SF-RCT-2 (D) receipt fields correct; SF-RCT-3 (L) resend idempotent
**Payables / people / payslips / refunds / operating expenses**
- SF-PEO-1..n (H/N/E) create/edit/list employees, employee-payments, payslip generation+download, other-expenses; negative amounts; currency/region; payslip PDF content
**Referral review (Finance side)**
- SF-REF-1 (H/L) referral queue from portal appears; approve/reject; SF-REF-2 (L) reward routes (invoice discount vs cash) only after approval; SF-REF-3 (D) **never a direct customer credit — must go through `referral_bonus`/reward ledger**; SF-REF-4 (A) resolve-identity links to customer/employee
**Audit & AskSetu**
- SF-AUD-1 (D) sensitive actions write `auth_audit_events` with safe metadata (no password/token/raw IP/UA)
- SF-ASK-1 (S) AskSetu (LLM stubbed) is read-only — cannot mutate data; refuses/handles out-of-scope (BLOCKED if needs real key)

### F2 — Referral (`SR-*`)
- SR-INT-1 (H) no-login intake loads
- SR-ID-2 (H) identify by email/phone → searches customer AND employee DBs; SR-ID-3 (H) by employee ID → employee DB only
- SR-ID-4 (S) consent-before-reveal: no identity shown pre-consent; no account enumeration
- SR-SVC-5 (H) service multi-select drives reward estimate; "I don't know" mutually exclusive → TBD
- SR-DUP-6 (N) duplicate client **email** blocked; SR-DUP-7 (N) duplicate client **phone** blocked (test separately); SR-DUP-8 (E) name collision does NOT block
- SR-SELF-9 (N) self-referral blocked
- SR-VAL-10 (N) required fields (client contact, relationship, agreement) enforced
- SR-RATE-11 (S) rate limiting (20/hr per IP) works → 429
- SR-CODE-12 (D) submit returns unique `REF-`/`ref_code`; SR-IDEM-13 (L) refresh/double-submit no double-create
- SR-ALT-14 (H) self-declared path: unmatched user submits own+client → identity-pending, reward TBD, same field set
- SR-GATE-15 (X) human-review gate: portal submission cannot auto-pay; nothing established until Finance approves

### F3 — Discover (`SD-*`)
- SD-AUTH-1 (A) admin vs teammate (`team`) role differences enforced
- SD-INV-2 (H/E) opportunity inventory list/filter/paginate; empty inventory; very large result set
- SD-CLI-3 (H) client records + evidence-criteria coverage; SD-MAT-4 (H) hybrid matching shows score evidence/breakdown
- SD-REV-5 (L) review queue for low-confidence/changed items; approve→creates event; reject→archives
- SD-SRC-6 (H/N) source registry CRUD; malformed source; duplicate
- SD-ING-7 (H) `phase2:run` / `POST .../ingestion/run` one pass against stub (no live crawl); token auth
- SD-EML-8 (H/L) email push + email log (SMTP stubbed); SD-GATE-9 (X) engagement status gating from Finance (status-only)
- SD-CON-10 (R) concurrent review actions; SD-IDOR-11 (A) PUT/DELETE events/clients/sources/review-items authz (admin vs team vs logged-out)

### F4 — Media (`SM-*`) — newest, test hard
- SM-AUTH-1 (A) writer sees only own assignments; **writer B cannot fetch writer A's assignment by id/API** (horizontal access → expect 404)
- SM-AUTH-2 (A) writer cannot reach Discover-admin or Finance routes
- SM-ASG-3 (H) admin assign client+title+criterion+writer+due → tracker `assigned`; multiple articles per client
- SM-EDIT-4 (L) admin edit title/criterion/brief/due while assigned/active/submitted; each edit writes `edited` event w/ diff
- SM-RE-5 (L) reassign writer: new writer gains access, old loses it, work-log retained; `reassigned` event
- SM-LCK-6 (N) editing locked fields after `published` (only link editable); illegal edits blocked
- SM-WF-7 (L) writer Start (assigned→active), Save work (work-log persists), Submit (active→submitted); writer cannot publish / set live link
- SM-PUB-8 (L) admin records publisher + `published_url` → `published`; link saved to Discover client media panel
- SM-CLS-9 (L) close / incomplete-close / reopen transitions; illegal transitions blocked
- SM-PRIV-10 (X/S) writer view exposes only client name/brief/criterion/timeline — **no finance amounts** in Media UI or API JSON

---

## 6. Cross-portal, data-boundary & security suite (`XP-*`) — highest value

- XP-LEAK-1 (S1 risk) crawl every Discover + Media screen and **JSON API response**; assert no invoice/payment amounts, balances, memos, raw transaction detail (Finance ledger values, not opportunity fees)
- XP-ISO-2 (A) auth-surface isolation matrix (direct API): Discover `discover_session` cannot call Finance `/api/*`; Media `media_session` cannot call Discover-admin or Finance; logged-out cannot call any `/api/*` mutation
- XP-IDOR-3 (A) every `:id`/`:code` route tried with another user's/tenant's id → expect 403/404
- XP-INJ-4 (S) SQL metachars + `<script>` in every text input and query param → parameterized handling, output encoding, no SQL error leakage, no reflected XSS
- XP-FLOW-5 (X) referral submitted → Finance review → approve → reward routes correctly; Discover engagement gate reads Finance status only; Media assignment references a real Discover client
- XP-AUD-6 (D) sensitive actions across portals write safe audit/event rows (no passwords/tokens/raw IP-UA)

## 7. Resilience & concurrency (`RZ-*`) — Phase 4
- RZ-DB-1 (R) DB down → graceful 5xx with no stack/secret leak (test against a throwaway, then restore)
- RZ-INT-2 (R) integration (SMTP/Gmail/OpenAI) down/stubbed → queue/status/error handled
- RZ-CON-3 (R) concurrent edits: two admins edit same media assignment / same customer → last-write or conflict, no corruption
- RZ-PART-4 (R) partial failure rolls back (atomicity) — e.g., invoice create where email send fails

---

## 8. Automation approach

- **E2E:** Playwright (already a devDependency, v1.60) under `qa/e2e/<portal>/`, one project per auth surface with stored login state.
- **API/authz/IDOR/boundary:** Node scripts / curl under `qa/api/` hitting `/api/*` directly (only way to test missing-authz and JSON payload leakage).
- **DB assertions:** `docker exec setu-postgres psql ...` under `qa/api/` helpers.
- **Integration seams:** SMTP/Gmail/OpenAI/S3 stubbed via env; assert queue/status/error, not real calls.
- **Determinism:** snapshot DB (`pg_dump` in container) before destructive suites; `npm run db:reset` to restore; tag flaky/timing tests and re-run before filing.

## 9. Execution order
Phase 0 smoke ✓ → **Phase 1 plan (this doc, awaiting approval)** → Phase 2 portal suites (Finance → Referral → Discover → Media) → Phase 3 cross-portal/security/boundary → Phase 4 resilience/concurrency → Phase 5 final `qa/REPORT.md` + `qa/coverage.md`.

Bugs filed per-defect via `gh` (search-first de-dupe, one severity + one portal label). **S1 findings reported immediately, not batched.** Pause for: real external credential needed, irreversible shared-state mutation, or any S1.
