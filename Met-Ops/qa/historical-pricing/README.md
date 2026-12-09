# Customer-specific historical invoice pricing

## A. Repository and database audit

Invoice preparation is implemented in `frontend/invoice_preparation.php`. A request creates a `Draft` invoice header for the selected withdrawal, copies its withdrawal lines to `invoice_items`, and derives invoice quantity using the existing Box/Packs rules. Before this change, copied lines used `products.default_price`. The customer is the withdrawal's client initially, and the invoice preparation form allows selecting a different active customer.

Saved invoice prices are stored as `invoice_items.price_each`; `invoice_items` also stores `product_id`, `u_m`, and `invoice_id`. The invoice header stores `customer_id`, `invoice_date`, `status`, `invoice_number`, and `qb_txn_id`. The repository schema defines statuses Draft, Ready, Queued, Processing, Invoiced, Error, and Uncertain Result. The local database has those core relationships and also has an additional `price_source` column not present in the checked-in schema. The implementation does not rely on that extra column.

The save controller validates submitted prices, recalculates item amounts and invoice totals with the existing calculation helpers, replaces the saved lines transactionally, and sets the invoice status to Draft. It does not re-fetch product prices. Print status is a separate `printed_at` field.

Local database snapshot audited for this task: 11 invoices, all Draft; zero Invoiced invoices; no confirmed invoice transaction IDs. The withdrawals list's “Invoice Preparation” value is the withdrawal status, separate from its invoice-status column. It is not evidence that an invoice itself was completed. The QuickBooks submit controls are disabled/commented out in this repository, and no code path here transitions an invoice to Invoiced or assigns `qb_txn_id`.

## B. Root cause and lifecycle limitation

Manual pricing was needed because invoice preparation initialized copied line prices from the product master default instead of looking up saved invoice item snapshots by customer and product. The displayed withdrawal status does not itself indicate an invoice status bug. The actual local invoices remain Draft, and this checkout has no completion transition that can be demonstrated. Treating Draft or printed invoices as completed would risk using abandoned or editable prices, so they are excluded.

The eligibility rule implemented is deliberately conservative: `invoices.status = 'Invoiced'`, a non-empty `qb_txn_id`, a transaction date no later than the new invoice date, and a valid nonnegative saved `price_each`. This requires a completed invoice with a QuickBooks transaction identifier. No historical rows in the current local database meet that rule, so live automatic population cannot yet be demonstrated against business data. No lifecycle behavior or historical statuses were changed.

## C. Implemented pricing logic

For a new invoice only, a single prepared query fetches historical saved item prices for all withdrawal products. It matches stable `customer_id`, `product_id`, and normalized invoice selling unit. Each product/unit independently selects its newest eligible item ordered by invoice date, invoice ID, and invoice item ID descending. Ineligible or invalid newer rows are skipped so an older valid matching row can be used. The current invoice is excluded. Backdated invoices cannot use future-dated transactions.

When no match exists, the unit price input is blank and labeled “Manual Entry Required”; a product master default is not silently applied. Explicitly entered zero remains valid under existing validation. A matched historical price is editable. Existing drafts are rendered from their saved line values and are never repriced on open or save. Changing customer/date or product performs a lookup through an authenticated, CSRF-protected POST endpoint; the interface confirms before replacing populated/edited prices and clears prices on lookup failure to avoid showing another customer's amount. Quantity and tax calculations remain on their existing paths.

Historical snapshots use the stored invoice unit price; no recomputation from totals is performed. Selling unit compatibility is exact after trimming and case normalization. A missing or different unit does not match.

## D. Files changed

| File | Change |
|---|---|
| `backend/core/invoice_pricing.php` | Added unit normalization, batched latest eligible price lookup, deterministic ordering, validation, and per-line lookup helper. |
| `backend/api/invoice_historical_prices.php` | Added authenticated, CSRF-checked pricing lookup for selected active customers/products; returns minimal price/source metadata and generic errors. |
| `frontend/invoice_preparation.php` | New invoices now use customer history rather than product defaults; added source/manual-entry labels and guarded refresh when customer/date/product changes. Reopened drafts retain saved values. |
| `backend/controllers/invoice_save.php` | Blank required prices now produce a clear server validation error; explicitly entered zero and existing price validation/calculation rules remain. No repricing occurs during save. |
| `qa/historical-pricing/run_lookup_fixtures.php` | Added isolated random-name QA database fixture runner; it removes only the database it creates. |
| `qa/historical-pricing/README.md` | Added this audit, implementation, limitations, and test report. |

