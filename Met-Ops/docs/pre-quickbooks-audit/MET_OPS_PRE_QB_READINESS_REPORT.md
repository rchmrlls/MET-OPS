# MET-OPS Pre-QuickBooks Readiness Report

**Audit date:** 2026-12-07  
**Target:** QuickBooks Enterprise Solutions 24.0 Desktop, future Invoice and Sales Order transmission only  
**Overall readiness:** **NOT READY** for connector development against live transactions or production synchronization.

## Executive summary

The current invoice workflow has a sound core for local preparation: draft save and finalization are transactional, invoice numbers use a database lock plus a unique index, saved lines retain financial and customer snapshots, voiding is administrator-only, and Void & Copy was verified to roll back after a controlled item-copy failure. An authenticated HTTP QA run also saved and finalized a mixed Box/Packs invoice and a replacement draft without touching production records.

The Sales Order workflow is not yet safe to feed to QuickBooks. In an isolated authenticated HTTP test, a withdrawal with 2 Box and 5 Packs for a product configured as 12 packs per box produced Sales Order lines of **2 PK and 5 PK**. The invoice path converted the same source to **24 PK and 5 PK**. Sales Order preparation ignores the withdrawal unit and conversion factor. The workflow also allowed an authenticated Sales Order save after the same withdrawal already had a finalized active invoice, leaving both transaction types active for one source withdrawal. The Sales Order lifecycle has only Draft state, and its number is entered manually.

Master data also has no populated QuickBooks List IDs: the read-only production snapshot found 0 of 806 customers and 0 of 98 active products mapped. Thirteen active products also lacked a QB Code and QB Description. No posting connector is implemented in the checked-in application; README states that Web Connector communication is not implemented or verified.

No production DDL or DML was executed. Functional writes used the isolated `met_ops_pre_qb_readiness_qa` database and synthetic records. The retained QA accounts were disabled and the temporary HTTP server and session files were removed. The QA database remains for review.

## System baseline and scope

- The repository is `C:\xampp\htdocs\Met-Ops`. The `.git` directory and Git executable were unavailable, so branch, commit, modified-file, and untracked-file status could not be established. This audit added only the four requested documentation reports; no application source was changed.
- Entry points include `index.php`, `frontend/login.php`, `frontend/dashboard.php`, Invoice Preparation, Sales Order Preparation, and their `backend/controllers` POST endpoints.
- The application database bootstrap is `backend/core/database.php`; it defaults to `127.0.0.1`, database `metfood_qb`, user `root`, and an empty password unless environment variables override those values.
- Read-only production preflight returned `metfood_qb` on `10.4.32-MariaDB`. A later stable read-only snapshot found 45 invoices (19 with local `finalized_at`), 104 invoice lines, 1 Sales Order (Draft and unnumbered), and 26 customer price rows. Invoice `status='Draft'` is the QuickBooks submission state in this design; local completion is represented separately by `finalized_at`.
- That snapshot found no duplicate invoice numbers, duplicate active invoices, orphaned invoice product references, negative invoice amounts, or invoice line amount arithmetic mismatches. These checks do not establish correctness of every posted tax amount or operational report.
- README explicitly states the Web Connector and qbXML integration is not implemented or verified. Database objects with QB-related names are not evidence of a working connector.

## Readiness scorecard

Scores reflect the evidence in this audit, not feature presence alone.

