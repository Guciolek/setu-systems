### Summary
Customer onboarding requires a primary email but does not validate its format. A clearly invalid string such as `not-an-email` is accepted and stored as the customer's primary email.

### Environment
- Repo: dlk710/setu-systems @ e20bb35 (branch main)
- Local, http://127.0.0.1:4173, Node v26.0.0, macOS 26.5
- Seed: db:setup default

### Severity & impact
S3-minor — a malformed email is persisted as the customer's contact. It later breaks the invoice/receipt send path (which needs a deliverable address) and pollutes the customer register. Workaround: operator must notice and re-edit. The onboarding flow already validates presence of email/phone/services, so format validation is a natural addition.

### Preconditions
- Logged in as Finance admin.

### Steps to reproduce
```
curl -b <fin_cookie> -X POST http://127.0.0.1:4173/api/customers \
  -H 'Content-Type: application/json' \
  -d '{"form":{"firstName":"A","lastName":"X","customerEmail":"not-an-email","customerPhone":"5550001","serviceEntries":[{"name":"Authorship"}]}}'
```

### Expected
400 validation error ("Enter a valid email address"); no customer written.

### Actual
HTTP 200 `{"message":"A X onboarded."}`; customer persisted with `customerEmail = not-an-email`.

### Suspected area
server/stateStore.js → `createCustomerOnboardingRecord` (~line 5741): checks `if (!customerEmail)` for presence only; no format/regex/normalization check.

### Regression?
Not checked against prior commits.
