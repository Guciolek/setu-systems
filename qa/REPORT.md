# Setu Systems — QA Living Report

Repo @ `e20bb35` (main) · Harness branch `qa/testing` · Local `http://127.0.0.1:4173` · Node v26 · macOS 26.5
DB restored to baseline after execution (`qa/snapshots/baseline.sql`).

## Status: Phases 0–3 complete. 5 defects filed (all Finance). No S1. No data-boundary or auth-isolation breaches.

### Phase progress
| Phase | State |
| --- | --- |
| 0 — Setup & smoke | ✅ PASS |
| 1 — Test plan | ✅ `qa/TESTPLAN.md` (approved) |
| 2 — Portal suites (Finance, Referral, Discover, Media) | ✅ Executed |
| 3 — Cross-portal / security / data-boundary | ✅ Executed |
| 4 — Resilience & concurrency | 🟡 Partial (atomicity + integration-down covered; DB-down & concurrent-edit deferred — would disrupt the live shared app) |
| 5 — Final report | ✅ This document |

### Totals by suite (executed)
| Suite | Executed | Pass | Fail | Blocked/Deferred |
| --- | --- | --- | --- | --- |
| Finance (SF) | 25 | 19 | 5* | 1 (send happy — no SMTP) |
| Referral (SR) | 20 | 20 | 0 | 0 |
| Discover (SD) | 11 | 11 | 0 | 2 (review-queue empty seed, live ingestion=network) |
| Media (SM) | 18 | 18 | 0 | 0 (1 minor note) |
| Cross-portal (XP) | 10 | 10 | 0 | 0 |
| Resilience (RZ) | 4 | 2 | 0 | 2 deferred |
| **Total** | **88** | **80** | **5** | **6** |

*The 5 Finance "fails" map to 4 filed issues (one issue covers two cases).

### Filed defects (GitHub `dlk710/setu-systems`)
| # | Sev | Portal | Title |
| --- | --- | --- | --- |
| [#1](https://github.com/dlk710/setu-systems/issues/1) | S2 | finance | Invoice creation accepts negative & non-numeric amounts (no validation) |
| [#2](https://github.com/dlk710/setu-systems/issues/2) | S2 | finance | `discountPct` not bounded to 0–100; negative discount overcharges the customer |
| [#3](https://github.com/dlk710/setu-systems/issues/3) | S3 | finance + security | Raw Postgres/library error messages leaked to API clients |
| [#4](https://github.com/dlk710/setu-systems/issues/4) | S3 | finance | Customer primary email accepted without format validation |
| [#6](https://github.com/dlk710/setu-systems/issues/6) | S3 | finance | "Employee paid" dashboard KPI renders multi-currency total garbled (UI) |

No S1. No defects in Referral, Discover, Media, or the cross-portal/security/data-boundary suite.

### Browser UI pass (added) — see `qa/ui-tests.md`
Drove all portals through the real Chrome UI with the supplied credentials. Found 1 new defect (#6). Verified correct in-browser: stored-XSS escaping (React-safe), referral consent-before-reveal + live reward + "I don't know" mutual-exclusivity, Discover/Media no finance-amount leakage, Media writer sees only own assignments with an explicit privacy boundary. No console errors on any portal. Confirmed #1/#2 are server-side gaps (the invoice form has partial client-side guards) — noted as comments on those issues.

### Risk posture
- **Strong:** auth-surface isolation (3×3 matrix all 401), Finance-amount data boundary (no leakage into Discover/Media JSON), SQL-injection safety (parameterized everywhere tested), referral dedup + consent + human-review gate + rate limiting, hashed audit metadata, media writer horizontal-access protection, media lifecycle state-machine (illegal transitions → 409), payment/exception/employee validation.
- **Weak:** Finance **invoice-creation input validation** is the clear outlier — amount and discount are unvalidated while the sibling payment path validates correctly (#1, #2). Secondary: error messages leak internals (#3), email format unchecked (#4).

### What's not yet tested (honest gaps)
- Finance invoice-send / receipt **happy paths** & PDF content — blocked (no SMTP; Finance has no simulated-email fallback). Would need SMTP creds or a local fake.
- Discover **review-queue** approve/reject actions and **live ingestion** (`phase2:run`) — empty seed / would hit external network.
- **AskSetu** read-only assertion — no Finance API surface found (likely UI/Discover-side); not exercised.
- Resilience: **DB-down** and **concurrent-edit** races — deferred to avoid disrupting the live shared instance.
- Payslip/refund/operating-expense deep edge cases — partial.
- UI-layer XSS rendering — payloads are stored verbatim (API correct); React auto-escaping assumed but not visually confirmed per screen.
