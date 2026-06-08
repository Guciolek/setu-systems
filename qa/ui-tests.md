# Browser UI Test Pass (UI-*) — Executed via Chrome

Driven through the real browser UI with the supplied portal credentials. Complements the API/DB suites.

| ID | Portal | Title | Result | Note |
| --- | --- | --- | --- | --- |
| UI-SS-1 | Systems | Landing renders, wordmark, "five portals" tiles | PASS | (tiles include planned "customer" — cosmetic) |
| UI-SF-DASH | Finance | Executive dashboard KPIs render | FAIL | "Employee paid" multi-currency card garbled (wraps, orphaned `·`) → **#6** |
| UI-SF-XSS | Finance | Onboard customer with `<img onerror>` name → render in toast + register table | PASS | escaped as literal text; `window.__xssFired=0`; React-safe |
| UI-SF-ONB | Finance | Onboarding required-field + email `type=email` client guard | PASS | (server email-format gap = #4) |
| UI-SF-INV | Finance | New Invoice modal: Base amount `type=number` no min/max; Discount `min=0 max=100` | PASS (UI) | confirms #1/#2 are **server-side** gaps; commented on issues |
| UI-SR-CONSENT | Referral | Consent-before-reveal: identity hidden until "I confirm this belongs to me" | PASS | privacy gate works in UI |
| UI-SR-REVEAL | Referral | After consent, matched customer (Rohan Sharma · invoice discount path) revealed | PASS | |
| UI-SR-REWARD | Referral | Service multi-select → live reward estimate (2 svcs → 10%, cap $1,000) | PASS | matches 5%/service rule |
| UI-SR-IDK | Referral | "I don't know" deselects all services → "To be assessed" | PASS | mutual exclusivity + TBD |
| UI-SR-GATE | Referral | "Finance approves each referral before rewards are created" messaging | PASS | review-gate surfaced in UI |
| UI-SD-DASH | Discover | Admin dashboard (Overview/Inventory/Clients/Media); active clients gated by Finance status | PASS | no money figures |
| UI-SD-MEDIA | Discover | Media tracker (5 assignments) — scan for finance amounts | PASS | `$[0-9]` count = 0; boundary holds |
| UI-SM-WRITER | Media | Writer1 sees only own assignments (1 open + 2 history); explicit privacy "boundaries" note | PASS | server-side ownership scope visible in UI |
| UI-SM-PRIV | Media | Writer page scan: no dollar amounts, no invoice/payment terms, nav has no admin routes | PASS | data boundary at UI |
| UI-CONSOLE | all | Console error scan on landing/referral/discover/media | PASS | no console errors/exceptions |

**Result: 1 new defect (#6, S3). All privacy, consent, data-boundary, XSS-escaping, and role-scoping behaviors verified correct through the real UI.**

Cleanup: the XSS-test customer (code 100015) created during UI-SF-XSS was removed after testing.
