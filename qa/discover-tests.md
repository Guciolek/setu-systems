# Discover (SD-*) — Executed Cases

Sessions: `.disc_admin_cookies` (admin), `.disc_team_cookies` (team).

| ID | Category | Title | Result | Note |
| --- | --- | --- | --- | --- |
| SD-AUTH-TEAM-MEDIA | A | team role → POST media assignment / GET writers → 403 "Admin access required" | PASS | media admin gated to role=admin |
| SD-AUTH-TEAM-STATE | A | team GET /state → mediaAssignments hidden (`[]`) | PASS | admin-only data gated |
| SD-AUTH-LOGGEDOUT | A | logged-out GET /state, POST /events, PUT /clients/:id → 401 | PASS | |
| SD-MAT | H | engaged client → 20 ranked matches w/ score breakdown (criterionGap, credibility, keyword, semantic, actionability, location, missingCriteria, matchedKeywords) | PASS | transparent score evidence |
| SD-GATE | X | non-engaged client → not pushable, `matches:[]`; email push → 403 "Not pushable: customer is unknown" | PASS | Finance engagement gate (status-only) |
| SD-CRUD-EVENT | H | admin create event (201), PUT update (200) | PASS | |
| SD-CRUD-SOURCE | H | admin create source (201) | PASS | |
| SD-TEAM-WRITE | A | team create event (201) | PASS | shared workspace — by design, not multi-tenant |
| SD-INJ | S | event title with `<script>` + `");DROP TABLE events;--` → stored verbatim, events table intact | PASS | parameterized; SQL-safe |
| SD-EML-VAL | N | email send missing fields → 400 "Missing email fields" | PASS | |
| XP-LEAK-DISC | X/S1-risk | scan Discover state JSON — no Finance ledger fields (invoice/payment/balance/memo/amounts) | PASS | clients carry only engagement_status; events fee_amount is opportunity entry-fee (by design) |

## Not covered / blocked (Discover)
- Review-queue approve/reject actions — seed has 0 review_items (would require an ingestion pass to populate).
- Live source ingestion (`phase2:run` / POST /ingestion/run) — seeded sources are real external URLs; not run to avoid live network crawl (brief guardrail). Token+user auth path confirmed by code inspection.
- IDOR note: events/clients/sources have no per-object ownership, but Discover is a single shared workspace (not multi-tenant); the real authz boundaries (admin-vs-team for media, logged-out) are enforced. No cross-tenant exposure exists to exploit.

**Result: 11/11 executed PASS, 0 defects.**