## E. Database changes

No schema migration was required. The feature uses existing invoice header and item snapshot columns. Existing indexes include the invoice customer foreign-key index and invoice-item invoice/product indexes; no redundant index was added. The QA runner creates and drops only a unique `metfood_qahp_<random>` database and does not write business transactions to the application database.

## F. Before-and-after workflow

Suppose Customer A's latest confirmed matching invoice contains Product X / BOX at 130.00, while the master default is 150.00. A new invoice for Customer A proposes 130.00. The user may override it to 125.00; saving stores 125.00 as the current draft snapshot. Once the invoice is later completed with an Invoiced status and QuickBooks transaction ID, a subsequent invoice dated on or after that transaction can propose 125.00. The current installation has no such completion path/data, so this final live step is not verified here; the fixture verifies that a newly confirmed record becomes eligible.

## G. Verification results

| Check | Result | Evidence / scope |
|---|---|---|
| PHP syntax for four changed application PHP files and fixture runner | PASS | PHP 8.2 CLI `-l` on each file. |
| JavaScript syntax | PASS | Node `--check` on the extracted inline invoice-preparation script. |
| Historical-pricing query behavior | PASS | 15 isolated fixture assertions passed. Covers newest and same-date tie selection, older invoice fallback, customer isolation, unit matching/fallback, missing product, invalid/null/negative prices, legitimate zero, backdated cutoff, current-invoice exclusion, and new confirmed transaction eligibility. |
| Existing invoice print calculation/customer snapshot regression | PASS | `tests/invoice_print_test.php`: “Invoice print calculations and customer snapshots passed.” |
| HP-01/02/03/04/05/06/07/14/16/17/20/24/25/28 (lookup cases represented by fixtures) | PASS | Covered at helper/database-query level; not an end-to-end browser workflow. |
| HP-08 manual override and HP-10 saved draft preservation | NOT TESTED | UI behavior was reviewed; authenticated interactive save/reopen was not exercised. |
| HP-09 completed override becomes next price | PASS (fixture only) / NOT TESTED (live workflow) | Helper fixture confirms newly eligible transaction selection; no app completion transition exists locally. |
| HP-11/12/13 quantity, Box conversion, Packs, VAT, invoice save math | NOT TESTED in this feature task | Existing code paths were preserved; existing print calculation test passed, but no end-to-end invoice fixture was run. |
| HP-15 VATable and Non-VATable mix | NOT TESTED | No end-to-end invoice save/browser test. |
| HP-18 canceled/voided state | NOT TESTED | No such completion state was found in the verified local lifecycle/schema. Eligibility only accepts Invoiced plus transaction ID. |
| HP-19 reopened/current invoice behavior | PASS (lookup fixture) / NOT TESTED (browser) | Current invoice exclusion is fixture-tested; reopen UI not exercised. |
| HP-21 customer change and override prompt | NOT TESTED | JS syntax checked, no authenticated browser interaction. |
| HP-22/23 product description/code changes | NOT TESTED end-to-end | Query keys by product ID; no fuzzy text matching. |
| HP-26 manually added product | NOT TESTED end-to-end | API/UI route uses product ID; add-line browser flow not exercised. |
| HP-27 simultaneous users | NOT TESTED | Lookup is read-only and parameterized; concurrency/load test not run. |
| HP-29 print preview, HP-30 master price edit, archive regression | NOT TESTED | These flows were not changed; no targeted regression run. |
| HP-31 status display versus completion eligibility | PASS (audit) | Local invoice and withdrawal status counts inspected; completed local invoices absent. |
| HP-32 multiple missing prices | NOT TESTED end-to-end | Per-line null results are supported; UI scenario not exercised in a browser. |
| HP-33 large invoice performance / query plan | NOT TESTED | One batched lookup replaces per-line queries; no production-scale or EXPLAIN measurement was executed. |
| Git working tree / diff review | BLOCKED | `git` is not installed or available in this environment. Source changes were reviewed by reading the affected files. |

No artificial production transaction was created. The fixture runner passed 15 assertions and cleaned up its isolated database.

## H. Remaining limitations and assumptions