| Requirement | Priority | Score / 10 | Verification status | Integration blocker |
|---|---|---:|---|---|
| Invoice Preparation | Critical | 8 | PASS for authenticated mixed-unit QA path; broad product/error matrix not run | No |
| Save Invoice Draft | High | 8 | PASS for authenticated save and persisted-value checks | No |
| Finalize Invoice | Critical | 7 | PASS for QA finalization; role approval policy unresolved | Yes |
| Invoice Void | Critical | 7 | PASS for authorization; standalone void edge matrix partly untested | No |
| Void & Copy | Critical | 9 | PASS including controlled failure rollback | No |
| LF Invoice numbering | Critical | 7 | PASS sequential QA numbers and live unique index; concurrent allocation not tested | Yes, until concurrent test |
| Sales Order saving | Critical | 4 | FAIL for transaction readiness: unit conversion and cross-lifecycle issues | Yes |
| Sales Order numbering | Critical | 4 | Verified unique constraint, but manual and nullable with no allocator/policy | Yes |
| Customer pricing | High | 7 | Prior authenticated QA evidence retained; not re-run in this audit | Yes until Sales Order price precedence is decided |
| Box/Packs conversion | Critical | 4 | Invoice PASS; Sales Order FAIL | Yes |
| VAT calculations | Critical | 7 | Unit and mixed-tax tests PASS; no accountant/company acceptance | Yes pending tax sign-off |
| Customer information | Critical | 2 | Live schema present; no customer QB List IDs and incomplete profile fields | Yes |
| Product information | Critical | 3 | 85 active products have QB Code/Description; none have QB List IDs | Yes |
| Database migrations | Critical | 6 | Production fields/tables present; clean schema alone fails Sales Order setup | Yes for clean install; production state compatible |
| Multi-user processing | High | 5 | Locks/unique keys inspected; concurrent requests and stale-edit behavior untested | Yes pending concurrency acceptance |

## Significant findings

### MET-PREQB-001 — Sales Order preparation loses Box/Packs quantity semantics

**Priority:** Critical  
**Affected module:** Sales Order Preparation  
**Affected source files:** `frontend/sales_order_preparation.php:27-36`; `backend/controllers/sales_order_save.php:77-98`  
**Database objects:** `withdrawal_items.unit`, `products.packs_per_box`, `sales_order_items.ordered_quantity`, `sales_order_items.u_m`; the Sales Order schema has no source-unit snapshot.  
**Evidence:** Authenticated QA HTTP rendering showed source Box 2 / Packs 5, product U/M `PK`, and `packs_per_box=12` became Sales Order 2 PK / 5 PK. Invoice QA saved 24 / 5 for the equivalent source. The Sales Order query uses `wi.quantity` and `p.u_m`; it does not use `wi.unit` or `packs_per_box`.  
**Current behavior:** Sales Order Preparation copies withdrawal quantity and product-master U/M without preserving or converting the selected withdrawal unit.  
**Expected behavior:** Apply an owner-approved unit model that preserves Packs as 5 PK and converts Box 2 to the configured base quantity (24 PK in the QA fixture), or stores the original selling unit explicitly and maps it correctly.  
**Business impact:** A transmitted Sales Order can state the wrong quantity/unit.  
**Integration impact:** Critical blocker for Sales Order qbXML; may create incorrect order quantities and values.  
**Root cause:** The Sales Order line schema and preparation logic omit the withdrawal unit and conversion rule.  
**Recommended resolution:** Define whether QBO Sales Orders use the product base U/M or original Box/Packs U/M, then implement conversion/snapshot behavior and migrate/validate Sales Order lines.  
**Implementation complexity:** Medium.  
**Acceptance criteria:** Mixed Box/Packs test lines match approved conversion rules in the form, saved rows, reopen, and generated QBO transaction mapping; no second conversion occurs.  
**Verification status:** Confirmed.

### MET-PREQB-002 — An active finalized Invoice and Sales Order can exist for one withdrawal

