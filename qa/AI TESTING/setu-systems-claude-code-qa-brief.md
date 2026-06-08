# Setu Systems — Claude Code QA Tester Brief

Hand this whole file to Claude Code. **Part A** is the prompt to paste first; the rest is the reference plan it should follow and keep open.

---

## PART A — Paste this into Claude Code to start

> You are acting as an **expert QA engineer** for the **Setu Systems** application (`dlk710/setu-systems`, branch `main`). Your job is to **test every portal and every feature thoroughly — functional, negative, edge, security, and cross-portal — then file every defect as a GitHub issue.** You are a tester, not a fixer: **do not modify application source to make anything pass; do not fix bugs unless I explicitly ask.** Work only against the **local** environment.
>
> Start by doing this, in order, and check in with me after step 3:
> 1. **Read the repo to ground yourself** — `README.md`, everything in `docs/` (especially `PORTAL_FUNCTIONAL_MAP.md`, `DATA_AND_SECURITY.md`, `SETU_SYSTEMS_ARCHITECTURE.md`, `OPERATIONS_RUNBOOK.md`), `package.json` scripts, `compose.yml`, `.env.example`, `server/` (`unified.js`, `index.js`, `stateStore.js`), `src/` (App Router routes + `src/lib/repository.ts`), and `db/`. Build an accurate inventory of portals, routes, APIs, auth surfaces, and DB tables. Trust the code over any assumption.
> 2. **Stand up the app locally** (Part C) and run a smoke test: every portal loads, every login works, seed data is present.
> 3. **Produce a written TEST PLAN** under `qa/` — a per-portal test-case catalog using the template in Part E, covering the categories in Part D. Show me the plan and your coverage targets before executing.
> 4. After I approve, **execute** portal by portal (Part F → G), automating with Playwright + API/DB checks (Part H) and doing exploratory/edge testing by hand. Record actual vs expected for every case.
> 5. **File a GitHub issue for each defect** using the `gh` workflow and template in Part I (search first to avoid duplicates; create labels if missing).
> 6. Maintain a **live results report** (`qa/REPORT.md`) and a coverage matrix (Part J). Give me a summary after each portal.
>
> Operating rules: never touch production or real external services (stub/disable SMTP, Gmail, OpenAI, S3 — Part C); reset the DB between suites for isolation; keep all test artifacts on a `qa/testing` branch or in a `qa/` directory so `main` app code is untouched; never put real secrets or PII in issues. Proceed autonomously through a portal once approved, but pause and ask if a step would mutate shared state irreversibly or requires a real credential.

---

## PART B — Mission & principles

- **Coverage over speed.** Every user-facing action, API endpoint, state transition, and validation rule gets at least one positive and one negative test. Aim for "no untested route."
- **Think like an adversary and like a confused user.** Break things with bad input, out-of-order actions, concurrent edits, permission boundaries, and the data-privacy rules.
- **Evidence-based bugs.** Every defect is reproducible with exact steps + observed vs expected + logs/HTTP traces/screenshots. No vague reports.
- **Don't disturb the product.** Tests and harness code live apart from app source; app logic is never edited to pass a test.
- **Respect the data boundary.** A whole bug class here is Discover/Media leaking Finance amounts — test for it explicitly.

---

## PART C — Environment setup & guardrails