- The local database has no eligible Invoiced records and this repository provides no way to create one through its current UI; therefore the feature cannot demonstrate automatic filling with live company history yet.
- Completion is inferred from both `Invoiced` and non-empty `qb_txn_id`. This avoids counting drafts, pending/error states, and printed drafts. If the business defines another authoritative completion event, it should be wired explicitly before broadening eligibility.
- Historical unit compatibility is exact normalized text. No conversion between unlike selling units is inferred.
- Interactive authentication, customer-change confirmation, draft save/reopen, endpoint behavior in a browser, and multiuser performance were not exercised.
- The actual database has a `price_source` field absent from the repository schema; this implementation neither reads nor writes it.
- Git diff review could not be run because Git is unavailable.

## I. Final implementation status

**Implemented with outstanding verification.** Lookup, fallback, isolation, ordering, and eligibility behavior pass isolated fixtures; PHP and JavaScript syntax checks and the existing print calculation regression pass. End-to-end invoice workflow verification remains outstanding because the local system has no completed invoice history or completion transition.

## J. Invoice lifecycle stabilization (2026-12-03)

### Changes

- `backend/controllers/invoice_save.php` accepts only `draft` and `finalize`, locks the invoice row, rejects any update where `finalized_at` is populated, persists current submitted header/items/totals in the existing transaction, then sets `finalized_at` and session `finalized_by` before commit. A rollback covers failures at any persistence step. Withdrawal status is intentionally left unchanged because complete Box/Packs fulfillment cannot be derived reliably from stored snapshots.
- `frontend/invoice_preparation.php` provides separate draft and finalize actions, confirmation, and read-only controls for locally finalized invoices. The summary label is “Subtotal (line amounts)”.
- `frontend/invoices.php` and `frontend/clients.php` present local completion from `finalized_at`; printed status remains separate. `backend/api/client_invoice_history.php` returns `finalized_at` for that display.
- The fixture now models `finalized_at` and `printed_at`, including a printed unfinished draft and a finalized unprinted transaction.

### Verification executed

- PHP lint: the eight affected PHP files (controller, preparation, pricing core/API, archive, clients page, history API and pricing fixture) passed.
- JavaScript syntax: both external assets and inline Invoice Preparation script passed Node `--check`.
- `tests/invoice_print_test.php`: passed (financial calculations and customer snapshots).
- `qa/historical-pricing/run_lookup_fixtures.php`: passed 15 assertions. It creates a randomly named isolated `metfood_qahp_*` database and drops it in `finally`; a follow-up check found no leftover fixture database.
- No authenticated application workflow or concurrent/rollback fault injection was executed. No end-to-end claim is made.

### Compatibility and limitations

- Live `invoice_items.tax_code` is `ENUM('Non','Tax')`, while the form/controller and calculation helper support `Exempt`; saving an Exempt line against that live definition fails. The checked-in schema uses `VARCHAR(40)`. A targeted migration to widen the live column is required before enabling Exempt on that installation; no production DDL was run.
- `price_source` currently records nonzero saved prices as `mfc_entered`, including prices initially suggested from history, and zero as `explicit_zero`. The enum has no historical/overridden distinction. This metadata is not used for eligibility; `finalized_at` and saved item price are authoritative. Provenance is therefore approximate.
- The fixture migration from the prior implementation is not a portable application schema migration. Existing schema has finalization fields, but installations lacking them need a separate guarded migration. No portable migration was created or applied in this verification pass.
- Withdrawal fulfillment transitions remain deferred. Finalizing an invoice does not mark its withdrawal Invoiced.
- Existing production invoices were not updated or reconciled. Historical Draft recognition requires explicit business confirmation and a controlled per-invoice operation preserving original values and assigning only a verified employee/timestamp.

### Deployment and readiness

Back up the target database before deployment. Verify `finalized_at`, `finalized_by`, and their employee FK, then resolve the tax column discrepancy in a reviewed migration before using Exempt. Deploy source files together and smoke-test draft save, finalize, archive status and printing in a nonproduction database first. Roll back source files and restore the backup if the smoke test changes financial behavior.

**Readiness: NOT READY for production approval.** Syntax, fixture and calculation regression checks pass, but authenticated end-to-end draft/finalize/history retrieval, rollback, duplicate submission, concurrency and migration compatibility remain unverified.

## K. Invoice void and replacement stabilization

### Implementation

