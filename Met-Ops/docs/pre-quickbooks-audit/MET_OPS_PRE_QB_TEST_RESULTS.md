# MET-OPS Pre-QuickBooks Test Results

**Run date:** 2026-12-07  
**Environment:** Windows/XAMPP, PHP 8.2.35 CLI/built-in HTTP server, MariaDB 10.4.32, Node 24.22.1.

## QA environment and production safety

- Verified the candidate database name `met_ops_pre_qb_readiness_qa` was unused before creating it.
- Before QA fixture writes, the selected QA connection returned `SELECT DATABASE() = met_ops_pre_qb_readiness_qa` and `SELECT VERSION() = 10.4.32-MariaDB`. Every QA fixture/update script checked the active database and aborted unless it was the QA name.
- Installed `backend/database/schema.sql` in that isolated database and applied only `backend/database/migrations/20261019_sales_order_preparation.sql`. The schema alone did not create `sales_orders`; this was then repaired in QA by applying the existing migration. No migration was applied to production.
- Seeded synthetic customer, product, site, withdrawal, invoice, Sales Order, and Admin/Employee accounts. No production rows were copied. Production inspections were SELECT-only in `SET TRANSACTION READ ONLY` transactions.
- Ran authenticated HTTP requests through the application's real login, CSRF/session mechanism, and controllers on `127.0.0.1:8098`, with `WQ_DB_NAME` directed to QA. The application configuration was not changed. This was HTTP integration testing, not browser automation.
- Disabled both QA employee accounts after tests, stopped the temporary server, and removed temporary session files/scripts. The synthetic QA database remains for review.

## Executed commands and checks

| Command/check | Result |
|---|---|
| `C:\xampp\php\php.exe tests\invoice_print_test.php` | PASS — invoice financial calculation and customer snapshot assertions passed. |
| `C:\xampp\php\php.exe qa\historical-pricing\run_lookup_fixtures.php` | PASS — 15 isolated historical-pricing fixture assertions passed. |
| `C:\xampp\php\php.exe -l` for every `rg --files -g '*.php'` result | PASS — 47 PHP files. |
| `node --check` for every checked-in `*.js` file | PASS — 2 JavaScript files. |
| Extracted inline scripts from frontend PHP, replacing PHP template expressions with `null`, then `node --check` | PASS — 9 script blocks. |
| Read-only production PDO inspection | PASS — `metfood_qb`, MariaDB `10.4.32-MariaDB`; no production DDL/DML. |
| Isolated Sales Order migration | PASS — both Sales Order tables created in QA. |

The Git branch/commit/status could not be captured: `.git` is absent from this checkout and `git` is not available as a command. No application source was changed during the audit.

## Current authenticated QA evidence

| Scenario | Result | Evidence |
|---|---|---|
| Admin login | PASS | Login POST with a real QA session/CSRF token redirected successfully. |
| Employee login and void authorization | PASS | Ordinary Employee login succeeded; `invoice_correction.php` void POST returned HTTP 403. |
| CSRF rejection | PASS | Invalid token on invoice save returned HTTP 419. |
| Invoice Preparation and first number | PASS | Authenticated GET created/retrieved the synthetic invoice with `LF000101` after QA history `LF000100`. |
| Invoice identity and mixed units | PASS | Invoice lines retained the selected synthetic regular product; 2 Box converted to 24 base units and 5 Packs remained 5. |
| Draft save | PASS | Authenticated controller POST returned success redirect; read-only QA query found two persisted lines and expected prices, source units, quantities, and amounts. |
| Finalize Invoice | PASS | Authenticated finalize POST succeeded; QA query verified `finalized_at`, `finalized_by`, totals, and withdrawal status. |
| Mixed-tax reconciliation | PASS | QA subtotal 2,800.00; VAT 257.14; non-VAT sales 400.00; total due 2,800.00. Persisted line amounts were 2,400.00 and 400.00. |
| Void & Copy | PASS | QA replacement received `LF000102`, retained copied items/prices, and finalized successfully. Source invoice remained voided and retained. |
| Controlled Void & Copy failure | PASS | QA-only trigger failed item copying after the source void/replacement steps began. Read-only verification showed source remained active, no replacement row existed, active-withdrawal key remained assigned, and the trigger was removed. |
| Ordinary Employee void attempt | PASS | HTTP 403, no production data involved. |
| Sales Order save/reopen | PASS | Authenticated save with a manually entered SO number returned success redirect; reopening displayed the saved number and line. This is only basic persistence coverage. |
| Sales Order mixed-unit preparation | FAIL | Source Box 2 / Packs 5 with 12 packs per box and product U/M `PK` rendered as 2 PK / 5 PK. Invoice-equivalent expected quantities are 24 PK / 5 PK. The Sales Order path ignores source unit and conversion factor. |
| Sales Order after finalized Invoice | FAIL | Authenticated Sales Order save returned success after the same withdrawal had a finalized active Invoice. Read-only QA query verified both active transaction types existed for the withdrawal. |
| Finalized/replacement financial checks | PASS | QA database totals/line amounts were internally consistent; active invoice uniqueness query returned no duplicates after correction testing. |

