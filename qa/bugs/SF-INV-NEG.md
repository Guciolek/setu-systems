### Summary
Invoice creation accepts an invalid `amount` (negative value, or non-numeric) with no validation, persisting a malformed invoice. A negative invoice amount is stored as-is; a non-numeric amount is silently coerced to `$0.00` and reported as success.

### Environment
- Repo: dlk710/setu-systems @ e20bb35 (branch main)
- Local, http://127.0.0.1:4173, Node v26.0.0, macOS 26.5
- Seed: db:setup default

### Severity & impact
S2-major — Finance can create structurally invalid invoices. A negative-amount invoice is nonsensical financial data; a non-numeric amount silently becomes a $0 invoice with **no error shown to the operator**, so a typo produces a wrong invoice that looks saved correctly. Contrast: the manual-payment path (`recordManualPaymentRecord`, stateStore.js:6126) already validates `Number.isFinite(amount) && amount > 0` — invoice creation has no equivalent guard.

### Preconditions
- Logged in as Finance admin (`admin` / PORTAL_PASSWORD).

### Steps to reproduce
**A — negative amount:**
```
curl -b <fin_cookie> -X POST http://127.0.0.1:4173/api/invoices \
  -H 'Content-Type: application/json' \
  -d '{"form":{"selectedCustomerId":"new","customerName":"QA NegAmount","customerEmail":"","service":"Authorship","milestone":"QA-NEG","amount":-500,"discountPct":0,"dueDate":"2026-09-01"},"sendNow":false}'
```
→ HTTP 200 `{"message":"Draft invoice saved."}`

**B — non-numeric amount:**
```
... "amount":"not-a-number" ...
```
→ HTTP 200 `{"message":"Draft invoice saved."}`

### Expected
A blocking 400 validation error ("Enter a valid invoice amount") for both cases; no invoice row written. (Same rule the manual-payment endpoint already enforces.)

### Actual
Both return HTTP 200 "Draft invoice saved." and persist a row:
```
 invoice_code | milestone | base_amount | status
 500105       | QA-NEG    |    -500.00  | draft
 500107       | QA-NAN    |       0.00  | draft   (non-numeric silently → $0)
```

### Evidence
- DB query above (`select invoice_code, milestone, base_amount, status from invoices where milestone like 'QA-%'`).
- HTTP responses captured in qa/finance-tests.md (SF-INV-NEG, SF-INV-NAN).

### Suspected area
server/stateStore.js → `createInvoiceRecord` (~line 5972): `const amount = roundCurrency(form.amount)` with no finite/positive check before INSERT. Compare to `recordManualPaymentRecord` (line 6125-6128) which validates.

### Regression?
Not checked against prior commits.
