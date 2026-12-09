<?php

declare(strict_types=1);

require_once __DIR__ . '/../../backend/core/invoice_pricing.php';

$host = getenv('WQ_DB_HOST') ?: '127.0.0.1';
$user = getenv('WQ_DB_USER') ?: 'root';
$pass = getenv('WQ_DB_PASS') ?: '';
$database = 'metfood_qahp_' . bin2hex(random_bytes(5));
if (!preg_match('/^metfood_qahp_[a-f0-9]{10}$/D', $database)) {
    throw new RuntimeException('Unsafe temporary test database name.');
}

$server = new PDO("mysql:host={$host};charset=utf8mb4", $user, $pass, [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES => false,
]);
$exists = $server->prepare('SELECT COUNT(*) FROM information_schema.SCHEMATA WHERE SCHEMA_NAME=?');
$exists->execute([$database]);
if ((int) $exists->fetchColumn() !== 0) {
    throw new RuntimeException('The isolated test database name already exists.');
}

$created = false;
$checks = 0;
$expect = static function (mixed $expected, mixed $actual, string $name) use (&$checks): void {
    $checks++;
    if ($expected !== $actual) {
        throw new RuntimeException($name . ': expected ' . var_export($expected, true) . ', got ' . var_export($actual, true));
    }
};

