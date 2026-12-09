# MET-OPS Pre-QuickBooks Remediation Roadmap

This roadmap is a proposal based on the audit findings. No fixes or production migrations were applied. Phase A items should be completed and re-tested before connector development proceeds against business transactions.

## Phase A — Critical integration blockers

### A1. Correct Sales Order Box/Packs quantity and U/M semantics

- **Finding:** MET-PREQB-001 — Critical, confirmed.
- **Proposed correction:** Define whether QBO order lines represent base packs or original withdrawal units. Then carry the source unit into Sales Order preparation/storage, apply `packs_per_box` exactly once where required, and display/reopen the chosen unit accurately.
- **Affected files:** `frontend/sales_order_preparation.php`; `backend/controllers/sales_order_save.php`; `backend/database/schema.sql`; `backend/database/migrations/` (new migration if needed).
- **Database impact:** Add a Sales Order source-unit snapshot or equivalent; preserve existing records and define a safe backfill policy. Do not infer historical units where none were recorded.
- **Dependencies:** Business decision on QBO item U/M and whether Sales Order quantities use base units; active products need valid conversion values.
- **Complexity:** Medium.
- **Business benefit:** Correct customer order quantities and prevent Box/Packs multiplication errors.
- **Acceptance criteria:** Authenticated QA create/save/reopen tests cover Box only, Packs only, mixed lines, missing conversion factor, and product changes; stored quantity/U/M matches approved examples (2 Box at 12 packs = 24 PK; 5 Packs = 5 PK, if base-PK policy is approved).

### A2. Define and enforce Invoice/Sales Order relationship and transmission eligibility

- **Finding:** MET-PREQB-002 — Critical, confirmed.
- **Proposed correction:** Decide whether an Invoice and Sales Order may coexist for one withdrawal. If the SO is invoiced, persist an explicit relation and map the Invoice to the QuickBooks Sales Order; otherwise enforce mutual exclusion. Define how void/copy affects eligibility.
- **Affected files:** `frontend/invoice_preparation.php`; `frontend/sales_order_preparation.php`; `backend/controllers/invoice_save.php`; `backend/controllers/sales_order_save.php`; `backend/controllers/invoice_correction.php`; database schema/migrations.
- **Database impact:** Likely add a transaction relationship/state and constraints or a cross-workflow eligibility table. No production DDL until design and migration plan are approved.
- **Dependencies:** Business workflow and QuickBooks order-to-invoice behavior decision.
- **Complexity:** Large.
- **Business benefit:** Prevent duplicate independent transactions and preserve traceability from customer order to billing.
- **Acceptance criteria:** Tests prove either mutual exclusion or correct linked SO-to-Invoice flow; duplicate posting is prevented under sequential and concurrent requests; void/replacement maintains the link and history.

### A3. Reconcile and gate customer/product QuickBooks mappings

- **Finding:** MET-PREQB-003 — Critical, confirmed.
- **Proposed correction:** Reconcile customers/products to the actual Enterprise 24.0 company file; populate one verified List ID per record; repair the 13 active products without QB Code/Description; exclude incomplete references from invoice/SO eligibility. Define unique checks for customer and item List IDs.
- **Affected files:** `frontend/clients.php`; `frontend/products_sites.php`; `backend/controllers/invoice_save.php`; `backend/controllers/sales_order_save.php`; mapping/import workflows; schema/migrations.
- **Database impact:** Populate master data only from an approved mapping project; add uniqueness/validation after duplicate checks. Snapshot resolved external IDs at transmission time (and preserve the exact request/response reference used).
- **Dependencies:** Access to the correct QBO company file and authoritative customer/item lists; approval of TIN/address/terms requirements.
- **Complexity:** Large.
- **Business benefit:** Prevents rejected transactions and wrong-customer/item posting.
- **Acceptance criteria:** Every eligible record resolves to exactly one verified customer/item; missing, duplicate, or ambiguous IDs block transmission; test IDs are validated against the target file.

### A4. Establish Sales Order approval, numbering, and edit-lock policy

- **Finding:** MET-PREQB-004 — Critical, confirmed.
- **Proposed correction:** Define approval/completion states, approver roles, SO number format/allocator, when numbers become immutable, and the specific state that permits transmission. Do not treat Draft as approved.
- **Affected files:** `backend/database/migrations/20261019_sales_order_preparation.sql`; `frontend/sales_order_preparation.php`; `backend/controllers/sales_order_save.php`; `frontend/withdrawals.php`; authorization helpers.
- **Database impact:** Extend Sales Order status/lifecycle and possibly number-allocation structures; retain draft history and enforce SO number uniqueness.
- **Dependencies:** Business approval and numbering policy; A2 relationship decision.
- **Complexity:** Medium.
- **Business benefit:** Reliable order references and clear separation of unfinished drafts from customer-approved commitments.
- **Acceptance criteria:** Drafts cannot transmit; approved orders have a stable unique number, approver/time, validated data, and ordinary editing is locked or version-controlled.

### A5. Make clean-install schema complete and reproducible

