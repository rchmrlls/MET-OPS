# Local Stabilization Migration Notes

## Clean install

`backend/database/schema.sql` now defines `sales_orders` and `sales_order_items`, including Draft/Finalized state, `lock_version`, and nullable `source_unit`, `source_quantity`, and `conversion_factor`. Invoices include `lock_version`.

## Existing install

After the existing Sales Order tables and invoice unit migrations are present, review and schedule `backend/database/migrations/20261207_local_stabilization.sql` for a backed-up non-production database first. It adds invoice and SO versions, SO finalization metadata/state, and nullable quantity snapshots. It does not populate historical snapshots, rewrite prices or quantities, or assign SO numbers.

The migration is additive to data, but DDL is not transactional on the target MariaDB version. Take a verified backup and check each column/constraint before retrying after a partial failure. This migration was not applied to production or to the legacy upgrade path during this pass.

## Sales Order numbering

Set `WQ_SO_NUMBER_PREFIX`, `WQ_SO_NUMBER_SEPARATOR`, `WQ_SO_NUMBER_PADDING`, and `WQ_SO_NUMBER_START` only after the business approves a format and starting sequence. No production default was configured. QA example values may be `SO`, empty separator, `6`, `1`; do not treat these as approved production values. Existing manually entered SO numbers remain unchanged.