**Priority:** Critical  
**Affected module:** Invoice/Sales Order lifecycle  
**Affected source files:** `frontend/sales_order_preparation.php:5-44`; `backend/controllers/sales_order_save.php:20-24, 96-99`; `frontend/invoice_preparation.php:41-57`  
**Database objects:** `invoices.active_withdrawal_id`, `sales_orders.withdrawal_id`; each is unique within its own table, but no cross-table exclusion/link exists.  
**Evidence:** In QA, after finalizing the active invoice, an authenticated Sales Order save for the same withdrawal returned HTTP 302 and persisted. A read-only QA check then found one active finalized Invoice/Sales Order overlap. Production had no finalized overlap in the audit snapshot, but did have one active invoice/Sales Order overlap.  
**Current behavior:** Sales Order Preparation/save reject cancelled withdrawals but do not reject finalized-invoice withdrawals; Invoice Preparation also does not prevent a Sales Order from remaining active.  
**Expected behavior:** Establish whether a Sales Order is a precursor linked to an Invoice or a mutually exclusive transaction. Prevent or explicitly link the second record and define which transaction is eligible for transmission.  
**Business impact:** Independently transmitting both full transactions can duplicate a sale/order in accounting.  
**Integration impact:** Critical duplicate-transaction and relationship blocker.  
**Root cause:** The two local workflows share only `withdrawal_id`; no Sales Order-to-Invoice lifecycle relationship or cross-workflow guard exists.  
**Recommended resolution:** Get a business decision, then add an enforced status/relationship policy and idempotent eligibility query before enabling either transaction type.  
**Implementation complexity:** Medium to Large.  
**Acceptance criteria:** QA proves disallowed dual eligibility is rejected, or a valid linked Sales Order-to-Invoice workflow produces the expected QBO link and prevents duplicate posting.  
**Verification status:** Confirmed.

### MET-PREQB-003 — Customer and product QuickBooks references are not mapped

**Priority:** Critical  
**Affected module:** Customer/Product Master and Invoice/Sales Order mapping  
**Affected source files:** `frontend/clients.php`; `frontend/products_sites.php`; `backend/controllers/invoice_save.php:59-70`; `backend/controllers/sales_order_save.php:34-40`  
**Database objects:** `clients.qb_list_id`, `products.qb_list_id`, `products.qb_code`, `products.qb_description`, `sales_orders.qb_customer_list_id`, `sales_order_items.qb_item_list_id`.  
**Evidence:** Production read-only snapshot: 0/806 customers had `qb_list_id`; 0/98 active products had `qb_list_id`; 13 active products lacked both QB Code and QB Description. The sales-order save accepts nullable QB List IDs. Customer data also had 648 missing TIN, 305 missing address, and all 806 missing payment terms at that snapshot.  
**Current behavior:** Local records can be prepared with no QBO List IDs; Invoice save enforces an unambiguous QB Code but does not require the QBO List ID. Sales Order lines snapshot nullable item IDs.  
**Expected behavior:** Every transaction eligible for transmission must resolve to one verified QBO customer and item, with required financial customer data and valid mappings.  
**Business impact:** Transactions can be rejected, mapped to the wrong record, or lack required invoice information. Thirteen active products cannot meet the invoice controller's code/description checks.  
**Integration impact:** Absolute Invoice and Sales Order posting blocker.  
**Root cause:** Master records have no populated verified QuickBooks references; active products are not consistently screened for complete invoice mapping.  
**Recommended resolution:** Reconcile customer and item masters against the target company file, store verified List IDs, resolve duplicate/ambiguous names and codes, and block eligibility for incomplete records.  
**Implementation complexity:** Large (data reconciliation plus controls).  
**Acceptance criteria:** All eligible records have one verified QBO mapping; incomplete records are visibly excluded; test mappings are revalidated against Enterprise 24.0.  
**Verification status:** Confirmed.

### MET-PREQB-004 — Sales Orders have no completion state or application number allocator

