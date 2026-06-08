# Referral (SR-*) — Executed Cases

Public endpoints share a 20/hr per-IP rate limiter. Functional suite: `qa/api/referral_suite.py`.

| ID | Category | Title | Result | Note |
| --- | --- | --- | --- | --- |
| SR-ID-CONSENT | S | resolve without consent → `{matched:false}` (no identity pre-consent) | PASS | consent-before-reveal |
| SR-ID-CUST | H | resolve email w/consent → customer match | PASS | searches customer+employee |
| SR-ID-EMP | H | resolve `employee_id` → employee match only | PASS | |
| SR-SUBMIT | H | valid auto referral submit → REF code, pending_review | PASS | |
| SR-DUP-EMAIL | N | second referral, same client **email** → `duplicate:true` | PASS | dedup |
| SR-DUP-PHONE | N | second referral, same client **phone** → `duplicate:true` | PASS | dedup |
| SR-NAME-OK | E | same client **name**, fresh contacts → NOT blocked | PASS | name collision allowed |
| SR-SELF | N | client contact == referrer contact → 400 "Self-referrals not allowed" | PASS | |
| SR-NOAGREE | N | missing `agreement_terms` → 400 | PASS | |
| SR-NOREL | N | missing relationship → 400 | PASS | |
| SR-ALT | H | self_declared path → `pending_identity`, reward tbd | PASS | |
| SR-IDK | E | `idk` service (mutually exclusive) → reward tbd | PASS | |
| SR-GATE | X | public submits land pending_review/pending_identity/duplicate; none auto-qualified; 0 reward-ledger rows | PASS | human-review gate; no auto-pay |
| SR-CODE | D | `ref_code` unique (9/9 distinct) | PASS | |
| SR-AUD | D/S | intake `ip_hash`/`user_agent_hash` hashed, not raw | PASS | |
| SR-RATE | S | 21st rate-limited call → 429 | PASS | limiter fires at >20 |
| SR-REVIEW-APPROVE | L | Finance approve pending_review → `verified` | PASS | |
| SR-REVIEW-DUP | N | Finance approve a `duplicate` → 400 "Only pending-review can be approved" | PASS | |
| SR-REVIEW-REJECT | L | Finance reject → `rejected` | PASS | |
| SR-REVIEW-BAD | N | bad action / nonexistent intake → 400 | PASS | |

**Result: 20/20 PASS, 0 defects.** Referral engine validation, dedup, consent, rate limiting, hashed audit metadata, and the human-review/no-auto-pay gate are all correct.
