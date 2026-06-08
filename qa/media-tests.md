# Media (SM-*) — Executed Cases

Sessions: `.media_w1_cookies` (writer1), `.media_w2_cookies` (writer2), `.disc_admin_cookies` (admin).

| ID | Category | Title | Result | Note |
| --- | --- | --- | --- | --- |
| SM-AUTH-LIST | A | writer1 list → own 3 codes; writer2 list → own 2 | PASS | server-side ownership scope |
| SM-AUTH-1-HORIZ | A/S | writer2 GET writer1's assignment → 404; writer1 GET writer2's → 404 | PASS | horizontal access blocked (404, no info disclosure) |
| SM-AUTH-2-XPORTAL | A | writer → /api/discover/state = 401; writer → /api/state (finance) = 401; writer → admin publish = 401; writer → admin reassign = 401 | PASS | writer session cannot act as admin/finance |
| SM-AUTH-NOESCALATE | A/S | writer hitting admin URL `/api/discover/media/assignments` → 200 but only **own** 3 (admin gets all 5); writer GET other's via admin URL → 404 | PASS | dual-auth handler scopes by session, not URL prefix; no escalation |
| SM-PRIV-10 | X/S | writer assignment JSON — no finance amount/invoice/balance/fee/payment fields | PASS | data boundary |
| SM-WF-START | L | writer start (assigned→active) → 200 | PASS | |
| SM-WF-ILLEGAL | L/N | writer re-start active → 409 "Cannot move active to active" | PASS | |
| SM-WF-WORK | L/D | writer save work note → 201, work-log persists | PASS | |
| SM-WF-SUBMIT | L | writer submit (active→submitted) → 200 | PASS | |
| SM-WF-NOPUBLISH | A | writer cannot publish/set live link (admin endpoint → 401) | PASS | |
| SM-PUB-8 | L | admin publish (submitted→published) w/ publisher+url → 200; link saved | PASS | |
| SM-CLS-9-CLOSE | L | admin close (published→closed) → 200 | PASS | |
| SM-CLS-9-REOPEN | L | admin reopen (closed→active) → 200 | PASS | |
| SM-ILLEGAL-CLOSE | L/N | admin close on `assigned` → 409 "Cannot move assigned to closed" | PASS | |
| SM-ILLEGAL-PUB | L/N | admin publish on `assigned` → 409 | PASS | |
| SM-RE-5 | L/A | reassign writer2→writer1: writer2 loses (404), writer1 gains (200) | PASS | access follows assignment |
| SM-EVENTS | D | media_assignment_events logged for every transition w/ actor_type + from/to status (assigned, edited, started, draft_saved, submitted, published, closed) | PASS | audit trail complete |
| SM-LCK-6 | L | admin PATCH `article_title` while `published` | PASS (data) / NOTE | locked field correctly **ignored** (title unchanged), but API returns 200 instead of rejecting — minor silent no-op (S4-level UX observation, not filed) |

**Result: all critical isolation, lifecycle, privacy, and audit tests PASS. 0 security/data defects.** One minor observation (SM-LCK-6 silent 200 on ignored locked-field edit) noted, not filed.
