-- Additive Phase 1 stabilization changes. Apply only after a verified backup.
ALTER TABLE invoices ADD COLUMN lock_version INT UNSIGNED NOT NULL DEFAULT 1 AFTER finalized_by;

ALTER TABLE sales_orders
    MODIFY status ENUM('Draft','Finalized') NOT NULL DEFAULT 'Draft',
    ADD COLUMN finalized_at DATETIME NULL AFTER status,
    ADD COLUMN finalized_by BIGINT UNSIGNED NULL AFTER finalized_at,
    ADD COLUMN lock_version INT UNSIGNED NOT NULL DEFAULT 1 AFTER finalized_by,
    ADD CONSTRAINT fk_sales_orders_finalized_by FOREIGN KEY (finalized_by) REFERENCES employees(id) ON DELETE RESTRICT;

ALTER TABLE sales_order_items
    ADD COLUMN source_unit VARCHAR(10) NULL AFTER ordered_quantity,
    ADD COLUMN source_quantity BIGINT UNSIGNED NULL AFTER source_unit,
    ADD COLUMN conversion_factor INT UNSIGNED NULL AFTER source_quantity;

-- Existing orders remain Draft. Source quantity data is deliberately not inferred.