**Bring up the app (read the repo's scripts; these are the documented ones):**
```
npm install
cp .env.example .env            # then set safe local values (below)
npm run db:start                # local Postgres (compose.yml)
npm run db:setup                # Finance migrate+seed + Discover setup
npm run dev                     # unified app at http://127.0.0.1:4173
```

**Make the env test-safe (no real external calls):**
- Set a known `PORTAL_PASSWORD`, `AUTH_SESSION_SECRET`, `DATABASE_URL` (read from `.env.example`).
- **Disable/stub integrations:** `GMAIL_AUTO_SYNC_ENABLED=false`; leave SMTP/Gmail OAuth/OpenAI keys unset or pointed at a local stub. Treat "send email", "Gmail sync", "AskSetu/LLM", and "S3 upload" as **integration seams to mock** — assert the app's behavior (queueing, status, error handling) without hitting real services. If a feature can't run without a real key, mark its tests **blocked** and note it; don't supply real keys.
- Confirm DB host/port from `compose.yml` / `.env`; use `psql "$DATABASE_URL"` for data assertions.

**Credentials (from README; change if repo differs):**
- Finance: `admin` / `PORTAL_PASSWORD`.
- Discover: `admin@discover.local` / `discover123`, `teammate@discover.local` / `discover123`.
- Media: the seeded writer logins (or seed two if absent).

**Isolation & safety:**
- Reset state between suites: `npm run db:reset` if present, else re-run `db:setup` against a fresh DB; snapshot/restore so tests are deterministic.
- All harness code on branch `qa/testing` and/or under `qa/`. Never edit `server/`, `src/`, or migrations to make a test green.
- Local only. Never run against any deployed/AWS environment. No real PII; use synthetic data.

---

## PART D — Test categories (apply to every feature)

1. **Happy path** — the intended flow completes and persists correctly (UI + DB).
2. **Validation / negative** — empty, too-long, wrong-type, malformed email/phone, invalid dates, duplicate keys; expect graceful, specific errors, no 500s.
3. **Edge / boundary** — min/max lengths, 0 and negative amounts, huge files, unicode/emoji, special chars (`'`, `"`, `<script>`, SQL metachars), timezone/locale dates, leading/trailing spaces, very large lists/pagination.
4. **State & lifecycle** — every status transition, illegal transitions blocked, idempotency (double-submit, refresh, back button), out-of-order actions.
5. **AuthN/AuthZ** — login/logout/session expiry; access control across the **three auth surfaces** (Finance vs Discover vs Media); direct-URL and direct-API access without/with wrong role; horizontal access (user A reaching user B's data).
6. **Data integrity** — created/edited/deleted records match DB; transactions atomic; audit/event rows written; no orphans; sequences/codes unique.
7. **Cross-portal & data boundary** — Finance↔Discover↔Referral↔Media interactions; **Discover/Media must never expose Finance amounts** (Part G).
8. **UI/UX** — required-field markers, error placement, loading/empty/error states, mobile width, keyboard/refresh behavior, accessibility basics.
9. **Resilience** — DB down, integration down, slow response, concurrent edits (two admins editing the same record), partial failures roll back.
10. **Security** — injection (SQL/XSS) in every input, IDOR on `:id` routes, missing authz on APIs, secrets not leaked in responses/logs, file-upload type/size checks.

---

## PART E — Test case + severity conventions

**Test case format** (one per row in `qa/<portal>-tests.md`):
```
ID:        SF-INV-012                # <PORTAL>-<AREA>-<n>
Title:     Send invoice with no email on file
Category:  negative
Pre:       Customer exists without email; logged in as Finance admin
Steps:     1) … 2) … 3) …
Expected:  Specific blocking error; no invoice sent; no DB write
Actual:    <filled on run>
Result:    PASS | FAIL | BLOCKED
Evidence:  <log/screenshot/HTTP trace path>
BugRef:    <gh issue # if FAIL>
```

**Severity (use as labels):**
- **S1 / critical** — data loss/corruption, auth bypass, privacy-boundary breach (finance amounts leaked), crash blocking a core flow, money mis-routing.
- **S2 / major** — a core feature broken or wrong result, no workaround.
- **S3 / minor** — feature works but wrong in a non-core way; workaround exists.
- **S4 / trivial** — cosmetic, copy, minor UX.

---

## PART F — Per-portal test catalogs

For each portal: enumerate **every** screen, action, and API from your repo inventory; the lists below are the **minimum** must-cover scenarios plus example edge cases. Expand them from what you actually find in code.

### F0. Setu Systems landing (`/`)
- Portal tiles render and route to `/finance`, `/referral`, `/discover`, `/media`. Unknown route → 404 handled. Brand/logo (`public/setu-favicon.svg`) present. Legacy referral routes (`/refer`, `/refer/:code`, `/r/:code`, `/referral-gateway/:code`) canonicalize to the referral portal.

### F1. Finance (`/finance`)
**Onboarding & contracts (the requested deep example):**
- Happy: upload a signed contract → parser prefills services, fee, installments, service-start date → admin overrides a field → save → customer + contract record created → draft invoices generated from schedule. Verify each in UI **and** DB.
- Negative/edge: upload non-PDF, 0-byte, very large, corrupt, and password-protected files; contract with missing/garbled fields (parser must degrade gracefully, not crash); fee = 0 / negative / non-numeric; installments = 0 / huge; service-start in the past / far future / invalid date; duplicate customer; unicode names; `<script>` and SQL metachars in every field; save with required fields blank; double-click save (no duplicate customer); refresh mid-flow.
**Customer register & 360:** search by name/email/phone-last4 (exact, partial, none, special chars); 360 shows contract link, parsed fields, invoices, payments, referrals; deep-link to a non-existent customer.
**Invoices:** create draft; **send invoice** (with SMTP stubbed) — verify queue/status, and that missing email is blocked; send-all; resend; amounts and references correct; idempotent send.
**Payments (the requested "verify payments"):** Gmail/Zelle sync stubbed → feed sample confirmation payloads → matched items land in **Payments to confirm**, unmatched in **Exceptions**; confirm a payment → completed; manual payment entry; confirm-all; over/underpayment, duplicate Zelle message id (must dedupe), unknown sender, amount/format edge cases.
**Exceptions:** assign to customer → moves to Payments to confirm; resolved history keeps action+actor+timestamp; reassign; resolve with no customer selected (blocked).
**Receipts:** apply transaction then send/resend PDF receipt; receipt content fields correct; resend idempotent.
**Payables / people / payslips / refunds / operating expenses:** create/edit/list; negative amounts; region/currency if present; payslip generation.
**Referral review (Finance side):** the queue from the referral portal appears; approve/reject; reward routes (invoice discount vs cash) only after approval; never a direct customer credit (must go through `referral_bonus_amount`).
**Audit & AskSetu:** auth/security audit events recorded for sensitive actions; AskSetu (LLM stubbed) is **read-only** — confirm it cannot mutate data and refuses/ë handles out-of-scope asks.

### F2. Referral (`/referral`)
- No-login intake loads; identify by **email/phone → search customer AND employee DBs**, by **employee ID → employee DB only**; consent-before-reveal (no identity shown pre-consent; no account enumeration).
- Service multi-select drives reward estimate; "I don't know" mutually exclusive → TBD.
- **Contact-only dedup:** second referral with the same client **email or phone** is blocked as duplicate (test email-collision and phone-collision separately); name collision does **not** block. Self-referral blocked. Required fields (client contact, relationship, agreement) enforced. Rate limiting works; submit returns a unique `REF-` code; refresh/double-submit doesn't double-create.
- Self-declared (alternate) path: unmatched user submits own + client details; record is identity-pending, reward TBD; same field set as matched.
- **Human-review gate:** no match/reward is established until Finance approves; verify a portal submission cannot auto-pay.

### F3. Discover (`/discover`)
- Discover login (admin + teammate roles); role differences enforced.
- Opportunity inventory list/filter/paginate; client records + evidence-criteria coverage; hybrid matching shows score evidence; review queue for low-confidence/changed items; source registry CRUD; daily source refresh / one ingestion pass (`phase2:run`) — run against sample/stub sources, not live crawl if it hits the network.
- Email push + email log (SMTP stubbed); engagement status gating from Finance (status-only).
- Edge: empty inventory, malformed source, duplicate opportunity, very large result sets, concurrent review actions.

### F4. Media (`/media` + Discover Media section) — newest, test hard
- **Writer auth (`/media`):** own login; a writer sees **only their own** assignments (horizontal-access test: writer B cannot fetch writer A's assignment by id/API); cannot reach Discover-admin or Finance routes.
- **Admin assign (Discover):** assign client + article title + EB-1A criterion + writer + due date → tracker shows `assigned`; multiple articles per client.
- **Admin edit/reassign:** edit title/criterion/brief/due date while `assigned`/`active`/`submitted`; reassign writer (new writer gains access, old loses it, work-log retained); each edit writes an `edited`/`reassigned` event with field diff; editing locked fields after `published` (only link editable); illegal edits blocked.
- **Writer workflow:** Start (`assigned→active`), Save work (work-log persists = history), Submit (`active→submitted`); cannot publish or set live link.
- **Publish & live link:** admin records publisher + `published_url` → `published`; link saved against the client in Discover 360 media panel; close / incomplete-close / reopen transitions; illegal transitions blocked.
- **Privacy:** the writer view exposes client name/brief/criterion/timeline only — **no finance amounts** anywhere in Media UI or API.

---

## PART G — Cross-portal, data-boundary & security suite (highest value)

- **Finance-amount leakage:** crawl every Discover and Media screen and API response; assert **no** invoice/payment amounts, balances, memos, or raw transaction detail appear (this is an S1 if found). Check JSON payloads, not just the UI.
- **Auth-surface isolation:** a Discover session token cannot call Finance APIs; a Media session cannot call Discover-admin or Finance APIs; logged-out access to any `/api/*` mutation is rejected. Test direct API calls, not just UI.
- **IDOR:** for every `:id`/`:code` route, try another tenant's/user's id; expect 403/404, never another's data.
- **Injection:** SQL metacharacters and `<script>`/HTML in every text input and query param; expect parameterized handling and output encoding (no XSS reflected, no SQL error leakage).
- **Cross-portal flows:** referral submitted → appears in Finance review → approve → reward routes correctly; Discover engagement gate reads Finance status only; Media assignment references a real Discover client.
- **Audit:** sensitive actions across portals write safe audit/event rows (no passwords/tokens/raw IP-UA stored).

---

## PART H — Automation approach

- **E2E (browser):** Playwright (`@playwright/test`) for each portal's UI flows; one project per auth surface with stored login state. Put specs under `qa/e2e/<portal>/`.
- **API:** Playwright `request` fixture or small Node scripts hitting `/api/*` directly for positive/negative/authz/IDOR cases (faster, and the only way to test missing-authz and payload leakage).
- **DB assertions:** `psql "$DATABASE_URL"` queries to confirm writes, atomicity, audit rows, unique codes, no orphans.
- **Integration seams:** stub SMTP/Gmail/OpenAI/S3 (local fake or dependency injection via env); assert the app's queue/status/error behavior.
- **Determinism:** seed/reset DB per suite; no test depends on another's leftover state; tag flaky/timing tests and re-run before filing.
- Keep all of this on `qa/testing` / under `qa/`; do not add test deps to the app's production path if avoidable (use a separate `qa/package.json` or devDependencies clearly scoped).

---

## PART I — Filing bugs in GitHub (`gh` CLI)

**Prereq (the human does once):** `gh auth login` to `dlk710/setu-systems`.

**Before filing, de-dupe:**
```
gh issue list --repo dlk710/setu-systems --search "<keywords>" --state all
```

**Ensure labels exist (create once if missing):**
```
gh label create "bug" --color B60205 2>/dev/null
for s in S1-critical S2-major S3-minor S4-trivial; do gh label create "$s" 2>/dev/null; done
for p in portal:finance portal:referral portal:discover portal:media portal:systems; do gh label create "$p" 2>/dev/null; done
gh label create "security" --color D93F0B 2>/dev/null
gh label create "data-boundary" 2>/dev/null
```

**Create an issue (one per defect):**
```
gh issue create --repo dlk710/setu-systems \
  --title "[Finance][Invoices] Sending an invoice to a customer with no email returns 500" \
  --label "bug,S2-major,portal:finance" \
  --body-file qa/bugs/SF-INV-012.md
```

**Bug body template (`qa/bugs/<TESTID>.md`):**
```
### Summary
One-line description of the defect.

### Environment
- Repo: dlk710/setu-systems @ <commit sha>
- Local, http://127.0.0.1:4173, Node <v>, OS <v>
- Seed: db:setup default

### Severity & impact
S2-major — <who is affected and how>.

### Preconditions
- Logged in as Finance admin; customer "Acme" exists without an email.

### Steps to reproduce
1. …
2. …
3. …

### Expected
Specific, blocking validation error; no invoice sent; no DB write.

### Actual
500 error; stack trace below; partial row written to `invoices`.

### Evidence
- HTTP trace / response body
- Server log excerpt (redact secrets)
- Screenshot path / Playwright trace
- DB query showing the bad state

### Suspected area (optional)
server/index.js → POST /api/invoices/:id/send (no email guard)

### Regression?
Pass/fail on prior commit if known.
```

**Rules:** one defect per issue; reproducible or it doesn't get filed (mark "needs-info" instead); redact all secrets/tokens/PII; link the test ID; set exactly one severity label + one portal label (+ `security`/`data-boundary` when relevant). Don't open issues for environment/setup problems on your side — fix the harness.

---

## PART J — Reporting & coverage

Maintain in the `qa/` dir:
- `qa/TESTPLAN.md` — the catalogs (Part F/G) with IDs and categories.
- `qa/<portal>-tests.md` — executed cases with Result + Evidence + BugRef.
- `qa/REPORT.md` — living summary: totals by portal (planned/run/pass/fail/blocked), open bugs by severity, top risks, coverage gaps, and a "what's not yet tested" list.
- `qa/coverage.md` — matrix of route/endpoint/screen × tested? (yes/no) so "every functionality tested" is demonstrable.

After each portal, post me a short summary: cases run, pass/fail, S1/S2 found, and what's next.

---

## PART K — Execution plan (phases)

1. **Phase 0 — Setup & smoke:** env up, all portals load, all logins work, seed present. File any setup-blocking bug as S1.
2. **Phase 1 — Plan:** write `qa/TESTPLAN.md` from the code inventory; share for approval.
3. **Phase 2 — Portal suites:** Finance → Referral → Discover → Media; automated + exploratory; file bugs as found.
4. **Phase 3 — Cross-portal/security/data-boundary (Part G).**
5. **Phase 4 — Resilience & concurrency** (DB/integration down, concurrent edits).
6. **Phase 5 — Final report:** `qa/REPORT.md` complete, coverage matrix filled, all defects filed and de-duped, summary of risk posture.

Pause and ask me whenever a step needs a real external credential, would mutate something irreversible, or you find an **S1** (report it immediately, don't bury it in the batch).