- `backend/controllers/invoice_correction.php` provides administrator-only POST actions `void`, `copy` (from a voided invoice), and `void_copy`. Void requires a reason and records the authenticated employee and timestamp. The combined action locks the source invoice and performs voiding, replacement header and item copying, LF number allocation, and withdrawal status update in one transaction.
- `backend/database/migrations/20261205_invoice_void_replacement.sql` adds void metadata, source invoice linkage, and a generated active-withdrawal key. The former unique `withdrawal_id` constraint is replaced by a unique key on that generated column, allowing multiple voided history rows but one active invoice per withdrawal.
- `backend/core/invoice_pricing.php` excludes voided invoices. The historical price fixture includes a later, higher-priced voided invoice and continues to pass, proving it is ignored by the selection result.
- `frontend/invoices.php`, customer history APIs/UI, `frontend/invoice_preparation.php`, `frontend/invoice_print.php`, and `backend/api/invoice_historical_prices.php` show void status, keep active selection on non-voided records, reject ordinary editing/printing/price refresh for voided records, and preserve the historical record for viewing.
- Withdrawal Register invoice indicators now derive from non-voided invoice records. Voiding recalculates the stored withdrawal status from another finalized active invoice, an existing Sales Order, or Ready for Invoicing. A copied replacement enters Invoice Preparation; finalizing it sets Invoiced.

### Verification executed

- PHP syntax checks passed for the correction controller, invoice save/pricing code, archive, preparation, print page, customer page/APIs, and pricing fixture.
- JavaScript syntax checks passed for external assets and modified inline scripts.
- Historical pricing fixtures: 15 assertions passed, including a voided invoice exclusion case.
- Invoice calculation/customer snapshot regression passed.
- Isolated migration test on MariaDB 10.4.32 passed: a voided invoice and a new active invoice can share a withdrawal; the QA database was dropped after the test.

### Not verified / deployment constraints

- Authenticated application workflows for void, copy, combined replacement, replacement edits/finalization, rollback, and two-session concurrency were not executed. No full isolated application database/browser environment was available in this pass.
- Migration is one-time and must be backed up and applied before deploying code that queries `voided_at` and `active_withdrawal_id`. It was not applied to production.
- Voiding requires administrator role because the project has no dedicated void permission. Independent copy to a different withdrawal is not supported; Create Copy is limited to an already voided source and the same withdrawal.
- Replacement copies retain the saved line prices/quantities and reset finalization/print/void metadata. Historical source provenance remains whatever was stored on the source line.
- Production invoices were not changed. No existing invoice was automatically voided or replaced.

### Deployment procedure

Back up the database and application files. Schedule a maintenance window, verify the current invoice indexes and employee foreign keys, then apply `backend/database/migrations/20261205_invoice_void_replacement.sql` once. Verify the generated active-withdrawal column and unique index before deploying the matching application files. Smoke-test an isolated void-and-replacement sequence first. Do not attempt to restore the old unique withdrawal constraint after multiple historical invoice rows have been created; rollback must restore the backup or use a separately designed data-preserving migration.

**Readiness remains NOT READY for production use** until authenticated end-to-end correction, rollback, printing, financial reporting, and concurrent-request tests pass in an isolated application environment.

## L. Invoice correction acceptance run (2026-12-04)

### Isolated application and database

- QA database: `metfood_qb_void_acceptance_qa` on MariaDB 10.4.32. The database name was checked as unused before creation. It contains the checked-in schema's seed rows plus synthetic QA fixtures; no production rows were imported.
- The checked-in schema was installed in that database. The existing `20261019_sales_order_preparation.sql` prerequisite was also applied there because the void-only status recalculation queries `sales_orders`.
- A temporary PHP built-in server ran on `127.0.0.1:8097`, with `WQ_DB_NAME` supplied by a temporary router and session storage directed to a workspace-only temporary folder. The application configuration was not changed. Requests used cookie-backed sessions, the real login page, CSRF tokens, and the existing HTTP controllers. This was authenticated HTTP integration testing, not browser automation.
- The QA database is retained for local inspection. Both synthetic QA employee accounts were disabled after testing. The temporary router, server, and session files were removed; no QA credential is documented here.

### Actual workflow evidence