**Priority:** Critical  
**Affected module:** Sales Order Preparation  
**Affected source files:** `backend/database/migrations/20261019_sales_order_preparation.sql:3-18`; `frontend/sales_order_preparation.php:93-100`; `backend/controllers/sales_order_save.php:37-49, 96`  
**Database objects:** `sales_orders.status` is `ENUM('Draft')`; `sales_orders.so_number` is nullable and unique.  
**Evidence:** Source inspection and live schema show Draft-only lifecycle. Production snapshot contained one Sales Order with no number. Application save requires a manually supplied number but does not generate one.  
**Current behavior:** Every Sales Order remains a local Draft; there is no approved/completed state or transaction eligibility control. Numbers are user-entered.  
**Expected behavior:** A defined, stable, unique number and explicit business approval/completion state must gate any future transmission.  
**Business impact:** Drafts cannot be safely distinguished from approved customer commitments; a blank or changed number weakens traceability.  
**Integration impact:** Critical blocker under the brief's eligibility rules.  
**Root cause:** The feature was implemented as a local draft preparation workflow only.  
**Recommended resolution:** Define approval roles and status transitions, number format/allocator, edit locks, and an auditable integration eligibility rule.  
**Implementation complexity:** Medium.  
**Acceptance criteria:** Drafts never transmit; approved orders have one stable unique number, required customer/product/unit/price data, and protected state.  
**Verification status:** Confirmed.

### MET-PREQB-005 — A clean install from `schema.sql` omits Sales Order tables

**Priority:** Critical  
**Affected module:** Database bootstrap / Sales Order Preparation  
**Affected source files:** `backend/database/schema.sql`; `backend/database/migrations/20261019_sales_order_preparation.sql`; `README.md:29-45, 69`  
**Database objects:** `sales_orders`, `sales_order_items`.  
**Evidence:** The isolated QA database was created from `schema.sql`; the first schema check failed with MariaDB error 1146 because `sales_orders` did not exist. Applying the Sales Order migration created both tables and enabled the authenticated workflow. README's XAMPP install step imports only `schema.sql`; Sales Order is listed under the existing-database migration instructions.  
**Current behavior:** A fresh database using only the documented import cannot run Sales Order Preparation. Production happens to have both tables.  
**Expected behavior:** Fresh-install schema or setup documentation must include every required migration before enabling the related feature.  
**Business impact:** New/rebuilt installations fail on a critical workflow.  
**Integration impact:** Prevents reproducible QA and deployment of Sales Order integration.  
**Root cause:** The additive Sales Order DDL exists only in a migration, not the bootstrap schema; clean-install instructions do not apply it.  
**Recommended resolution:** Add Sales Order tables to bootstrap schema or clearly define and test a complete clean-install migration sequence.  
**Implementation complexity:** Small to Medium.  
**Acceptance criteria:** A clean database can be built from documented steps and passes Invoice and Sales Order smoke tests without manual discovery of missing tables.  
**Verification status:** Confirmed.

### MET-PREQB-006 — Concurrent edits can silently overwrite newer transaction values

**Priority:** High  
**Affected module:** Invoice and Sales Order editing  
**Affected source files:** `backend/controllers/invoice_save.php:25-30, 142-176`; `backend/controllers/sales_order_save.php:21-24, 96-98`  
**Database objects:** `invoices.updated_at`, `sales_orders.updated_at`, child line tables.  
**Evidence:** Saves lock a row with `FOR UPDATE`, then replace invoice/Sales Order lines. No submitted version or `updated_at` comparison is checked.  
**Current behavior:** Simultaneous saves serialize at the database; a later stale form can overwrite the earlier save without a conflict message.  
**Expected behavior:** Stale edits should be detected or explicitly resolved for two to four concurrent employees.  
**Business impact:** Lost prices, quantities, tax choices, or Sales Order changes.  
**Integration impact:** The transmitted values may differ from what the employee believes was approved.  
**Root cause:** Row locking prevents some race conditions but does not provide optimistic concurrency/stale-form detection.  
**Recommended resolution:** Add a version/update token and reject stale submissions, with an audit trail and reload/review path.  
**Implementation complexity:** Medium.  
**Acceptance criteria:** Two independent sessions editing the same transaction cannot silently overwrite one another; conflict tests preserve the first committed version.  
**Verification status:** Projected from source; concurrent test not executed.

