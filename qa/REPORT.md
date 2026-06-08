# Setu Systems — QA Living Report

Repo @ `e20bb35` (main) · Harness branch `qa/testing` · Local `http://127.0.0.1:4173`

## Status: Phase 1 (Plan) — awaiting approval to execute

### Phase progress
| Phase | State |
| --- | --- |
| 0 — Setup & smoke | ✅ PASS (see TESTPLAN §1) |
| 1 — Test plan | ✅ Drafted (`qa/TESTPLAN.md`), awaiting approval |
| 2 — Portal suites | ⏳ Pending approval |
| 3 — Cross-portal/security/boundary | ⏳ |
| 4 — Resilience & concurrency | ⏳ |
| 5 — Final report | ⏳ |

### Totals (to be filled during execution)
| Portal | Planned | Run | Pass | Fail | Blocked |
| --- | --- | --- | --- | --- | --- |
| Systems (SS) | 5 | 0 | – | – | – |
| Finance (SF) | ~45 | 0 | – | – | – |
| Referral (SR) | 15 | 0 | – | – | – |
| Discover (SD) | 11 | 0 | – | – | – |
| Media (SM) | 10 | 0 | – | – | – |
| Cross-portal (XP) | 6 | 0 | – | – | – |
| Resilience (RZ) | 4 | 0 | – | – | – |

### Open bugs by severity
_None filed yet._

### Top risks identified during grounding (to validate by test — NOT yet confirmed bugs)
1. Discover `PUT/DELETE` on events/clients/sources/review-items have no per-object ownership — needs role/authz validation (admin vs `team` vs logged-out) and cross-surface probes.
2. Finance file-download routes (`contracts`, `business-contracts`, `payslips`, `feedback attachments`) load by id without ownership scoping — IDOR candidates.
3. `.env` ships `GMAIL_AUTO_SYNC_ENABLED=true` — guardrail to flip off before payment suites.
4. Data boundary: confirm Discover/Media JSON never carries Finance ledger amounts (opportunity `fee_amount` is allowed/by-design).

### What's not yet tested
Everything beyond Phase 0 smoke.