| Test | Result | Executed evidence |
|---|---|---|
| Administrator authentication | PASS | Login POST accepted and redirected to Dashboard using the real session and CSRF flow. |
| Invoice Preparation and LF sequence | PASS | Starting from synthetic voided `LF000125`, the app created draft `LF000126`; subsequent application drafts were `LF000127` through `LF000131`. Voided numbers remained assigned and were not reused. |
| Draft save and reopen | PASS | Authenticated draft POST returned to Invoice Preparation; ₱125.00 was stored and remained visible when the draft was reopened. |
| Finalize and metadata | PASS | The real finalize POST succeeded. Read-only QA queries confirmed `finalized_at` and `finalized_by=1`, saved prices, totals, and withdrawal status. |
| Void Invoice | PASS | Authenticated administrator voided `LF000126` with a reason. Read-only QA queries confirmed the timestamp, reason, `voided_by=1`, and that original line amount (₱250.00), total, finalization metadata, invoice number, and print metadata were preserved. |
| Create Copy | PASS | The Archive action created id 3, `LF000127`, with `source_invoice_id=2`. The copy opened as an editable draft with the saved line price and quantity. After an authenticated draft save, quantity 3 and price ₱130.00 were saved and finalized (total ₱390.00); the source remained voided and unchanged. |
| Atomic Void & Copy | PASS | A separate invoice (`LF000128`) was finalized. A controlled QA-only trigger failed the item copy after the void and replacement-header steps had started. The HTTP action failed; read-only checks found the source still unvoided, zero replacement rows, and the withdrawal status still `Invoiced`. The trigger was then removed. |
| Concurrent Void & Copy | PASS | Two independent authenticated HTTP sessions submitted `void_copy` concurrently against the same source. Both returned redirects; one went to the replacement preparation page and one to the Archive. Exactly one linked replacement (`LF000129`, id 6) existed. No duplicate active withdrawal or LF number was found. |
| Replacement editing and finalization | PASS | The linked replacement was edited through Invoice Preparation, draft-saved at ₱130.00, and finalized through the existing controller. Read-only QA queries confirmed the source link, new LF number, amount ₱130.00, employee metadata, and `withdrawals.status='Invoiced'`. |
| Finalized edit and duplicate protection | PASS | A direct draft-save request against a finalized invoice was rejected as read-only. Repeated finalization was rejected. A second void request was rejected without changing the original reason. A second copy request was rejected; no duplicate active invoice remained. |
| Authorization and CSRF | PASS (partial matrix) | An authenticated ordinary employee received HTTP 403 for Create Copy; invalid CSRF returned HTTP 419; unauthenticated access redirected to the login page. Other malformed-identifier and missing-reason combinations were not separately exercised. |
| Invoice Archive, Customer History, Withdrawal Register | PASS | HTTP pages/APIs returned successfully. Archive and customer history derived Voided/Finalized/Draft from local metadata; the Register row for `QA-VOID-0002` displayed `Invoiced` and `Finalized`. |
| Historical price after correction | PASS | The historical-price API returned ₱130.00 from id 3 / `LF000127`, excluding voided records. A subsequent Customer A draft displayed ₱130.00 from `LF000129`; Customer B's same-product draft had an empty price and “Manual Entry Required.” |
| Printing | PASS (HTML response only) | Voided invoice print request returned HTTP 410. A valid replacement print-preview request returned HTTP 200 with HTML. No browser print dialog, PDF export, or physical Epson printer was exercised. |
| Financial snapshot check | PASS (QA SQL evidence) | Source invoice amounts remained ₱250.00 and ₱125.00. Finalized active replacement totals were ₱390.00 and ₱130.00; the QA aggregate `SUM(print_total_due)` with `finalized_at IS NOT NULL AND voided_at IS NULL` was ₱520.00. No dedicated active-sales financial-summary page/query was found to test; this SQL check is not represented as application report coverage. |
| Rollback, active uniqueness, fault cleanup | PASS | Controlled trigger rollback left no replacement; trigger count was zero after cleanup. `uq_invoices_active_withdrawal` existed in QA and the duplicate-active-withdrawal query returned zero rows. |
| Historical pricing fixture and financial regression | PASS | `run_lookup_fixtures.php`: 15 assertions passed. `tests/invoice_print_test.php`: “Invoice print calculations and customer snapshots passed.” |
| PHP and JavaScript syntax | PASS | PHP `-l` passed for the 13 files listed below. Node `--check` passed for both external JavaScript files and inline scripts in Invoice Preparation, Invoice Archive, and Clients. |
| Migration compatibility | PASS (prior isolated migration run) | The previously executed MariaDB 10.4.32 isolated uniqueness test demonstrated a voided invoice and active replacement sharing one withdrawal. This acceptance run did not rerun the migration against every partial-column pre-upgrade shape. |
| Production read-only check | PASS (schema inspection); production snapshot stability BLOCKED | Read-only transaction reported MariaDB 10.4.32, `metfood_qb`, void/source/generated columns, unique invoice-number and active-withdrawal indexes, the `Sales Order` enum value, and `sales_orders`. No production DDL or test DML was issued. The first count was 14 invoices / 13 LF numbers; the final count was 24 / 23, while production had zero `QA-VOID-%` withdrawals. The count changed during the test window, so this run cannot attest that no independent production activity occurred or claim a stable before/after record snapshot. |

