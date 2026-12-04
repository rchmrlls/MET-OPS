-- Add the persisted operational state for a successfully saved local Sales Order.
-- Run once per installation after backup; this does not update existing rows.
ALTER TABLE withdrawals
    MODIFY COLUMN status ENUM(
        'Draft',
        'Ready for Invoicing',
        'Invoice Preparation',
        'Invoiced',
        'Sales Order',
        'Cancelled'
    ) NOT NULL DEFAULT 'Draft';
