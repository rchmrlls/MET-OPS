# MET-OPS Pre-QuickBooks Schema Assessment

**Inspection date:** 2026-12-07  
**Inspection mode:** Production metadata and aggregate SELECTs only; QA DDL/DML was confined to `met_ops_pre_qb_readiness_qa`.

## Database environment

| Item | Observed value |
|---|---|
| Selected production database | `metfood_qb` |
| Database version | `10.4.32-MariaDB` |
| Production connection identity used by audit CLI | `root@localhost` |
| Production schema/data writes by this audit | None |
| Migration tracking table | None found among `schema_migrations`, `migrations`, `migration_log` |
| Candidate QA database before setup | Absent |
| QA database | `met_ops_pre_qb_readiness_qa` (retained, synthetic test data only) |

The app config fallback in `backend/core/database.php` is root with an empty password. No `WQ_DB_*` variables were set in the audit CLI environment. The actual Apache process environment was not independently examined, so its effective connection identity still requires confirmation.

## Checked-in schema and live schema comparison

`backend/database/schema.sql` defines 12 tables. It contains current Invoice correction, unit, print-summary, tax classification, pricing, and local withdrawal fields. It does **not** define `sales_orders` or `sales_order_items`; those are defined by `backend/database/migrations/20261019_sales_order_preparation.sql`.

The live production schema has both Sales Order tables, and the QA run successfully applied the Sales Order migration to a fresh database created from `schema.sql`. Before that migration, the first QA table check produced MariaDB error 1146 (`Table 'met_ops_pre_qb_readiness_qa.sales_orders' doesn't exist`). The Sales Order migration is therefore a real bootstrap prerequisite. README's XAMPP fresh-install step imports `schema.sql`, while the Sales Order DDL appears in the existing-database migration list.

The production database had 22 base tables at the stable metadata snapshot. Ten are outside `schema.sql`: `product_mapping_import_stage`, `qbwc_readonly_jobs`, `qbwc_requests`, `qbwc_sessions`, `qb_exports`, `qb_export_attempts`, `qb_export_events`, `qb_export_reference_verifications`, `sales_orders`, and `sales_order_items`. The first eight do not have active application-code references in this checkout; the only QuickBooks status page is wrapped in disabled code. Their owner, data-retention purpose, and compatibility with future integration are not established by this audit. Do not infer connector readiness or delete these tables based on names alone.

No migration ledger exists, so exact migration execution order/history cannot be proven. Presence of current columns/indexes demonstrates structural compatibility for the inspected application paths, not that a documented migration was applied successfully or that every legacy source schema upgrades cleanly.

## Required production objects observed

| Area | Observed live schema support | Assessment |
|---|---|---|
| Customer master | `clients.qb_list_id`, TIN, address, terms, active status | Columns exist; mapping/profile data incomplete. |
| Product master | HT and QB codes/descriptions, `qb_list_id`, U/M, `packs_per_box`, VAT classification, active status | Columns exist; mapping data incomplete. |
| Withdrawal unit | `withdrawal_items.unit` | Present. |
| Invoice lifecycle | Invoice number, memo, `finalized_at/by`, `voided_at/by/reason`, `source_invoice_id`, generated `active_withdrawal_id` | Present. |
| Invoice print/tax snapshots | Print VAT/EWT fields, totals, `printed_at`, line tax and print type | Present. |
| Invoice source unit | `invoice_items.source_unit` | Present. |
| Sales Orders | Header and line tables, customer/product IDs and QB List ID snapshot fields | Present, but only Draft status and lacks source Box/Packs unit snapshot. |
| Customer pricing | `customer_product_prices` with unique customer/product/unit key and version | Present; 26 records in snapshot. |
| Invoice numbering | Unique `invoice_number` key | Present. |
| Active invoice per withdrawal | Unique `active_withdrawal_id` key | Present. |
| Sales Order numbering/relationship | Unique `so_number`; unique `withdrawal_id` | Present, but SO number nullable and no cross-table Invoice/SO exclusivity or link. |