### Files in the correction implementation set

- `backend/controllers/invoice_correction.php`
- `backend/controllers/invoice_save.php`
- `backend/core/functions.php`
- `backend/core/invoice_pricing.php`
- `backend/api/invoice_historical_prices.php`
- `backend/api/client_invoice_history.php`
- `backend/api/client_invoice_detail.php`
- `frontend/invoice_preparation.php`
- `frontend/invoices.php`
- `frontend/invoice_print.php`
- `frontend/clients.php`
- `frontend/withdrawals.php`
- `backend/database/schema.sql`
- `backend/database/migrations/20261205_invoice_void_replacement.sql`
- `backend/database/migrations/20261204_withdrawal_sales_order_status.sql` (prerequisite status enum migration)
- `qa/historical-pricing/run_lookup_fixtures.php`
- `qa/historical-pricing/README.md`

### Commands executed

PHP syntax checks used `C:\xampp\php\php.exe -l` for the 13 PHP files above, excluding SQL and this README. Regression commands were:

```powershell
C:\xampp\php\php.exe qa\historical-pricing\run_lookup_fixtures.php
C:\xampp\php\php.exe tests\invoice_print_test.php
```

External and extracted inline scripts were checked with `C:\Program Files\nodejs\node.exe --check`. Authenticated actions were submitted by HTTP POST to the existing `invoice_save.php` and `invoice_correction.php` controllers; direct SQL was used only to seed isolated QA fixtures and verify persisted results.

The production inspections were executed with temporary PDO scripts (`C:\xampp\php\php.exe _prod_readonly_verify.php`, `C:\xampp\php\php.exe _prod_final_verify.php`, and `C:\xampp\php\php.exe _fk_check.php`). They selected the configured `metfood_qb`, ran `SET TRANSACTION READ ONLY`, began a transaction, inspected metadata/counts, and rolled back. Those temporary scripts were removed after execution.

### Production deployment procedure

The final read-only inspection found the void metadata, source relationship, generated `active_withdrawal_id`, `uq_invoices_active_withdrawal`, invoice-number uniqueness, and Sales Order prerequisite already present on this `metfood_qb` installation. No production migration was executed. Do not run the one-time migration again on this installation.

For another installation that does not yet have the correction schema:

1. Schedule a maintenance window and suspend invoice, withdrawal, and Sales Order edits until migration verification finishes.
2. Back up the database and application source. From `cmd.exe`, use the configured MariaDB account and a protected backup destination, for example:

   ```cmd
   C:\xampp\mysql\bin\mysqldump.exe --host=127.0.0.1 --user=<DB_USER> --password --single-transaction --routines --triggers metfood_qb > C:\xampp\backups\metfood_qb_before_invoice_void_YYYYMMDD_HHMM.sql
   ```

   Confirm the command exits successfully and the dump is nonempty before proceeding. Keep the password prompt interactive; do not put credentials in the command or this file.
   Back up the source tree as well, for example:

   ```cmd
   robocopy C:\xampp\htdocs\Met-Ops C:\xampp\backups\Met-Ops_before_invoice_void_YYYYMMDD_HHMM /E /COPY:DAT /R:1 /W:1
   ```

   Check the `robocopy` exit code (0–7 means the copy completed without a fatal error; 8 or higher is a failure).
3. Verify `invoices` columns, foreign keys, invoice-number uniqueness, the old `withdrawal_id` unique key, and the target withdrawal status enum. Resolve any partial migration state manually before running the one-time SQL; `20261205_invoice_void_replacement.sql` is not idempotent and must not be blindly rerun.
4. If required and not already installed, apply the prerequisite and correction migrations from `cmd.exe` (the `<DB_USER>` placeholder must be replaced; `--password` prompts interactively):

   ```cmd
   C:\xampp\mysql\bin\mysql.exe --host=127.0.0.1 --user=<DB_USER> --password metfood_qb < C:\xampp\htdocs\Met-Ops\backend\database\migrations\20261204_withdrawal_sales_order_status.sql
   C:\xampp\mysql\bin\mysql.exe --host=127.0.0.1 --user=<DB_USER> --password metfood_qb < C:\xampp\htdocs\Met-Ops\backend\database\migrations\20261205_invoice_void_replacement.sql
   ```

   Run each only when the pre-check proves it is needed, and exactly once. Keep the application unavailable while each statement group is checked. These commands were not run against production during acceptance.