### MET-PREQB-007 — Database and session security rely on unsafe defaults

**Priority:** High  
**Affected module:** Application security / database access  
**Affected source files:** `backend/core/database.php:5-9`; `backend/config/app.php:4-5`  
**Database objects:** Application database account and PHP session cookies.  
**Evidence:** The audit connection resolved to `root@localhost`; no `WQ_DB_*` variables were set in the audit CLI environment, so source defaults selected root/empty password. The authenticated QA HTTP response emitted a PHP session cookie without `HttpOnly`, `Secure`, or `SameSite` attributes. Production Apache-specific environment overrides were not independently inspected.  
**Current behavior:** Application can fall back to an unrestricted database account; session cookie hardening is not configured by application code.  
**Expected behavior:** Dedicated least-privilege runtime DB account, secrets outside source defaults, HTTPS for LAN access, and explicit session cookie flags set before `session_start()`.  
**Business impact:** Compromise of an application account/session could expose or alter financial records.  
**Integration impact:** Increases risk for external transaction preparation and credentials/session handling.  
**Root cause:** Development-friendly database defaults and PHP session defaults.  
**Recommended resolution:** Require environment configuration in deployed mode, grant only required table permissions, set HttpOnly/SameSite and Secure when HTTPS is enabled, and verify Apache's effective configuration.  
**Implementation complexity:** Small to Medium.  
**Acceptance criteria:** Runtime identity is a scoped service account; no blank-password fallback; response cookies have approved flags; HTTPS access and session tests pass.  
**Verification status:** Confirmed for audit CLI and isolated HTTP server; production Apache override not tested.

### MET-PREQB-008 — Tax features are intentionally limited and lack business sign-off evidence

**Priority:** Medium  
**Affected module:** Invoice financial calculation/printing  
**Affected source files:** `backend/core/invoice_print.php:102-205`; `backend/controllers/invoice_save.php:72-77`; `README.md:77`  
**Database objects:** `invoices.print_*`, `invoice_items.tax_code`, `invoice_items.print_type`.  
**Evidence:** `tests/invoice_print_test.php` passed; QA mixed Tax/Non invoice saved subtotal 2,800.00, VAT 257.14, non-VAT sales 400.00, total due 2,800.00. The helper deliberately rejects Discount VAT mode and discounts; README records the workbook calculation limitation. No accountant sign-off or tax authority comparison was available.  
**Current behavior:** Supported Regular/Non-VAT/Zero Rated paths calculate and save snapshots; unsupported Discount paths are rejected.  
**Expected behavior:** Business-approved tax rules and accepted edge cases documented before relying on those totals in QBO.  
**Business impact:** Unsupported discounts cannot be processed; unreviewed tax assumptions could produce inaccurate values.  
**Integration impact:** Tax code and total mapping must match the company file and approved local policy.  
**Root cause:** Known spreadsheet inconsistencies and no supplied formal tax acceptance evidence.  
**Recommended resolution:** Obtain finance sign-off for all supported tax/EWT cases and explicitly scope discounts until a verified formula is approved.  
**Implementation complexity:** Medium.  
**Acceptance criteria:** Reconciled test vectors and signed business rules cover each permitted tax and withholding mode; unsupported inputs remain blocked.  
**Verification status:** Calculation tests PASS; business sign-off NOT TESTED.

### MET-PREQB-009 — Sales Order preparation defaults to product-master price

