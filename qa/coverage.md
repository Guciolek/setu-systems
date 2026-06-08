# Coverage Matrix — route / endpoint / screen × tested?

Legend: ⬜ not yet · 🟡 partial · ✅ tested (pos+neg) · 🚫 blocked

## Page routes
| Route | Tested |
| --- | --- |
| `/`, `/finance`, `/referral`, `/discover`, `/media` load + unknown→404 | ✅ |
| legacy referral `/refer`,`/r/:code`,`/referral-gateway/:code` canonicalize | 🟡 (smoke only) |

## Finance API
| Endpoint | Tested |
| --- | --- |
| `GET /api/auth/status` · `POST /api/auth/login` · `logout` | ✅ |
| auth guard on all non-public `/api/*` | ✅ |
| `GET /api/state` | ✅ |
| `POST /api/customers` (onboarding) | ✅ pos+neg+inj+dup |
| `POST /api/contracts/preview` | ✅ robustness |
| `GET /api/contracts|business-contracts/:id/{download,preview}` | 🟡 (auth-gated; ownership not deep-probed) |
| `POST /api/invoices` | ✅ (bugs #1,#2,#3) |
| `POST /api/invoices/:id/send` · `send-all` | 🟡 no-email block ✅ / happy 🚫 (no SMTP) |
| `POST /api/payments/manual` · `:id/confirm` · `confirm-all` · `:id/send-receipt` | ✅ validation / dedup ✅ / receipt happy 🚫 |
| `POST /api/exceptions/:id/resolve` · `delete-archived` | ✅ neg |
| `POST /api/admin/employees` · `employee-payments` · `employee-payslips` · `other-expenses` | 🟡 (create validation only) |
| `GET /api/integration/engagement-status` | ✅ key authz |
| `POST /api/public/referral-program` · `referral/resolve` · `referral` · `referrals` | ✅ |
| `POST /api/admin/referral-intake/:id/{review,qualify,resolve-identity}` · `referral-submissions/:id/{convert,dismiss}` · `referral-rewards/:id/apply` | ✅ review/approve/reject |
| `POST /api/public/feedback` · admin feedback review/archive/attachments | ⬜ |
| `POST /api/gmail/sync` · `admin/gmail-sync` | 🚫 (no Gmail creds) |

## Discover API
| Endpoint | Tested |
| --- | --- |
| `auth/login` · `logout` · `session` | ✅ |
| `GET/POST /api/discover/events` · `PUT/DELETE /:id` | ✅ (create/update/inj; delete 🟡) |
| `GET/POST /api/discover/clients` · `PUT/DELETE /:id` | 🟡 (create/authz) |
| `GET /api/discover/matches` | ✅ (gate + score evidence) |
| `PUT /api/discover/review-items/:id` | 🚫 (empty seed) |
| `GET/POST /api/discover/sources` · `PUT /:id` | ✅ create |
| `POST /api/discover/ingestion/run` · `GET /runs` | 🚫 (live network) |
| `POST /api/discover/email/send` | ✅ (gate + validation) |
| `GET /api/discover/state` | ✅ (role + boundary) |
| `POST /api/discover/webhooks/finance/engagement` | 🟡 (gate observed via DB) |
| `GET/POST /discover/media/assignments` · `GET/PATCH /:id` | ✅ |
| `POST .../:id/{publish,close,incomplete-close,return,reassign,reopen}` | ✅ (publish/close/reopen/reassign; return/incomplete 🟡) |
| `GET /discover/media/clients/:id/assignments` · `writers` | ✅ (authz + boundary) |

## Media API
| Endpoint | Tested |
| --- | --- |
| `auth/login` · `logout` · `session` | ✅ |
| `GET /api/media/assignments` · `GET /:id` | ✅ (scope + horizontal 404) |
| `POST /api/media/assignments/:id/{start,work,submit}` | ✅ (lifecycle + illegal) |

## Cross-cutting
| Area | Tested |
| --- | --- |
| Auth-surface isolation (3×3) | ✅ |
| Finance-amount data boundary (Discover+Media JSON) | ✅ |
| SQL injection (Finance, Discover) | ✅ |
| Audit metadata safety | ✅ |
| Resilience: atomicity / integration-down | ✅ · DB-down/concurrency ⬜ |
