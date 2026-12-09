CREATE DATABASE IF NOT EXISTS metfood_qb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE metfood_qb;
CREATE TABLE IF NOT EXISTS employees (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, full_name VARCHAR(150) NOT NULL, username VARCHAR(80) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL, role ENUM('Admin','Employee') NOT NULL DEFAULT 'Employee', active TINYINT(1) NOT NULL DEFAULT 1,
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at DATETIME NULL ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS clients (id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, client_name VARCHAR(180) NOT NULL UNIQUE, qb_list_id VARCHAR(100) NULL, tin VARCHAR(40) NULL, business_address TEXT NULL, payment_terms VARCHAR(100) NULL, active TINYINT(1) NOT NULL DEFAULT 1, created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS sites (id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, site_name VARCHAR(120) NOT NULL UNIQUE, active TINYINT(1) NOT NULL DEFAULT 1) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS employee_permissions (
 employee_id BIGINT UNSIGNED NOT NULL, permission_code VARCHAR(80) NOT NULL, granted_by BIGINT UNSIGNED NULL,
 granted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, PRIMARY KEY(employee_id,permission_code),
 CONSTRAINT fk_ep_employee FOREIGN KEY(employee_id) REFERENCES employees(id) ON DELETE CASCADE,
 CONSTRAINT fk_ep_granted_by FOREIGN KEY(granted_by) REFERENCES employees(id) ON DELETE SET NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS products (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, product_name VARCHAR(255) NOT NULL UNIQUE,
 ht_code VARCHAR(100) NULL, qb_code VARCHAR(100) NULL, ht_description VARCHAR(255) NULL, qb_description VARCHAR(255) NULL,
 item_code VARCHAR(100) NULL, description VARCHAR(255) NULL, u_m VARCHAR(40) NULL,
 default_price DECIMAL(12,2) NULL, kg_per_box DECIMAL(12,3) NULL, packs_per_box INT UNSIGNED NULL, qb_list_id VARCHAR(100) NULL,
 vat_classification VARCHAR(20) NOT NULL DEFAULT 'vatable',
 active TINYINT(1) NOT NULL DEFAULT 1,
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at DATETIME NULL ON UPDATE CURRENT_TIMESTAMP,
 UNIQUE KEY uq_products_ht_code(ht_code), UNIQUE KEY uq_products_qb_code(qb_code)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS withdrawals (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, withdrawal_no VARCHAR(40) NOT NULL UNIQUE, saved_on DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 time_received TIME NULL, pick_up_time TIME NULL, client_id BIGINT UNSIGNED NOT NULL, form_date DATE NOT NULL, po_no VARCHAR(100) NULL,
 internal_note TEXT NULL, status ENUM('Draft','Ready for Invoicing','Invoice Preparation','Invoiced','Sales Order','Cancelled') NOT NULL DEFAULT 'Draft',
 created_by BIGINT UNSIGNED NULL, updated_by BIGINT UNSIGNED NULL, created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at DATETIME NULL ON UPDATE CURRENT_TIMESTAMP,
 INDEX idx_withdrawals_date(form_date), INDEX idx_withdrawals_status(status),
 CONSTRAINT fk_withdrawals_client FOREIGN KEY(client_id) REFERENCES clients(id), CONSTRAINT fk_withdrawals_created FOREIGN KEY(created_by) REFERENCES employees(id) ON DELETE SET NULL,
 CONSTRAINT fk_withdrawals_updated FOREIGN KEY(updated_by) REFERENCES employees(id) ON DELETE SET NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS withdrawal_items (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, withdrawal_id BIGINT UNSIGNED NOT NULL, line_no SMALLINT UNSIGNED NOT NULL, product_id BIGINT UNSIGNED NULL,
 product_name VARCHAR(255) NOT NULL, ht_code VARCHAR(100) NULL, ht_description VARCHAR(255) NULL, quantity BIGINT UNSIGNED NOT NULL, unit VARCHAR(10) NOT NULL DEFAULT 'box', remarks TEXT NULL, created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 UNIQUE KEY uq_withdrawal_line(withdrawal_id,line_no), INDEX idx_wi_product(product_id),
 CONSTRAINT fk_wi_withdrawal FOREIGN KEY(withdrawal_id) REFERENCES withdrawals(id) ON DELETE CASCADE,
 CONSTRAINT fk_wi_product FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE SET NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS invoices (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, withdrawal_id BIGINT UNSIGNED NOT NULL, source_invoice_id BIGINT UNSIGNED NULL, customer_id BIGINT UNSIGNED NOT NULL, customer_name_snapshot VARCHAR(180) NULL, customer_tin_snapshot VARCHAR(40) NULL, customer_address_snapshot TEXT NULL, customer_terms_snapshot VARCHAR(100) NULL, invoice_number VARCHAR(100) NULL, invoice_date DATE NOT NULL,
 po_no VARCHAR(100) NULL, memo TEXT NULL, status ENUM('Draft','Ready','Queued','Processing','Invoiced','Error','Uncertain Result') NOT NULL DEFAULT 'Draft',
 qb_invoice_no VARCHAR(100) NULL, qb_txn_id VARCHAR(100) NULL, submitted_by BIGINT UNSIGNED NULL, submitted_at DATETIME NULL,
 finalized_at DATETIME NULL DEFAULT NULL, finalized_by BIGINT UNSIGNED NULL DEFAULT NULL, lock_version INT UNSIGNED NOT NULL DEFAULT 1,
 voided_at DATETIME NULL DEFAULT NULL, voided_by BIGINT UNSIGNED NULL DEFAULT NULL, void_reason VARCHAR(500) NULL,
 active_withdrawal_id BIGINT UNSIGNED AS (CASE WHEN voided_at IS NULL THEN withdrawal_id ELSE NULL END) PERSISTENT,
 print_vat_mode VARCHAR(20) NULL, print_discount_name VARCHAR(80) NULL, print_ewt_mode VARCHAR(20) NULL, print_subtotal DECIMAL(14,2) NULL, print_discount_amount DECIMAL(14,2) NULL, print_regular_sales DECIMAL(14,2) NULL, print_vat_amount DECIMAL(14,2) NULL, print_zero_rated_sales DECIMAL(14,2) NULL, print_non_vat_sales DECIMAL(14,2) NULL, print_withholding_amount DECIMAL(14,2) NULL, print_total_due DECIMAL(14,2) NULL,
 printed_at DATETIME NULL,
 created_by BIGINT UNSIGNED NULL, updated_by BIGINT UNSIGNED NULL, created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at DATETIME NULL ON UPDATE CURRENT_TIMESTAMP,
 UNIQUE KEY uq_invoices_invoice_number(invoice_number), UNIQUE KEY uq_invoices_active_withdrawal(active_withdrawal_id), INDEX idx_invoices_source_invoice(source_invoice_id),
 CONSTRAINT fk_invoice_withdrawal FOREIGN KEY(withdrawal_id) REFERENCES withdrawals(id), CONSTRAINT fk_invoice_customer FOREIGN KEY(customer_id) REFERENCES clients(id),
 CONSTRAINT fk_invoice_submitted FOREIGN KEY(submitted_by) REFERENCES employees(id) ON DELETE SET NULL, CONSTRAINT fk_invoice_created FOREIGN KEY(created_by) REFERENCES employees(id) ON DELETE SET NULL,
 CONSTRAINT fk_invoice_updated FOREIGN KEY(updated_by) REFERENCES employees(id) ON DELETE SET NULL,
 CONSTRAINT fk_invoices_finalized_by FOREIGN KEY(finalized_by) REFERENCES employees(id) ON DELETE RESTRICT,
 CONSTRAINT fk_invoices_voided_by FOREIGN KEY(voided_by) REFERENCES employees(id) ON DELETE RESTRICT,
 CONSTRAINT fk_invoices_source_invoice FOREIGN KEY(source_invoice_id) REFERENCES invoices(id) ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS invoice_items (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, invoice_id BIGINT UNSIGNED NOT NULL, withdrawal_item_id BIGINT UNSIGNED NULL, source_type ENUM('WITHDRAWAL','ADDITIONAL') NOT NULL DEFAULT 'WITHDRAWAL', source_unit VARCHAR(10) NULL,
 product_id BIGINT UNSIGNED NULL, site_id BIGINT UNSIGNED NULL, product_name VARCHAR(255) NOT NULL, quantity BIGINT UNSIGNED NOT NULL,
 lot_number VARCHAR(100) NULL, item_code VARCHAR(100) NULL, description VARCHAR(255) NULL, u_m VARCHAR(40) NULL, price_each DECIMAL(12,2) NOT NULL DEFAULT 0,
 amount DECIMAL(14,2) NOT NULL DEFAULT 0, tax_code VARCHAR(40) NOT NULL DEFAULT 'Non', print_type VARCHAR(20) NULL, expiration_date DATE NULL,
 price_source ENUM('mfc_entered','quickbooks_pending','quickbooks_verified','explicit_zero','unresolved') NOT NULL DEFAULT 'unresolved',
 created_by BIGINT UNSIGNED NULL, updated_by BIGINT UNSIGNED NULL, created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at DATETIME NULL ON UPDATE CURRENT_TIMESTAMP,
 INDEX idx_invoice_items_invoice(invoice_id), CONSTRAINT fk_ii_invoice FOREIGN KEY(invoice_id) REFERENCES invoices(id) ON DELETE CASCADE,
 CONSTRAINT fk_ii_wi FOREIGN KEY(withdrawal_item_id) REFERENCES withdrawal_items(id) ON DELETE SET NULL,
 CONSTRAINT fk_ii_product FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE SET NULL, CONSTRAINT fk_ii_site FOREIGN KEY(site_id) REFERENCES sites(id) ON DELETE SET NULL,
 CONSTRAINT fk_ii_created FOREIGN KEY(created_by) REFERENCES employees(id) ON DELETE SET NULL, CONSTRAINT fk_ii_updated FOREIGN KEY(updated_by) REFERENCES employees(id) ON DELETE SET NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS sales_orders (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, withdrawal_id BIGINT UNSIGNED NOT NULL UNIQUE,
 customer_id BIGINT UNSIGNED NOT NULL, qb_customer_list_id VARCHAR(100) NULL, so_number VARCHAR(100) NULL,
 sales_order_date DATE NOT NULL, po_no VARCHAR(100) NULL, memo TEXT NULL,
 status ENUM('Draft','Finalized') NOT NULL DEFAULT 'Draft', finalized_at DATETIME NULL, finalized_by BIGINT UNSIGNED NULL,
 lock_version INT UNSIGNED NOT NULL DEFAULT 1, created_by BIGINT UNSIGNED NULL, updated_by BIGINT UNSIGNED NULL,
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at DATETIME NULL ON UPDATE CURRENT_TIMESTAMP,
 UNIQUE KEY uq_sales_orders_so_number (so_number),
 CONSTRAINT fk_sales_orders_withdrawal FOREIGN KEY (withdrawal_id) REFERENCES withdrawals(id),
 CONSTRAINT fk_sales_orders_customer FOREIGN KEY (customer_id) REFERENCES clients(id),
 CONSTRAINT fk_sales_orders_created FOREIGN KEY (created_by) REFERENCES employees(id) ON DELETE SET NULL,
 CONSTRAINT fk_sales_orders_updated FOREIGN KEY (updated_by) REFERENCES employees(id) ON DELETE SET NULL,
 CONSTRAINT fk_sales_orders_finalized_by FOREIGN KEY (finalized_by) REFERENCES employees(id) ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS sales_order_items (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, sales_order_id BIGINT UNSIGNED NOT NULL, line_no SMALLINT UNSIGNED NOT NULL,
 product_id BIGINT UNSIGNED NULL, item_name VARCHAR(255) NOT NULL, item_code VARCHAR(100) NULL, qb_item_list_id VARCHAR(100) NULL,
 site_id BIGINT UNSIGNED NULL, description VARCHAR(255) NOT NULL, ordered_quantity BIGINT UNSIGNED NOT NULL,
 source_unit VARCHAR(10) NULL, source_quantity BIGINT UNSIGNED NULL, conversion_factor INT UNSIGNED NULL,
 lot_number VARCHAR(100) NULL, u_m VARCHAR(40) NULL, rate DECIMAL(12,2) NULL, class_name VARCHAR(100) NULL,
 amount DECIMAL(14,2) NOT NULL, line_status VARCHAR(40) NULL, fulfilled_quantity BIGINT UNSIGNED NULL,
 expiration_date DATE NULL, tax_code VARCHAR(40) NULL, created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at DATETIME NULL ON UPDATE CURRENT_TIMESTAMP, UNIQUE KEY uq_sales_order_line (sales_order_id,line_no),
 CONSTRAINT fk_soi_sales_order FOREIGN KEY (sales_order_id) REFERENCES sales_orders(id) ON DELETE CASCADE,
 CONSTRAINT fk_soi_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL,
 CONSTRAINT fk_soi_site FOREIGN KEY (site_id) REFERENCES sites(id) ON DELETE SET NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS customer_product_prices (
 id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
 client_id BIGINT UNSIGNED NOT NULL,
 product_id BIGINT UNSIGNED NOT NULL,
 selling_unit VARCHAR(40) NOT NULL,
 unit_price DECIMAL(12,2) NOT NULL,
 created_by BIGINT UNSIGNED NOT NULL,
 updated_by BIGINT UNSIGNED NOT NULL,
 version INT UNSIGNED NOT NULL DEFAULT 1,
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 UNIQUE KEY uq_customer_product_unit (client_id,product_id,selling_unit),
 KEY idx_customer_product_prices_product (product_id),
 KEY idx_customer_product_prices_created_by (created_by),
 KEY idx_customer_product_prices_updated_by (updated_by),
 CONSTRAINT fk_customer_product_prices_client FOREIGN KEY (client_id) REFERENCES clients(id) ON DELETE RESTRICT,
 CONSTRAINT fk_customer_product_prices_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT,
 CONSTRAINT fk_customer_product_prices_created FOREIGN KEY (created_by) REFERENCES employees(id) ON DELETE RESTRICT,
 CONSTRAINT fk_customer_product_prices_updated FOREIGN KEY (updated_by) REFERENCES employees(id) ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS qb_jobs (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, invoice_id BIGINT UNSIGNED NOT NULL, request_key CHAR(36) NOT NULL UNIQUE,
 status ENUM('Queued','Processing','Invoiced','Error','Uncertain Result') NOT NULL DEFAULT 'Queued', request_xml MEDIUMTEXT NULL, response_xml MEDIUMTEXT NULL,
 error_message TEXT NULL, qb_invoice_no VARCHAR(100) NULL, qb_txn_id VARCHAR(100) NULL, attempts SMALLINT UNSIGNED NOT NULL DEFAULT 0,
 created_by BIGINT UNSIGNED NULL, created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at DATETIME NULL ON UPDATE CURRENT_TIMESTAMP,
 UNIQUE KEY uq_qb_job_invoice(invoice_id), CONSTRAINT fk_job_invoice FOREIGN KEY(invoice_id) REFERENCES invoices(id), CONSTRAINT fk_job_employee FOREIGN KEY(created_by) REFERENCES employees(id) ON DELETE SET NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS activity_logs (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, employee_id BIGINT UNSIGNED NULL, action VARCHAR(80) NOT NULL, entity_type VARCHAR(80) NOT NULL, entity_id BIGINT UNSIGNED NULL,
 details TEXT NULL, ip_address VARCHAR(45) NULL, created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, INDEX idx_activity_created(created_at),
 CONSTRAINT fk_activity_employee FOREIGN KEY(employee_id) REFERENCES employees(id) ON DELETE SET NULL
) ENGINE=InnoDB;
INSERT IGNORE INTO sites(site_name) VALUES ('Main Warehouse'),('Branch A'),('Branch B');
INSERT IGNORE INTO clients(client_name) VALUES ('Sample Client A'),('Sample Client B'),('Sample Client C');
INSERT IGNORE INTO products(product_name,item_code,description,qb_code,qb_description,u_m,default_price,active)
VALUES ('CHICKEN POPPERS','CP-001','Chicken Poppers','CP-001','Chicken Poppers','BOX',125.00,0),
('GRILLED TENDER CHUNKS','GTC-002','Grilled Tender Chunks','GTC-002','Grilled Tender Chunks','BOX',210.00,0),
('CHICKEN NUGGETS','CN-003','Chicken Nuggets','CN-003','Chicken Nuggets','BOX',180.00,0),
('BEEF PATTY','BP-004','Beef Patty','BP-004','Beef Patty','BOX',250.00,0);
