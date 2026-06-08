# Coverage Matrix — route / endpoint / screen × tested?

Legend: ⬜ not yet · 🟡 partial · ✅ tested (pos+neg) · 🚫 blocked

## Page routes
| Route | Tested |
| --- | --- |
| `/` | ⬜ |
| `/finance` | ⬜ |
| `/referral` (+ `/refer`, `/r/:code`, `/referral-gateway/:code`) | ⬜ |
| `/discover` · `/discover/media` | ⬜ |
| `/media` | ⬜ |
| unknown → 404 | ⬜ |

## Finance API
| Endpoint | Tested |
| --- | --- |
| `GET /api/auth/status` · `POST /api/auth/login` · `POST /api/auth/logout` | ⬜ |
| `GET /api/state` | ⬜ |
| `POST /api/customers` · `POST /api/contracts/preview` · `GET /api/contracts/:id/{download,preview}` | ⬜ |
| `GET /api/business-contracts/:id/{download,preview}` · `POST /api/admin/employees/:id/contracts` | ⬜ |
| `POST /api/invoices` · `/:id/send` · `/send-all` | ⬜ |
| `POST /api/payments/manual` · `/:id/confirm` · `/confirm-all` · `/:id/send-receipt` | ⬜ |
| `POST /api/exceptions/:id/resolve` · `/:id/delete-archived` | ⬜ |
| `POST /api/admin/employees` · `/employee-payments` · `/employee-payslips` · `GET .../:id/download` · `POST /api/admin/other-expenses` | ⬜ |
| `GET /api/public/referral-program` · `POST /api/public/referral/resolve` · `/referral` · `/referrals` | ⬜ |
| `POST /api/admin/referral-intake/:id/{resolve-identity,review,qualify}` · `/referral-submissions/:id/{convert,dismiss}` · `/referral-rewards/:id/apply` · `/referral-program` | ⬜ |
| `POST /api/public/feedback` · `/admin/feedback/:id/{review,archive}` · `GET .../attachments/:aid` | ⬜ |
| `GET /api/integration/engagement-status` | ⬜ |
| `POST /api/gmail/sync` · `/admin/gmail-sync` | ⬜ |

## Discover API
| Endpoint | Tested |
| --- | --- |
| `POST /api/discover/auth/login` · `/logout` · `GET /session` | ⬜ |
| `GET/POST /api/discover/events` · `PUT/DELETE /:id` | ⬜ |
| `GET/POST /api/discover/clients` · `PUT/DELETE /:id` | ⬜ |
| `GET /api/discover/matches` | ⬜ |
| `PUT /api/discover/review-items/:id` | ⬜ |
| `GET/POST /api/discover/sources` · `PUT /:id` | ⬜ |
| `POST /api/discover/ingestion/run` · `GET /ingestion/runs` | ⬜ |
| `POST /api/discover/email/send` | ⬜ |
| `GET /api/discover/state` | ⬜ |
| `POST /api/discover/webhooks/finance/engagement` | ⬜ |
| `GET/POST /api/discover/media/assignments` · `GET/PATCH /:id` | ⬜ |
| `POST /api/discover/media/assignments/:id/{publish,close,incomplete-close,return,reassign,reopen}` | ⬜ |
| `GET /api/discover/media/clients/:clientId/assignments` · `GET /api/discover/media/writers` | ⬜ |

## Media API
| Endpoint | Tested |
| --- | --- |
| `POST /api/media/auth/login` · `/logout` · `GET /session` | ⬜ |
| `GET /api/media/assignments` · `GET /:id` | ⬜ |
| `POST /api/media/assignments/:id/{start,work,submit}` | ⬜ |
