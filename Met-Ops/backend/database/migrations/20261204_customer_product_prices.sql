-- Current customer-specific product prices. Safe to execute again if the table exists.
-- The version field supports optimistic stale-price detection during concurrent updates.
CREATE TABLE IF NOT EXISTS customer_product_prices (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    client_id BIGINT UNSIGNED NOT NULL,
    product_id BIGINT UNSIGNED NOT NULL,
    selling_unit VARCHAR(40) NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL,
    created_by BIGINT UNSIGNED NOT NULL,
    updated_by BIGINT UNSIGNED NOT NULL,
    version INT UNSIGNED NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_customer_product_unit (client_id, product_id, selling_unit),
    KEY idx_customer_product_prices_product (product_id),
    KEY idx_customer_product_prices_created_by (created_by),
    KEY idx_customer_product_prices_updated_by (updated_by),
    CONSTRAINT fk_customer_product_prices_client FOREIGN KEY (client_id)
        REFERENCES clients(id) ON DELETE RESTRICT,
    CONSTRAINT fk_customer_product_prices_product FOREIGN KEY (product_id)
        REFERENCES products(id) ON DELETE RESTRICT,
    CONSTRAINT fk_customer_product_prices_created FOREIGN KEY (created_by)
        REFERENCES employees(id) ON DELETE RESTRICT,
    CONSTRAINT fk_customer_product_prices_updated FOREIGN KEY (updated_by)
        REFERENCES employees(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