The checked-in bootstrap schema defines unique HT Code and QB Code values. It does not define unique constraints for `clients.qb_list_id` or `products.qb_list_id`, and neither value is currently populated. Integration mapping work must define per-list uniqueness and validation. Invoice records snapshot the local customer/product values and financial amounts, but the invoice header/lines do not snapshot the verified QBO List IDs; Sales Order lines have a nullable `qb_item_list_id` snapshot and Sales Order headers a nullable customer List ID snapshot.

## Production aggregate/data-integrity snapshot

One consistent read-only transaction reported:

| Measure | Result |
|---|---:|
| Customers | 806 |
| Customers with QuickBooks List ID | 0 |
| Customers with TIN | 158 |
| Customers with business address | 501 |
| Customers with payment terms | 0 |
| Active products | 98 |
| Active products with QuickBooks List ID | 0 |
| Active products with QB Code and QB Description | 85 |
| Active products missing QB Code or QB Description | 13 |
| Customer-specific price rows | 26 |
| Invoices / invoice lines | 45 / 104 |
| Locally finalized invoices | 19 |
| Voided invoices | 0 |
| Sales Orders | 1 |
| Sales Orders without a number | 1 |
| Duplicate invoice numbers | 0 |
| Duplicate active invoices per withdrawal | 0 |
| Invoice line amount arithmetic mismatches | 0 |
| Finalized invoices missing the checked number/total/customer-name/line snapshot fields | 0 |

Counts are a snapshot, not a permanent system guarantee. Separate read-only probes changed from 44 to 45 invoices and 18 to 19 finalized invoices during the audit window, indicating production activity between snapshots. No production write was issued by this audit; independent employee activity cannot be ruled out.

## Migration assessment

There are 15 checked-in SQL migration files. Production contains the inspected invoice-number uniqueness, product/site permission objects, memo/print fields, invoice print timestamp, packs-per-box, withdrawal and invoice unit fields, VAT classification, customer price table, Sales Order status value/tables, and invoice void/replacement fields/indexes. The database is structurally compatible with those current source-code queries.

The only migration applied in the fresh isolated audit database was `20261019_sales_order_preparation.sql`, after verifying the active database name and version. It created `sales_orders` and `sales_order_items`. The remaining migration upgrade paths and partial-application states were not replayed because the bootstrap schema already includes most later fields and reapplying one-time ALTER migrations would be invalid. No production migration was applied.

### Known migration/bootstrap gaps

1. Sales Order tables are migration-only, absent from `schema.sql`, and not included in the documented clean-install sequence.
2. There is no database migration ledger; operators must infer state from columns/tables and cannot prove the intended migration sequence.
3. Production has additional QB/export/mapping-stage tables not declared in `schema.sql` and not used by active source-code paths. Their lifecycle and source of truth are unclear.
4. Live data makes customer/product QB mapping requirements unmet even though the columns exist.

## Customer, product, and transaction mapping readiness

- Customer QuickBooks IDs are empty in the snapshot. Customer names exist as local keys, but names alone are not safe cross-system identifiers. TIN/address/payment term completeness is insufficient for assuming complete billing records.
- All active product QB List IDs are empty. Thirteen active products also lack the code/description data used by Invoice Preparation. These products need mapping repair or exclusion before transaction eligibility.
- `sales_orders` and `sales_order_items` store nullable QBO List ID copies, while Invoice header/lines retain local IDs and textual snapshots without QBO List ID snapshots. Connector logic must validate and freeze the resolved external reference for a transmission attempt.
- Sales Order lines do not store the original Box/Packs source unit. The current preparation code supplies the product-master U/M and original quantity without conversion, so the database cannot reconstruct the withdrawal unit after save.
- Invoice transaction snapshots contain prices, amounts, tax selections, product text, source unit, customer details, and financial summary fields. Current aggregate checks found no missing selected snapshot fields on finalized invoices, but no accountant or QuickBooks acceptance validates those values.

## Schema conclusion

The current `metfood_qb` production database has the core columns, indexes, and tables queried by the current Invoice and Sales Order paths; this audit found no clearly absent production migration among the inspected fields. It did not certify every legacy migration path. The bootstrap schema is incomplete for Sales Orders, migration history is untracked, and live QuickBooks mapping data is absent. **Schema readiness for a live integration is NOT READY.**