- **Finding:** MET-PREQB-005 — Critical, confirmed.
- **Proposed correction:** Include Sales Order tables in the clean bootstrap schema or publish and test a complete clean-install sequence that applies required migrations after schema import. Add migration-version tracking and document upgrade support.
- **Affected files:** `backend/database/schema.sql`; `backend/database/migrations/20261019_sales_order_preparation.sql`; `README.md`; optional migration runner.
- **Database impact:** Future bootstrap/migration changes only; no production alteration required for this correction if live objects remain correct.
- **Dependencies:** Resolve SO fields/status from A1/A4 before finalizing schema.
- **Complexity:** Small to Medium.
- **Business benefit:** Repeatable QA and deployment; fewer environment-specific missing-table failures.
- **Acceptance criteria:** Build an empty isolated database from documented steps, apply migrations once, verify all application queries, and rerun safely according to the chosen migration policy.

## Phase B — High-priority stabilization

### B1. Add stale-edit conflict detection and test real concurrent sessions

- **Finding:** MET-PREQB-006 — High, projected from source.
- **Proposed correction:** Add a version or `updated_at` token to invoice/SO forms and reject stale saves. Keep `FOR UPDATE` and unique keys. Test simultaneous invoice numbering, SO numbering, correction, and line edits using independent authenticated sessions.
- **Affected files:** `backend/controllers/invoice_save.php`; `backend/controllers/sales_order_save.php`; invoice/SO forms; relevant schema/migrations.
- **Database impact:** Add a version column only if current timestamps do not provide a sufficiently precise and reliable compare token; preserve auditability.
- **Dependencies:** A4 lifecycle and number allocation design.
- **Complexity:** Medium.
- **Business benefit:** Avoids silent lost prices, quantities, tax codes, or customer changes for 2–4 concurrent employees.
- **Acceptance criteria:** Concurrent stale forms return a conflict response and never overwrite a newer committed version; independent request tests prove unique numbers and single active eligible transaction.

### B2. Harden runtime DB credentials and session cookies

- **Finding:** MET-PREQB-007 — High.
- **Proposed correction:** Require explicit DB environment configuration in deployed mode; use a dedicated MariaDB service account limited to necessary operations. Set session cookie `HttpOnly`, `SameSite`, and `Secure` (when HTTPS is enabled) before session start; configure LAN HTTPS and verify the Apache process settings.
- **Affected files:** `backend/core/database.php`; `backend/config/app.php`; deployment configuration/docs.
- **Database impact:** Create/grant a least-privilege application account through an approved DBA deployment plan; no schema change.
- **Dependencies:** Apache/XAMPP deployment owner and TLS certificate/network configuration.
- **Complexity:** Small to Medium.
- **Business benefit:** Reduces the impact of compromised application credentials or browser sessions.
- **Acceptance criteria:** App refuses empty-password/root defaults in production mode; runtime reports scoped identity; cookie flags and HTTPS verified on Apache; login/CSRF/session tests pass.

### B3. Specify Sales Order price source

- **Finding:** MET-PREQB-009 — High, projected pending pricing policy.
- **Proposed correction:** Decide whether Sales Order preparation should apply customer/product/unit prices. Current initialization reads `products.default_price` and does not call the customer-price resolver. If customer prices apply, use the approved unit and price precedence, and retain the accepted rate as an order snapshot.
- **Affected files:** `frontend/sales_order_preparation.php`; `backend/core/invoice_pricing.php` or a shared price resolver; `backend/controllers/sales_order_save.php`.
- **Database impact:** Existing Sales Order `rate` stores a local snapshot; schema changes may be needed only if price provenance/version is required.
- **Dependencies:** Pricing policy; A1 unit model; customer price master quality.
- **Complexity:** Small to Medium.
- **Business benefit:** Avoids preparing orders at generic catalog prices when the customer has an approved negotiated price.
- **Acceptance criteria:** Distinct default/customer prices in QA prove correct source, user override behavior, and saved-price preservation on reopen.

### B4. Set and enforce Invoice finalization permissions

- **Finding:** MET-PREQB-010 — High, access rule confirmed; business policy unresolved.
- **Proposed correction:** Decide whether ordinary employees may locally finalize invoices. If finalization is finance/manager approval, add a dedicated permission/role check to both the UI and controller. Do not use local finalization as proof of QBO transmission.
- **Affected files:** `backend/controllers/invoice_save.php`; `frontend/invoice_preparation.php`; `backend/core/auth.php`; employee permission schema/migrations if a dedicated permission is selected.
- **Database impact:** None if an existing role is sufficient; otherwise an additive permission definition/assignment only.
- **Dependencies:** Owner-approved financial approval matrix and A4 Sales Order approval policy.
- **Complexity:** Small to Medium.
- **Business benefit:** Ensures only approved staff can make a transaction locally complete and eligible for the next workflow stage.
- **Acceptance criteria:** Both browser action visibility and direct POST enforce the same policy; authorized and unauthorized role tests pass and record attribution.

## Phase C — Integration preparation

### C1. Approve tax and invoice mapping rules

