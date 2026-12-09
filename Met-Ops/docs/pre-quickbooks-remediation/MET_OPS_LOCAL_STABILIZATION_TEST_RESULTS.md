# Local Stabilization Test Results

## Passed

- PHP lint: `backend/controllers/sales_order_save.php`, `backend/controllers/invoice_save.php`, `backend/controllers/invoice_correction.php`, `frontend/sales_order_preparation.php`, `frontend/invoice_preparation.php`, and `frontend/invoices.php`.
- `tests/invoice_print_test.php`: passed (invoice print calculations and customer snapshots).
- `qa/historical-pricing/run_lookup_fixtures.php`: passed (15 fixtures).
- Fresh schema import into `met_ops_so_stabilization_qa`: passed on MariaDB 10.4.32. Confirmed the SO table and invoice lock version column.

## Not run / not passed

- Authenticated UI/HTTP workflow and role matrix.
- Simultaneous save/finalize, stale requests, and concurrent SO number allocation using multiple PHP workers.
- Void and Void & Copy regression under stale edits.
- SO pricing hierarchy behavioral fixtures and saved-rate reopen test.
- Box/Packs quantity snapshot, manual adjustment, missing-factor review, and finalization behavior.
- Upgrade migration on a representative pre-change database.
- Full affected-PHP lint sweep and browser JavaScript validation.

These checks are acceptance requirements still outstanding; this report does not claim full Phase 1 verification.