5. Verify the schema and preserved records with read-only MariaDB queries:

   ```sql
   SHOW COLUMNS FROM invoices;
   SHOW INDEX FROM invoices;
   SELECT CONSTRAINT_NAME, COLUMN_NAME, REFERENCED_TABLE_NAME
     FROM information_schema.KEY_COLUMN_USAGE
    WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='invoices'
      AND REFERENCED_TABLE_NAME IS NOT NULL;
   SHOW COLUMNS FROM withdrawals LIKE 'status';
   SELECT COUNT(*) AS invoices FROM invoices;
   SELECT COUNT(*) AS invoice_items FROM invoice_items;
   ```

   Confirm `voided_at`, `voided_by`, `void_reason`, `source_invoice_id`, generated `active_withdrawal_id`, `uq_invoices_invoice_number`, `uq_invoices_active_withdrawal`, both new foreign keys, `sales_orders`, and the `Sales Order` status value. Compare invoice and line counts and existing financial values with the pre-migration backup.
6. Deploy the matching application files listed above only after the database definitions are verified. Do not activate code that queries the new void columns before the migration is complete.
7. In an isolated database, smoke-test login, archive, void, replacement creation, draft save, finalize, status display, historical pricing, and replacement print-preview. Resume employee access only after each smoke test passes and production has no schema or application errors.
8. If migration or smoke testing fails before new correction transactions exist, stop access and restore the verified source backup. Because a generated unique key and retained replacement history may exist after live use, do not attempt a simplistic reverse `ALTER` or delete correction rows. Preserve evidence and plan data-preserving recovery from the pre-migration backup with the project owner.

### Remaining limits and readiness

- This run exercised real application HTTP endpoints and CSRF/session behavior, but did not automate a browser or test the JavaScript confirmation dialog interactively.
- Physical Epson printing and browser print-dialog behavior were not tested. Print-preview evidence covers HTML only.
- Cancellation and existing Sales Order preservation edge cases were not exercised in application requests. No quantity-fulfillment logic was added.
- Production invoice counts changed from the initial to final read-only snapshots. No test-labelled withdrawal was present in production, and test requests used the isolated database, but a stable full-record before/after comparison is unavailable.
- Withdrawal fulfillment remains governed by the existing stored status rules; no quantity allocation or Box/Packs fulfillment subsystem was introduced.
- `price_source` still cannot distinguish unchanged historical suggestions from manual overrides; saved prices and finalized metadata were verified, and pricing eligibility does not depend on that provenance enum.
- No dedicated financial-summary report was available to test for void filtering; only the active finalized QA aggregate and individual saved snapshots were queried.

**Readiness: NOT READY for production rollout based solely on this run.** The authenticated void, copy, atomic rollback, concurrent correction, replacement finalization, pricing, and database protection paths passed in isolated HTTP testing. Browser confirmation, physical print behavior, some withdrawal-status edges, migration partial-state coverage, and a stable production snapshot remain unverified. The production schema currently has the required fields and indexes, but the changing record count prevents a complete unchanged-record attestation.

## Customer-specific current prices — 2026-12-04

### Implementation

- `backend/database/schema.sql` defines `customer_product_prices`, keyed uniquely by customer, product, and normalized selling unit. It stores `DECIMAL(12,2)`, creation/update employee IDs, timestamps, and an optimistic `version`.
- `backend/database/migrations/20261204_customer_product_prices.sql` creates the same table with `IF NOT EXISTS` for installations without the table.
- `backend/core/invoice_pricing.php` resolves an exact customer/product/unit price before looking up a finalized invoice price. If neither exists, the invoice preparation page leaves manual entry required.
- `backend/api/invoice_historical_prices.php` resolves prices by the selling unit sent for each item.
- `frontend/invoice_preparation.php` shows the resolved source and offers asynchronous **Save Customer Prices** for editable invoices. Existing draft line prices remain invoice snapshots when reopened; updating the customer price list does not rewrite them.
- `backend/controllers/customer_prices_save.php` validates the session, CSRF token, active employee/customer/products, current draft state, price/version values, and that every requested product/unit exists on that invoice. It saves the list in one transaction, records the authenticated employee, rejects stale/conflicting submissions, ignores browser-supplied employee attribution, and does not save or finalize invoice values.
- `backend/controllers/invoice_save.php` now persists the submitted line selling unit so the saved unit price is associated with the unit the employee actually selected.