## Retained prior QA evidence

`qa/historical-pricing/README.md` documents earlier isolated authenticated HTTP work (2026-12-04). It reports PASS for customer-price save/retrieval and saved-price preservation, draft save/reopen, separate Create Copy, finalized-edit rejection, replacement finalization, a concurrent Void & Copy request pair, and related archive/history paths. It also records limitations: browser dialogs, physical printing/PDF, some malformed request cases, concurrent invoice creation, and migration partial-state paths were not verified. These older results are cited as historical supporting evidence, not as tests re-run on 2026-12-07.

## Mandatory verification matrix

| Test | Result | Evidence/limitation |
|---|---|---|
| Invoice Preparation | PASS | Current authenticated QA mixed-unit workflow. |
| Invoice product identity | PASS | Same product IDs persisted on both invoice lines. |
| Invoice customer identity | PASS | Synthetic customer ID and header snapshots persisted. |
| Save Invoice Draft | PASS | Current authenticated HTTP controller save and DB check. |
| Draft save and reopen | PASS | Retained 2026-12-04 authenticated QA evidence; not re-run this date. |
| Finalize Invoice | PASS | Current authenticated QA controller run. |
| Finalized invoice protection | PASS | Retained prior QA direct-request test; current run did not repeat it. |
| Invoice Void | PASS | Void portion of current Void & Copy and retained prior standalone void test. |
| Void authorization | PASS | Current ordinary Employee POST returned 403. |
| Original invoice preservation | PASS | Current rollback test and Void & Copy source history checks. |
| Create Copy | PASS | Retained prior isolated QA test; not re-run this date. |
| Atomic Void & Copy | PASS | Current controlled QA trigger/rollback test. |
| Replacement finalization | PASS | Current authenticated QA run. |
| Correction transaction rollback | PASS | Current forced line-copy failure; no partial void/replacement. |
| LF Invoice numbering | PASS | Current sequential LF000101/LF000102 and production unique index; concurrent allocation remains untested. |
| Concurrent invoice numbering | NOT TESTED | Temporary PHP built-in HTTP server is single-request-at-a-time on this Windows environment; no independent concurrent app sessions were run. |
| Sales Order saving | PASS (limited) | Current save/reopen test proves basic persistence only; see separate unit/lifecycle FAILs. |
| Sales Order reopening | PASS | Current authenticated reopen displayed saved order number/line. |
| Sales Order completeness | FAIL | Source-unit conversion and approval/eligibility fields are absent; mixed-unit QA exposed wrong output. |
| Sales Order numbering | FAIL | Database uniqueness exists, but no allocator/format policy; the live order was unnumbered. |
| Sales Order customer-price precedence | NOT TESTED | Source initializes `rate` from product default; current customer-price table has records. Whether SO must use customer-specific pricing needs owner policy and an isolated conflict-value test. |
| Concurrent Sales Order creation | NOT TESTED | No concurrent independent application sessions. |
| Customer pricing retrieval | PASS (prior QA) | Prior authenticated QA report; not re-run in this audit. |
| Saved transaction price preservation | PASS (prior QA) | Prior draft snapshot/customer-price change test; current mixed invoice also persisted submitted prices. |
| Voided historical pricing exclusion | PASS (fixture) | 15 historical-pricing fixture assertions passed; no live eligible QBO transaction exists. |
| Box quantity conversion | PASS for Invoice / FAIL for Sales Order | Invoice QA 2 boxes × 12 = 24; Sales Order QA retained 2 PK. |
| Packs quantity conversion | PASS for Invoice / FAIL for Sales Order | Invoice QA retained 5; Sales Order QA retained 5 numerically but did not retain the source unit. |
| Mixed Box/Packs transaction | FAIL for system-wide readiness | Invoice path passed; Sales Order path lost unit/conversion semantics. |
| Sample Item product identity preservation | PASS | Pack line stayed on the regular synthetic product; warehouse Remarks did not become an invoice product. |
| VATable calculations | PASS (limited) | Helper tests and current mixed QA; no finance sign-off. |
| Non-VATable calculations | PASS (limited) | Helper tests and current mixed QA. |
| Mixed-tax calculations | PASS (limited) | Current saved QA totals reconcile to the implemented rule. |
| Financial total reconciliation | PASS (internal arithmetic) | Current QA header/lines and production arithmetic check; not a tax-policy audit. |
| Customer data integrity | FAIL for QBO readiness | Live references are relational, but 0/806 have QBO List IDs; required profile coverage is incomplete. |
| Product data integrity | FAIL for QBO readiness | 0/98 active products have QBO List IDs; 13 active products lack QB Code/Description. |
| Transaction snapshot completeness | PASS (current finalized invoices) | No finalized rows missing invoice number, totals snapshot, customer name snapshot, or lines in read-only snapshot. External QBO IDs are not snapshotted on invoice lines/header. |
| Database migration compatibility | FAIL for clean install | `schema.sql` alone omits Sales Order tables; applying the documented migration fixed isolated QA. Full legacy upgrade matrix not run. |
| Production schema compatibility | PASS (core fields inspected) | Required invoice, unit, void, pricing, and Sales Order columns/tables/indexes were present in production. No migration ledger exists. |
| Active invoice uniqueness | PASS | Production unique key and zero duplicate-active query; current QA rollback retained the generated key. |
| Multi-user duplicate prevention | NOT TESTED | Invoice lock/unique key inspected; no concurrent invoice/SO create run. |
| Concurrent transaction protection | NOT TESTED | No stale-session/concurrent update test. Source has no version check, so lost-update risk remains. |
| Withdrawal status consistency | FAIL for cross-module eligibility | QA allowed an active finalized Invoice and Sales Order for one withdrawal; SO status update did not prevent saving. |
| Authentication and authorization | PASS (partial) | Admin and Employee HTTP sessions; Employee void denied. Full authorization matrix not run. |
| Invoice finalization role authorization | NOT TESTED | Source permits any logged-in employee; owner policy for local financial approval is unresolved and no Employee finalize POST was executed. |
| CSRF protection | PASS (partial) | Invalid invoice-save token returned HTTP 419. |
| PHP syntax validation | PASS | 47 PHP files. |
| JavaScript syntax validation | PASS | 2 external JS files and 9 extracted inline script blocks. |

## Unexecuted tests and constraints

- Browser automation, JavaScript dialogs, visual UI behavior, browser print/PDF, and physical printer behavior were not tested.
- Concurrency tests for invoice/Sales Order numbering, simultaneous edits, and duplicate creation were not run. The temporary PHP server was sequential; SQL uniqueness and locks are implementation evidence, not proof of end-to-end concurrent behavior.
- Production data was observed only through read-only queries. Counts shifted between separate snapshots while production appeared active; no assertion is made about absence of independent employee activity during the audit window.
- Customer/product mapping against the actual QuickBooks Enterprise company file, transaction acceptance/rejection, qbXML, retry/uncertain-result recovery, and reconciliation are BLOCKED because no connector/company-file test environment was provided and the application README states transmission is not implemented.
- Migration testing covered the clean checked-in schema plus the Sales Order prerequisite, not every historical partial-upgrade state. No migrations were run on production.

**Test conclusion:** Core invoice operations passed a useful isolated smoke/acceptance subset. Sales Order unit semantics and cross-module lifecycle failed. End-to-end QuickBooks behavior remains unimplemented and untested.
