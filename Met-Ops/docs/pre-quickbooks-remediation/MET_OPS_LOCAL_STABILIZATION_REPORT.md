# MET-OPS Local Stabilization Report

## Status

Phase 1 implementation is partial. No production database migration, Sales Order numbering, or transaction update was performed. The prior separately authorized product deactivation is outside this change.

## Implemented in this pass

- Added invoice `lock_version` to the clean schema and an additive upgrade migration.
- Invoice saves compare the posted version while holding the invoice row lock and increment it in the same transaction. Invoice correction forms carry the version; voiding increments it atomically.
- Added Sales Order `Draft` and `Finalized` lifecycle fields and version checks. The Finalize POST validates and stores the submitted draft before locking it. Employee and Admin use the existing authenticated controller path.
- Added a separately configured SO allocator using `WQ_SO_NUMBER_PREFIX`, `WQ_SO_NUMBER_SEPARATOR`, `WQ_SO_NUMBER_PADDING`, and `WQ_SO_NUMBER_START`. With no prefix configured, drafts may remain unnumbered and finalization requires a configured or manually entered number. Existing numbers are not rewritten.
- New Sales Order source snapshots use the withdrawal's Box/Packs quantity, the configured pack factor, and shared customer/history pricing. The product default price is not used as the automatic SO rate.
- Added Sales Order tables and new columns to the clean-install schema, and documented the additive upgrade migration.

## Not complete / not accepted

- Sales Order page opening still creates a draft record. The brief requires first persistence on Save; this needs a further controller/view refactor.
- SO pricing does not yet have the invoice page's complete safe batched asynchronous customer/history refresh when the customer or product changes. Saved rates remain stored, but the full hierarchy refresh behavior is not complete.
- Source snapshots are not yet bound server-side to the exact withdrawal item on every POST. The current form carries the initial snapshot; a server-authoritative association is needed before production deployment.
- Missing Box conversion-factor cases have a finalization guard only when the snapshot is present; a full review workflow and a configurable/verified interpretation of pack-based products remain incomplete.
- Stale-edit UX, direct POST immutability, and complete invoice correction compatibility have not been exercised through authenticated HTTP sessions.
- The allocator has not been exercised under concurrent requests, and its environment settings have not been integrated into a managed production configuration process.
- The legacy upgrade migration has not been run against a representative old-schema QA database. No production migration was run.
- The required resolution matrix, all acceptance tests, concurrency tests, and production readiness gate remain incomplete.

## Database isolation

Created a fresh `met_ops_so_stabilization_qa` database from the updated clean schema on MariaDB 10.4.32. Before creation, confirmed it did not exist. Confirmed `sales_orders` and `invoices.lock_version` exist after import. The prior `met_ops_pre_qb_readiness_qa` database was not modified. A standalone schema retarget file is retained at `qa/met_ops_so_stabilization_qa_schema.sql`.

## Production readiness

Not ready for deployment. Review the outstanding items and business decisions document, finish implementation, then run the full acceptance suite against isolated clean-install and upgrade-path QA databases. Migration instructions are documentation only; do not execute them against production as part of this report.