- **Finding:** MET-PREQB-008 — Medium; calculations tested, business approval missing.
- **Proposed correction:** Finance owner signs off the supported Regular, Non-VAT, Zero Rated, tax-code, withholding, rounding, and date scenarios. Keep discounts blocked until the workbook/business formula is verified.
- **Affected files:** `backend/core/invoice_print.php`; `backend/controllers/invoice_save.php`; invoice forms and tests; QBO mapping documentation.
- **Database impact:** None unless a tax-rule version or snapshot is required by policy.
- **Dependencies:** Finance/accounting review and representative company-file transactions.
- **Complexity:** Medium.
- **Business benefit:** Establishes that stored totals and QBO tax codes represent approved accounting policy.
- **Acceptance criteria:** Independent hand-calculated vectors reconcile to saved totals and test transactions; unsupported scenarios remain rejected.

### C2. Define transmission idempotency, uncertainty, and post-send correction lifecycle

- **Finding:** Future integration requirement; related to MET-PREQB-002/003/004.
- **Proposed correction:** During connector design, define pending/processing/succeeded/rejected/uncertain states, idempotency keys, immutable request/response storage, and reconciliation before retry. After a transaction is sent or its result is uncertain, lock ordinary edits/void/copy/repricing until QBO state is resolved. Use external corrective transactions when required; do not locally rewrite a sent document.
- **Affected files:** Future connector/controller/service and approved schema migrations; current `invoice_save.php`, `invoice_correction.php`, and `sales_order_save.php` lifecycle gates will need coordinated integration changes.
- **Database impact:** Only add reviewed integration state/reference/event structures after ownership of the existing unused QB/export tables is established.
- **Dependencies:** QBO company-file acceptance, A2 workflow relation, mapping IDs, and business correction policy.
- **Complexity:** Large.
- **Business benefit:** Prevents duplicate, lost, or silently altered external accounting transactions.
- **Acceptance criteria:** Simulated accepted/rejected/timeout/uncertain responses reconcile by stable key; retries do not duplicate; edits and corrections are safely gated; audit evidence is retained.

### C3. Resolve transaction external-reference snapshot policy and existing DB object ownership

- **Finding:** MET-PREQB-003 and schema drift assessment.
- **Proposed correction:** Define whether resolved customer/item List IDs are snapshotted on approved transactions or captured immutably per send attempt. Identify and document the eight live QB/export/staging tables absent from `schema.sql`; determine whether each is legacy, externally managed, or planned. Do not delete or activate them without ownership review.
- **Affected files:** `backend/database/schema.sql`; `backend/database/metfood_qb.sql`; migration docs; future connector source.
- **Database impact:** Potential snapshot columns/indexes after design; inventory only until approved.
- **Dependencies:** DBA and integration owner review of the actual QBO file and existing table provenance.
- **Complexity:** Medium.
- **Business benefit:** Prevents mapping drift and accidental schema loss during deployment.
- **Acceptance criteria:** Mapping policy documented; every live table has an owner/purpose/retention rule; deployment schema diff is reviewed and reproducible.

## Phase D — Optional, evidence-based improvements

### D1. Add a migration ledger and deployment schema-diff check

- **Finding:** Schema assessment, no migration tracking table.
- **Proposed correction:** Track applied migration identifiers/checksums and provide a read-only deployment preflight that reports missing/extra columns and indexes.
- **Affected files:** Future migration runner, `backend/database/migrations/`, install/upgrade documentation.
- **Database impact:** One migration ledger table; does not alter business records.
- **Dependencies:** A5 clean-install sequencing and DBA approval.
- **Complexity:** Medium.
- **Business benefit:** Makes existing/new environment state auditable.
- **Acceptance criteria:** Fresh and upgrade QA runs show expected migration versions and fail clearly on partial/conflicting states.

### D2. Document local finalization separately from QuickBooks status

- **Finding:** Current architecture observation.
- **Proposed correction:** Keep `finalized_at/by` as local transaction completion and use a separately named, documented integration status for QBO transmission. Do not infer that printing or local finalization means successful QBO posting.
- **Affected files:** Invoice/Sales Order UI, help/docs, future connector status model.
- **Database impact:** None immediately; future integration status may reuse a reviewed column/state design.
- **Dependencies:** C2 lifecycle design.
- **Complexity:** Small.
- **Business benefit:** Prevents employees and reports from confusing locally finalized transactions with externally posted transactions.
- **Acceptance criteria:** UI/report labels and state transitions distinguish draft, locally approved, queued, confirmed, rejected, and uncertain outcomes.

## Suggested order

1. Obtain business decisions for Sales Order units, Invoice/SO linking, order approval/numbering, and pricing precedence.
2. Fix and QA Sales Order units and prevent unintended dual Invoice/SO eligibility.
3. Complete master-data mapping and block incomplete records.
4. Complete clean-install schema/migration sequencing and migration tracking plan.
5. Add stale-edit detection, use a least-privilege app account, and harden sessions/HTTPS.
6. Get finance sign-off and run the broader isolated acceptance matrix, including concurrency and controlled failures.
7. Only then design a nonproduction connector against the verified company file. Production synchronization requires separate QBO company-file acceptance, reconciliation, recovery, and project-owner approval.
