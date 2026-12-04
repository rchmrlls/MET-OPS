-- One-time migration for retained voided invoices and atomic replacements.
-- Back up first. This migration intentionally does not alter existing invoice rows.
-- Existing withdrawal_id uniqueness is replaced by uniqueness for non-voided rows.
ALTER TABLE invoices
    ADD COLUMN voided_at DATETIME NULL DEFAULT NULL AFTER finalized_by,
    ADD COLUMN voided_by BIGINT UNSIGNED NULL DEFAULT NULL AFTER voided_at,
    ADD COLUMN void_reason VARCHAR(500) NULL AFTER voided_by,
    ADD COLUMN source_invoice_id BIGINT UNSIGNED NULL AFTER withdrawal_id,
    ADD COLUMN active_withdrawal_id BIGINT UNSIGNED AS (CASE WHEN voided_at IS NULL THEN withdrawal_id ELSE NULL END) PERSISTENT AFTER withdrawal_id;

ALTER TABLE invoices
    ADD KEY idx_invoices_withdrawal (withdrawal_id),
    DROP INDEX withdrawal_id,
    ADD UNIQUE KEY uq_invoices_active_withdrawal (active_withdrawal_id),
    ADD KEY idx_invoices_source_invoice (source_invoice_id),
    ADD KEY idx_invoices_voided_by (voided_by);

ALTER TABLE invoices
    ADD CONSTRAINT fk_invoices_voided_by FOREIGN KEY (voided_by) REFERENCES employees(id) ON DELETE RESTRICT;

ALTER TABLE invoices
    ADD CONSTRAINT fk_invoices_source_invoice FOREIGN KEY (source_invoice_id) REFERENCES invoices(id) ON DELETE RESTRICT;