try {
    $server->exec("CREATE DATABASE `{$database}` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci");
    $created = true;
    $pdo = new PDO("mysql:host={$host};dbname={$database};charset=utf8mb4", $user, $pass, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);
    $pdo->exec("CREATE TABLE invoices (
        id BIGINT UNSIGNED NOT NULL PRIMARY KEY,
        customer_id BIGINT UNSIGNED NOT NULL,
        invoice_number VARCHAR(40) NULL,
        invoice_date DATE NOT NULL,
        status VARCHAR(30) NOT NULL,
        qb_txn_id VARCHAR(40) NULL,
        finalized_at DATETIME NULL,
        voided_at DATETIME NULL,
        printed_at DATETIME NULL,
        created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB");
    $pdo->exec("CREATE TABLE invoice_items (
        id BIGINT UNSIGNED NOT NULL PRIMARY KEY,
        invoice_id BIGINT UNSIGNED NOT NULL,
        product_id BIGINT UNSIGNED NULL,
        u_m VARCHAR(40) NULL,
        price_each DECIMAL(12,2) NULL,
        KEY idx_product_invoice_unit (product_id, invoice_id, u_m),
        KEY idx_invoice (invoice_id)
    ) ENGINE=InnoDB");
    $pdo->exec('CREATE INDEX idx_customer_status_date ON invoices(customer_id,status,invoice_date,id)');

    $invoiceInsert = $pdo->prepare('INSERT INTO invoices(id,customer_id,invoice_number,invoice_date,status,qb_txn_id,finalized_at,printed_at) VALUES(?,?,?,?,?,?,?,?)');
    $invoices = [
        [1, 1, 'INV-001', '2026-01-10', 'Invoiced', 'QB-001', '2026-01-10 10:00:00', null],
        [2, 1, 'INV-002', '2026-03-01', 'Invoiced', 'QB-002', '2026-03-01 10:00:00', null],
        [3, 1, 'INV-003', '2026-04-01', 'Invoiced', 'QB-003', '2026-04-01 10:00:00', null],
        [4, 1, 'INV-004', '2026-04-01', 'Invoiced', 'QB-004', '2026-04-01 10:00:00', '2026-04-01 11:00:00'],
        [5, 1, 'DRAFT-005', '2026-04-01', 'Draft', null, null, '2026-04-01 11:00:00'],
        [6, 2, 'INV-006', '2026-04-01', 'Invoiced', 'QB-006', '2026-04-01 10:00:00', null],
        [7, 1, 'INV-007', '2026-04-01', 'Invoiced', null, null, null],
        [8, 1, 'ERR-008', '2026-04-01', 'Error', 'QB-008', null, null],
        [9, 1, 'INV-009', '2026-05-01', 'Invoiced', 'QB-009', '2026-05-01 10:00:00', null],
        [10, 1, 'INV-010', '2026-04-01', 'Invoiced', 'QB-010', '2026-04-01 10:00:00', null],
        [11, 1, 'INV-011', '2026-04-01', 'Invoiced', 'QB-011', '2026-04-01 10:00:00', null],
    ];
    foreach ($invoices as $invoice) {
        $invoiceInsert->execute($invoice);
    }

    $lineInsert = $pdo->prepare('INSERT INTO invoice_items(id,invoice_id,product_id,u_m,price_each) VALUES(?,?,?,?,?)');
    $lines = [
        [1, 1, 202, 'BOX', '250.00'], [2, 1, 303, 'BOX', '88.00'],
        [20, 2, 101, 'BOX', '120.00'], [21, 2, 101, 'BOX', '119.00'], [22, 2, 101, 'PACK', '80.00'], [23, 2, 303, 'BOX', '90.00'],
        [30, 3, 101, 'BOX', '130.00'],
        [40, 4, 101, 'BOX', '140.00'], [41, 4, 101, 'BOX', '145.00'], [42, 4, 404, 'BOX', null], [43, 4, 505, 'BOX', '0.00'],
        [50, 5, 101, 'BOX', '999.00'], [60, 6, 101, 'BOX', '500.00'], [70, 7, 101, 'BOX', '800.00'], [80, 8, 101, 'BOX', '700.00'],
        [90, 9, 101, 'BOX', '150.00'], [91, 9, 404, 'BOX', null],
        [100, 10, 101, 'PACK', '90.00'],
        [110, 11, 101, 'BOX', '-25.00'], [111, 11, 303, 'BOX', null],
    ];
    foreach ($lines as $line) {
        $lineInsert->execute($line);
    }
    $pdo->prepare('INSERT INTO invoices(id,customer_id,invoice_number,invoice_date,status,qb_txn_id,finalized_at,voided_at) VALUES(13,1,?,?,?,?,NOW(),NOW())')
        ->execute(['VOID-013', '2026-04-01', 'Invoiced', 'QB-VOID']);
    $lineInsert->execute([130, 13, 101, 'BOX', '999.00']);

    $requested = [
        ['product_id' => 101, 'u_m' => 'box'], ['product_id' => 101, 'u_m' => 'PACK'],
        ['product_id' => 202, 'u_m' => 'BOX'], ['product_id' => 303, 'u_m' => 'BOX'],
        ['product_id' => 404, 'u_m' => 'BOX'], ['product_id' => 505, 'u_m' => 'BOX'],
        ['product_id' => 999, 'u_m' => 'BOX'], ['product_id' => null, 'u_m' => 'BOX'],
    ];
    $prices = invoice_pricing_find_latest($pdo, 1, '2026-04-30', $requested);
    $expect('145.00', invoice_pricing_for_line($prices, 101, 'BOX')['price_each'] ?? null, 'Same-date tie and latest item ID');
    $expect('INV-004', invoice_pricing_for_line($prices, 101, 'BOX')['invoice_number'] ?? null, 'Source invoice metadata');
    $expect(41, invoice_pricing_for_line($prices, 101, 'BOX')['source_invoice_item_id'] ?? null, 'Same-invoice line tie-breaker');
    $expect('90.00', invoice_pricing_for_line($prices, 101, 'pack')['price_each'] ?? null, 'Older compatible selling unit');
    $expect('250.00', invoice_pricing_for_line($prices, 202, 'BOX')['price_each'] ?? null, 'Search older invoice missing from newest invoice');
    $expect('90.00', invoice_pricing_for_line($prices, 303, 'BOX')['price_each'] ?? null, 'Skip NULL newest price and use older valid price');
    $expect('0.00', invoice_pricing_for_line($prices, 505, 'BOX')['price_each'] ?? null, 'Preserve a legitimate zero price');
    $expect(null, invoice_pricing_for_line($prices, 404, 'BOX'), 'No valid price after NULL records');
    $expect(null, invoice_pricing_for_line($prices, 999, 'BOX'), 'No history for a new product');
    $expect(null, invoice_pricing_for_line($prices, 101, ''), 'Missing selling unit requires manual price');

    $backdated = invoice_pricing_find_latest($pdo, 1, '2026-04-30', [['product_id' => 101, 'u_m' => 'BOX']]);
    $expect('INV-004', invoice_pricing_for_line($backdated, 101, 'BOX')['invoice_number'] ?? null, 'Exclude future-dated history');
    $currentExcluded = invoice_pricing_find_latest($pdo, 1, '2026-04-30', [['product_id' => 101, 'u_m' => 'BOX']], 4);
    $expect('130.00', invoice_pricing_for_line($currentExcluded, 101, 'BOX')['price_each'] ?? null, 'Exclude current invoice');
    $otherCustomer = invoice_pricing_find_latest($pdo, 2, '2026-04-30', [['product_id' => 101, 'u_m' => 'BOX']]);
    $expect('500.00', invoice_pricing_for_line($otherCustomer, 101, 'BOX')['price_each'] ?? null, 'Customer ID isolation');
    $laterDate = invoice_pricing_find_latest($pdo, 1, '2026-05-01', [['product_id' => 101, 'u_m' => 'BOX']]);
    $expect('150.00', invoice_pricing_for_line($laterDate, 101, 'BOX')['price_each'] ?? null, 'Latest eligible later transaction');

    $pdo->prepare('INSERT INTO invoices(id,customer_id,invoice_number,invoice_date,status,qb_txn_id,finalized_at) VALUES(12,1,?,?,?,? ,NOW())')
        ->execute(['INV-012', '2026-05-02', 'Invoiced', 'QB-012']);
    $lineInsert->execute([120, 12, 101, 'BOX', '155.00']);
    $afterCompletion = invoice_pricing_find_latest($pdo, 1, '2026-05-02', [['product_id' => 101, 'u_m' => 'BOX']]);
    $expect('155.00', invoice_pricing_for_line($afterCompletion, 101, 'BOX')['price_each'] ?? null, 'Newly confirmed transaction becomes eligible');

    echo "Historical pricing fixture checks passed: {$checks}.\n";
} finally {
    if ($created) {
        $server->exec("DROP DATABASE `{$database}`");
    }
}
