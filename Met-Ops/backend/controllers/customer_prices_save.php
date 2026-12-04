<?php

declare(strict_types=1);
require_once __DIR__ . '/../config/app.php';
require_once __DIR__ . '/../core/invoice_pricing.php';
header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');

$respond = static function (int $status, array $payload): never {
    http_response_code($status);
    echo json_encode($payload, JSON_THROW_ON_ERROR);
    exit;
};

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Allow: POST');
    $respond(405, ['error' => 'Use POST to save customer prices.']);
}
if (empty($_SESSION['user']['id'])) {
    $respond(401, ['error' => 'Sign in before saving customer prices.']);
}
if (!hash_equals($_SESSION['_csrf'] ?? '', (string)($_POST['_csrf'] ?? ''))) {
    $respond(419, ['error' => 'Your session token expired. Refresh the invoice and try again.']);
}

$invoiceId = filter_var($_POST['invoice_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
$customerId = filter_var($_POST['customer_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
$withdrawalNo = is_string($_POST['withdrawal_no'] ?? null) ? trim($_POST['withdrawal_no']) : '';
$rawItems = json_decode(is_string($_POST['items_json'] ?? null) ? $_POST['items_json'] : '', true);
if (!$invoiceId || !$customerId || $withdrawalNo === '' || mb_strlen($withdrawalNo) > 40
    || !is_array($rawItems) || count($rawItems) < 1 || count($rawItems) > 150) {
    $respond(400, ['error' => 'The invoice, customer, or product list is invalid.']);
}

$groups = [];
$excluded = 0;
foreach ($rawItems as $item) {
    if (!is_array($item)) $respond(400, ['error' => 'A customer price line is invalid.']);
    $priceRaw = is_string($item['price_each'] ?? null) || is_numeric($item['price_each'] ?? null)
        ? trim((string)$item['price_each']) : '';
    if ($priceRaw === '') {
        $excluded++;
        continue;
    }
    $productId = filter_var($item['product_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
    $unitRaw = is_string($item['u_m'] ?? null) ? trim($item['u_m']) : '';
    $unit = invoice_pricing_normalize_unit($unitRaw);
    $expectedVersion = filter_var($item['expected_version'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 0, 'max_range' => 2147483647]]);
    if (!$productId || $unit === '' || mb_strlen($unit) > 40 || preg_match('/[\x00-\x1F\x7F]/', $unit) || $expectedVersion === false) {
        $respond(422, ['error' => 'A selected product, selling unit, or price version is invalid.']);
    }

    $plain = preg_match('/^\d{1,10}(?:\.\d{1,2})?$/D', $priceRaw);
    $grouped = preg_match('/^\d{1,3}(?:,\d{3})+(?:\.\d{1,2})?$/D', $priceRaw);
    if (!$plain && !$grouped) $respond(422, ['error' => 'Enter each customer price as a non-negative amount with up to two decimal places.']);
    $unformatted = str_replace(',', '', $priceRaw);
    [$whole, $fraction] = array_pad(explode('.', $unformatted, 2), 2, '');
    if (strlen($whole) > 10) $respond(422, ['error' => 'A customer price exceeds the supported monetary range.']);
    $price = ltrim($whole, '0');
    $price = ($price === '' ? '0' : $price) . '.' . str_pad($fraction, 2, '0');

    $key = (int)$productId . "\0" . $unit;
    $lineIndex = filter_var($item['line_index'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 0, 'max_range' => 149]]);
    if (isset($groups[$key])) {
        if ($groups[$key]['price_each'] !== $price) {
            $first = $groups[$key]['lines'][0] + 1;
            $second = ($lineIndex === false ? 0 : (int)$lineIndex) + 1;
            $respond(422, ['error' => "Invoice lines {$first} and {$second} have conflicting prices for the same product and selling unit. Correct them before saving."]);
        }
        if ($groups[$key]['expected_version'] !== (int)$expectedVersion) {
            $respond(409, ['error' => 'Duplicate invoice lines contain different saved-price versions. Refresh the prices and review the lines.']);
        }
        $groups[$key]['lines'][] = $lineIndex === false ? 0 : (int)$lineIndex;
        continue;
    }
    $groups[$key] = [
        'product_id' => (int)$productId,
        'selling_unit' => $unit,
        'price_each' => $price,
        'expected_version' => (int)$expectedVersion,
        'lines' => [$lineIndex === false ? 0 : (int)$lineIndex],
    ];
}
if ($groups === []) $respond(422, ['error' => 'Enter at least one valid unit price. Blank prices are not saved.']);

uasort($groups, static fn(array $a, array $b): int => ($a['product_id'] <=> $b['product_id']) ?: strcmp($a['selling_unit'], $b['selling_unit']));
$employeeId = (int)$_SESSION['user']['id'];
$pdo = db();
try {
    $pdo->beginTransaction();

    $employee = $pdo->prepare('SELECT id FROM employees WHERE id=? AND active=1 FOR UPDATE');
    $employee->execute([$employeeId]);
    if (!$employee->fetchColumn()) {
        $pdo->rollBack();
        $respond(403, ['error' => 'Your employee account is no longer active. Sign in again.']);
    }

    $invoice = $pdo->prepare('SELECT i.id,i.finalized_at,i.voided_at,i.status,w.withdrawal_no,w.status AS withdrawal_status
        FROM invoices i JOIN withdrawals w ON w.id=i.withdrawal_id WHERE i.id=? FOR UPDATE');
    $invoice->execute([$invoiceId]);
    $invoiceState = $invoice->fetch(PDO::FETCH_ASSOC);
    if (!$invoiceState || $invoiceState['withdrawal_no'] !== $withdrawalNo) {
        $pdo->rollBack();
        $respond(404, ['error' => 'The invoice draft was not found. Refresh Invoice Preparation.']);
    }
    if ($invoiceState['finalized_at'] !== null || $invoiceState['voided_at'] !== null
        || $invoiceState['withdrawal_status'] === 'Cancelled'
        || in_array($invoiceState['status'], ['Invoiced','Queued','Processing','Uncertain Result'], true)) {
        $pdo->rollBack();
        $respond(409, ['error' => 'Customer prices can only be saved from an editable, non-voided invoice.']);
    }

    $customer = $pdo->prepare('SELECT id FROM clients WHERE id=? AND active=1 FOR UPDATE');
    $customer->execute([$customerId]);
    if (!$customer->fetchColumn()) {
        $pdo->rollBack();
        $respond(422, ['error' => 'Select an active customer before saving customer prices.']);
    }

    $productIds = array_values(array_unique(array_column($groups, 'product_id')));
    $marks = implode(',', array_fill(0, count($productIds), '?'));
    $products = $pdo->prepare('SELECT id FROM products WHERE active=1 AND id IN (' . $marks . ') ORDER BY id FOR UPDATE');
    $products->execute($productIds);
    $activeProductIds = array_map('intval', $products->fetchAll(PDO::FETCH_COLUMN));
    if (count($activeProductIds) !== count($productIds)) {
        $pdo->rollBack();
        $respond(422, ['error' => 'A selected product is inactive or unavailable.']);
    }

    // Bind every requested price to a product and selling unit actually present
    // on this invoice. An authenticated request must not turn one invoice into
    // a way to edit arbitrary customer/product prices through crafted JSON.
    $invoiceLines = $pdo->prepare('SELECT product_id,u_m FROM invoice_items
        WHERE invoice_id=? AND product_id IN (' . $marks . ') FOR UPDATE');
    $invoiceLines->execute([$invoiceId, ...$productIds]);
    $invoicePriceKeys = [];
    while ($line = $invoiceLines->fetch(PDO::FETCH_ASSOC)) {
        $invoicePriceKeys[(int)$line['product_id'] . "\0" . invoice_pricing_normalize_unit((string)$line['u_m'])] = true;
    }
    foreach ($groups as $key => $_group) {
        if (!isset($invoicePriceKeys[$key])) {
            $pdo->rollBack();
            $respond(422, ['error' => 'A selected product and selling unit are not present on this invoice. Refresh Invoice Preparation and try again.']);
        }
    }

    $currentQuery = $pdo->prepare('SELECT id,product_id,selling_unit,unit_price,version FROM customer_product_prices
        WHERE client_id=? AND product_id IN (' . $marks . ') ORDER BY product_id,selling_unit,id FOR UPDATE');
    $currentQuery->execute([$customerId, ...$productIds]);
    $currentPrices = [];
    while ($row = $currentQuery->fetch(PDO::FETCH_ASSOC)) {
        $currentPrices[(int)$row['product_id'] . "\0" . invoice_pricing_normalize_unit($row['selling_unit'])] = $row;
    }

    $inserts = [];
    $updates = [];
    $unchanged = 0;
    foreach ($groups as $key => $group) {
        $current = $currentPrices[$key] ?? null;
        $version = $current === null ? 0 : (int)$current['version'];
        if ($version !== $group['expected_version']) {
            $pdo->rollBack();
            $respond(409, ['error' => 'A customer price changed after this invoice was opened. Reload the prices, review the current values, and try again.']);
        }
        if ($current === null) {
            $inserts[] = $group;
        } elseif (number_format((float)$current['unit_price'], 2, '.', '') === $group['price_each']) {
            $unchanged++;
            $group['id'] = (int)$current['id'];
            $group['version'] = $version;
            $group['updated'] = false;
            $groups[$key] = $group;
        } else {
            $updates[] = ['id' => (int)$current['id'], 'price_each' => $group['price_each']];
            $group['id'] = (int)$current['id'];
            $group['version'] = $version + 1;
            $group['updated'] = true;
            $groups[$key] = $group;
        }
    }

    if ($inserts !== []) {
        $values = [];
        $params = [];
        foreach ($inserts as $group) {
            $values[] = '(?,?,?,?,?,?)';
            array_push($params, $customerId, $group['product_id'], $group['selling_unit'], $group['price_each'], $employeeId, $employeeId);
        }
        $insert = $pdo->prepare('INSERT INTO customer_product_prices (client_id,product_id,selling_unit,unit_price,created_by,updated_by) VALUES ' . implode(',', $values));
        $insert->execute($params);
        foreach ($inserts as $group) {
            $groups[$group['product_id'] . "\0" . $group['selling_unit']]['version'] = 1;
            $groups[$group['product_id'] . "\0" . $group['selling_unit']]['updated'] = false;
            $groups[$group['product_id'] . "\0" . $group['selling_unit']]['inserted'] = true;
        }
    }

    if ($updates !== []) {
        $cases = [];
        $params = [];
        $ids = [];
        foreach ($updates as $update) {
            $cases[] = 'WHEN ? THEN ?';
            array_push($params, $update['id'], $update['price_each']);
            $ids[] = $update['id'];
        }
        $params[] = $employeeId;
        array_push($params, ...$ids);
        $marksForIds = implode(',', array_fill(0, count($ids), '?'));
        $updateSql = 'UPDATE customer_product_prices SET unit_price=CASE id ' . implode(' ', $cases)
            . ' ELSE unit_price END,updated_by=?,version=version+1 WHERE id IN (' . $marksForIds . ')';
        $pdo->prepare($updateSql)->execute($params);
    }

    $inserted = count($inserts);
    $updated = count($updates);
    log_activity($pdo, 'SAVE_CUSTOMER_PRICES', 'customer', (int)$customerId, "Saved customer prices: {$inserted} inserted, {$updated} updated, {$unchanged} unchanged");
    $pdo->commit();

    $resultItems = [];
    foreach ($groups as $group) {
        $resultItems[] = [
            'product_id' => $group['product_id'],
            'u_m' => $group['selling_unit'],
            'price_each' => $group['price_each'],
            'version' => (int)$group['version'],
        ];
    }
    $respond(200, [
        'counts' => ['inserted' => $inserted, 'updated' => $updated, 'unchanged' => $unchanged, 'excluded' => $excluded],
        'items' => $resultItems,
    ]);
} catch (PDOException $error) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    error_log('Customer price save failed: ' . $error->getMessage());
    $sqlState = (string)($error->errorInfo[0] ?? $error->getCode());
    if ($sqlState === '23000' || $sqlState === '40001') {
        $respond(409, ['error' => 'Another employee changed one of these customer prices. Reload the prices and review them before retrying.']);
    }
    $respond(500, ['error' => 'Customer prices were not saved. Please try again or contact an administrator.']);
} catch (Throwable $error) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    error_log('Customer price save failed: ' . $error->getMessage());
    $respond(500, ['error' => 'Customer prices were not saved. Please try again or contact an administrator.']);
}
