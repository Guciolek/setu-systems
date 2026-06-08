### Summary
On the Finance Executive dashboard, the **"Employee paid"** KPI card renders a multi-currency total as a single inline `·`-separated string inside the oversized KPI value font. The string wraps across lines, leaving the `·` separators orphaned on their own lines — the headline metric is unreadable/garbled.

### Environment
- Repo: dlk710/setu-systems @ e20bb35 (branch main)
- Local, http://127.0.0.1:4173/finance (Executive dashboard), Chrome, viewport ~1512px
- Seed: db:setup default (employees in INR, NGN, USD)

### Severity & impact
S3-minor (UI/UX) — a top-line financial KPI is displayed in a confusing, broken-looking way. Data is correct; only the presentation is wrong. Affects the first screen every operator sees.

### Steps to reproduce
1. Sign in to Finance (`admin` / PORTAL_PASSWORD).
2. Open the Executive dashboard (default landing).
3. Look at the "Employee paid" KPI card (rightmost in the top KPI row).

### Expected
A single readable headline figure (e.g. a base-currency total), or a compact, non-wrapping multi-currency presentation (smaller font / stacked rows with labels), with no orphaned separators.

### Actual
The card value is the string `₹128,201.25 · NGN 5,200.00 · $16,100.00` rendered in the large KPI font. Because it does not fit on one line, it wraps so each amount and each `·` separator lands on its own line:
```
₹128,201.25
·
NGN 5,200.00
·
$16,100.00
```
(The other four KPI cards each show a single value and render fine.)

### Evidence
- DOM value confirmed as the single inline string `₹128,201.25 · NGN 5,200.00 · $16,100.00`.
- Screenshot of the garbled card captured during UI testing (qa/evidence).

### Suspected area
Executive dashboard KPI card component — the "Employee paid" metric joins multiple per-currency totals with `·` into one string and places it in the large KPI value slot without a non-wrap/compact treatment. Either show a single base-currency total or render per-currency rows in a smaller font.

### Regression?
Not checked against prior commits.