**Priority:** High (pending pricing-policy confirmation)  
**Affected module:** Sales Order Preparation / customer pricing  
**Affected source files:** `frontend/sales_order_preparation.php:27-36`; `backend/core/invoice_pricing.php:13-58`  
**Database objects:** `products.default_price`; `customer_product_prices`; `sales_order_items.rate`.  
**Evidence:** Sales Order initialization reads `products.default_price`; it does not call the customer-price resolver. Production contained 26 customer-specific price rows at the read-only snapshot. This audit did not exercise a customer-price versus default-price conflict on a newly created Sales Order.  
**Current behavior:** New Sales Order lines start at the product-master default; employees can manually edit and save the rate.  
**Expected behavior:** If approved business policy says Sales Orders use customer/product/unit pricing, the draft should apply that price source and save its accepted value.  
**Business impact:** A Sales Order may begin with a generic rate instead of an agreed customer rate.  
**Integration impact:** A locally saved rate can be transmitted accurately but still be the wrong intended rate.  
**Root cause:** Customer-specific price lookup is implemented for Invoice Preparation, not the Sales Order creation path.  
**Recommended resolution:** Confirm price precedence for Sales Orders; if applicable, share the resolver using the approved order U/M and retain a source/version snapshot.  
**Implementation complexity:** Small to Medium.  
**Acceptance criteria:** QA with different default/customer rates proves selected source, manual override, save/reopen preservation, and correct U/M matching.  
**Verification status:** Source-confirmed behavior; business requirement/test NOT TESTED.

### MET-PREQB-010 — Invoice finalization has no role-specific authorization policy

**Priority:** High (policy decision required)  
**Affected module:** Invoice finalization  
**Affected source files:** `backend/controllers/invoice_save.php:4-8, 180-188`; `frontend/invoice_preparation.php:556-563`; `backend/core/auth.php:4-16`  
**Database objects:** `employees.role`; no finalization permission or approval role field.  
**Evidence:** The controller calls `require_login()` and CSRF verification; it does not require Admin or a dedicated finalize permission. The page presents the Finalize action to any authenticated user allowed into Invoice Preparation.  
**Current behavior:** Any authenticated employee can submit the finalize action, subject to data validation and transaction locking. Void/void-copy, by contrast, require Admin.  
**Expected behavior:** Owner-approved role policy should identify who may mark a financial transaction locally complete before any QBO eligibility is granted.  
**Business impact:** If local finalization is intended as finance approval, an ordinary employee can perform it.  
**Integration impact:** Unapproved transactions could become eligible if future logic equates `finalized_at` with transmission approval.  
**Root cause:** Local finalization has no separate authorization rule or documented approval policy.  
**Recommended resolution:** Decide whether all employees may finalize; if not, implement a specific permission and audit it. Keep finalization distinct from external transmission status.  
**Implementation complexity:** Small to Medium.  
**Acceptance criteria:** Documented role matrix is enforced on both UI and controller; direct unauthorized POST is denied; allowed finalization remains transactional.  
**Verification status:** Source-confirmed access rule; business appropriateness NOT TESTED.

## Direct answers and decision

The local Invoice lifecycle is reasonably strong for single-user draft/finalize/correct operations and passed the core isolated HTTP run. Void & Copy was atomic under the injected failure. LF numbering has an application lock and database uniqueness, but a concurrent invoice-creation test was not run. Sales Orders are saved/reopened, but their units, prices, number policy, approval lifecycle, and relationship to Invoices are not adequate for safe posting. Saved invoice financial snapshots and line arithmetic are internally consistent in the audited data; tax correctness has not received independent finance approval.

Customer/product records are not mapping-ready. The production schema contains the key migration columns and indexes, but migration execution history cannot be proven because there is no migration ledger. The clean-install schema is incomplete for Sales Orders. Two to four employees cannot yet be claimed safe from lost updates because stale-form conflict behavior and concurrent transaction creation were not exercised.

**Decision: NOT READY.** Do not enable Invoice or Sales Order transmission against production. Resolve findings 001–005 first, then address concurrency and runtime security, map master data, obtain tax sign-off, and repeat the acceptance suite in an isolated environment. This decision concerns readiness to develop a controlled connector, not production QuickBooks synchronization.
