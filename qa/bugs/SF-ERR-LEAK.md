### Summary
The Finance API error handler returns raw internal error messages (Postgres driver errors, third-party library errors) verbatim to the HTTP client, leaking implementation detail instead of clean validation messages.

### Environment
- Repo: dlk710/setu-systems @ e20bb35 (branch main)
- Local, http://127.0.0.1:4173, Node v26.0.0, macOS 26.5

### Severity & impact
S3-minor (security / info-disclosure) — internal stack/library/DB details are exposed to any authenticated caller. This reveals the storage engine and parsing libraries to a would-be attacker and surfaces unhelpful messages to users. No data is corrupted (the operations roll back atomically), but the boundary should return a sanitized message.

### Preconditions
- Logged in as Finance admin.

### Steps to reproduce
**A — invalid date reaches Postgres:**
```
curl -b <fin_cookie> -X POST http://127.0.0.1:4173/api/invoices \
  -H 'Content-Type: application/json' \
  -d '{"form":{"selectedCustomerId":"new","customerName":"QA BadDate","customerEmail":"qa.bd@example.com","service":"Authorship","milestone":"QA-BD","amount":1000,"discountPct":0,"dueDate":"not-a-date"},"sendNow":false}'
```
→ 400 `{"error":"invalid input syntax for type date: \"not-a-date\""}` (raw Postgres error)

**B — invalid .docx to contract preview:**
```
curl -b <fin_cookie> -X POST http://127.0.0.1:4173/api/contracts/preview \
  -H 'Content-Type: application/json' \
  -d '{"fileName":"c.docx","mimeType":"application/vnd.openxmlformats-officedocument.wordprocessingml.document","contentBase64":"aGVsbG8="}'
```
→ 400 `{"error":"Can't find end of central directory : is this a zip file ? If it is, see https://stuk.github.io/jszip/..."}` (raw jszip library error)

### Expected
Sanitized, user-facing validation messages (e.g. "Enter a valid due date.", "This file could not be read as a Word document."); raw DB/library error text not returned to the client.

### Actual
Raw Postgres and jszip error strings are returned in the `error` field (see above).

### Suspected area
server/index.js:867 — the global error handler returns `error.message` verbatim. Inputs that should be validated in the app layer (dates, file types) instead fail at the DB/library layer and their native messages propagate out.

### Regression?
Not checked against prior commits.
