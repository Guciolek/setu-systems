# Cross-Portal / Security / Data-Boundary (XP-*) — Executed Cases

| ID | Category | Title | Result | Note |
| --- | --- | --- | --- | --- |
| XP-ISO-2 | A/S | **Auth-surface isolation matrix (direct API):** discover→Finance=401, finance→Discover=401, finance→Discover-media-admin=401, media→Finance=401, logged-out→Finance mutation=401, logged-out→Media mutation=401 | PASS | each session cookie valid only for its own surface |
| XP-LEAK-1 (Discover) | X/S1-risk | Discover state JSON — no Finance ledger fields (invoice/payment/balance/memo/amounts) | PASS | clients carry engagement_status only |
| XP-LEAK-1 (Media writer) | X/S1-risk | Writer assignment JSON — no finance terms | PASS | |
| XP-LEAK-1 (Media client panel) | X/S1-risk | Admin client-panel `/discover/media/clients/:id/assignments` JSON — no finance terms | PASS | |
| XP-IDOR-3 | A/S | Media writer horizontal access (writer B → writer A's assignment) → 404 both directions; admin-url access by writer not escalated | PASS | |
| XP-INJ-4 (Finance) | S | SQL `");DROP TABLE invoices;--` + `<script>` in customer name → stored verbatim, tables intact | PASS | parameterized |
| XP-INJ-4 (Discover) | S | Same payload in event title → stored verbatim, events table intact | PASS | parameterized |
| XP-FLOW-5 | X | Referral submit → Finance review queue (pending_review) → admin approve → verified; no auto-pay | PASS | end-to-end chain |
| XP-AUD-6 | D/S | auth_audit_events + referral_intake store hashed ip/ua, no passwords/tokens/cookies (metadata scan 0 hits) | PASS | safe audit metadata |
| XP-GATE (engagement) | X | Discover email push / matching gated by Finance engagement status (status-only); non-engaged → 403/empty | PASS | |

## Resilience / atomicity (RZ-*) — partial
| ID | Title | Result | Note |
| --- | --- | --- | --- |
| RZ-PART-4 | Invoice create with invalid date / send w/o SMTP → transaction rolls back, no partial row | PASS | atomicity via `withTransaction` observed (INV-BADDATE, sendNow+noSMTP) |
| RZ-INT-2 | SMTP/Gmail/OpenAI unconfigured → clear errors / blocked sends, no crash | PASS | fail-clear |
| RZ-DB-1 (DB down) | — | NOT RUN | would disrupt the live shared app; deferred |
| RZ-CON-3 (concurrent edits) | — | NOT RUN | deferred; media transitions use row-level status guards (409 on illegal) which mitigate races |

**Result: all executed cross-portal/security/data-boundary cases PASS. 0 defects in this suite.** This is the highest-value suite and the system is solid here: strict auth-surface isolation, no Finance-amount leakage into Discover/Media, parameterized queries, hashed audit metadata, and a real human-review gate on referrals.