### Executed verification

QA application: temporary PHP server at `127.0.0.1:8098`, routed to `metfood_qb_customer_pricing_qa`; the application configuration was not changed. Synthetic QA customer/product/employee records and cookie-backed application sessions were used. Requests exercised the real login page, Invoice Preparation page, CSRF token, price API, and customer-price controller. This was authenticated HTTP integration testing, not browser automation.

- PHP syntax checks passed for the five affected PHP files; Invoice Preparation inline JavaScript passed Node `--check`.
- `qa/historical-pricing/run_lookup_fixtures.php`: passed 15 existing assertions.
- `tests/invoice_print_test.php`: invoice calculations and customer snapshots passed.
- QA migration was executed twice against `metfood_qb_customer_pricing_qa`; both executions completed and one table remained.
- Authenticated bulk save returned HTTP 200: 3 inserted, 1 unchanged. Prices included 130.00, 75.00, 15.00, and explicit zero. A subsequent request returned 1 updated when changing the customer price from 125.00 to 130.00.
- A newly prepared Customer A invoice showed 130.00 from the saved customer price. Previously opened drafts retained their invoice snapshot at 125.00. The existing finalized historical-price item still suggested 75.00 when no customer-specific price existed for that product/unit. Customer B's matching product remained blank and required manual entry.
- Priority was tested with intentionally different values: a synthetic finalized invoice had 110.00, the customer price was 130.00, and a newly prepared same-customer/product/unit invoice returned 130.00 with `data-price-source="customer"`.
- Unauthenticated request returned HTTP 401; stale version returned HTTP 409; a product/unit not on the invoice returned HTTP 422. The latter check motivated an additional server-side membership validation.
- A controlled QA trigger failed during the update half of a mixed insert/update batch. The request returned HTTP 500; verification showed the earlier insert rolled back and the existing price/version stayed at 15.00/version 1. The trigger and temporary invoice line were removed.
- The price save used a browser-supplied `created_by=999` in an attempted request; the stored employee attribution remained the authenticated employee ID 1. The invoice record and its saved line snapshot were unchanged by customer-price updates.
- Requests containing 1, 10, 25, and 50 duplicate invoice lines returned HTTP 200 in 61, 59, 50, and 43 ms respectively on the local test server. They coalesced to one unique customer/product/unit key, so these are request-size smoke timings, not a distinct-key throughput benchmark.
- HTTP requests exercised the authenticated save path, but the browser confirmation dialog and visual review summary were not browser-tested. Invoice persistence/finalization was not performed as part of the price-list save request. The test confirms saved customer price changes do not overwrite previously saved invoice snapshots.

### Database and protection findings

Read-only inspection observed `metfood_qb` on MariaDB `10.4.32-MariaDB`. The production database already contains `customer_product_prices` with the expected key monetary columns and version, the unique `(client_id, product_id, selling_unit)` index, and supporting indexes. It contained zero price rows at inspection. No production DDL or data-changing statement was executed by this work. The isolated QA database was created separately, received synthetic test writes, and remains available for review.

The isolated QA account could not be granted a database-scoped user because MariaDB reported an Aria system-table checksum error (`1030`, error 176) while accessing the grant tables. Testing therefore used the existing local root account with the QA router explicitly selecting `metfood_qb_customer_pricing_qa`; the health endpoint verified the active database before tests. This is weaker isolation than a dedicated QA database account and should be corrected by the DBA before deployment testing that needs stronger credentials.

### Remaining verification and deployment

- Customer price save was verified by authenticated HTTP requests, not browser automation. Visual confirmation behavior and user acceptance remain untested.
- Concurrent multi-session writes and distinct-key 10/25/50 performance were not tested. Version checks and unique-key handling are implemented, but no concurrency-safety claim is made from this run.
- Migration idempotency was exercised on an already-present table; a partial or absent-table matrix was not separately rebuilt here. Production already has the table, so do not apply DDL there based on this change.
- Before rollout, confirm that the checked-in schema/migration match the approved production table and review the current-price policy for backdated invoices. Customer prices have no effective date; the interface calls them current and warns employees to review backdated invoices.
- Deployment does not require a production migration based on the read-only inspection. Back up the database and application, deploy the affected PHP/schema files, then smoke-test customer isolation, unit matching, bulk save, and preservation of existing drafts. No historical invoice or financial value should be rewritten.

**Customer price feature status: implementation and authenticated HTTP flow verified with limitations; browser and concurrent-request acceptance remain untested.**
