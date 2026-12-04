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
    $respond(405, ['error' => 'Use POST to look up invoice pricing.']);
}
if (empty($_SESSION['user'])) {
    $respond(401, ['error' => 'Sign in to look up invoice pricing.']);
}
$csrf = (string) ($_POST['_csrf'] ?? '');
if ($csrf === '' || !hash_equals($_SESSION['_csrf'] ?? '', $csrf)) {
    $respond(419, ['error' => 'Your session token expired. Refresh the invoice and try again.']);
}

$customerId = filter_var($_POST['customer_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
$invoiceId = filter_var($_POST['invoice_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
$invoiceDate = is_string($_POST['invoice_date'] ?? null) ? trim($_POST['invoice_date']) : '';
$parsedDate = DateTimeImmutable::createFromFormat('!Y-m-d', $invoiceDate);
$dateErrors = DateTimeImmutable::getLastErrors();
if (!$customerId || $invoiceDate === '' || $parsedDate === false || $parsedDate->format('Y-m-d') !== $invoiceDate
    || ($dateErrors !== false && ($dateErrors['warning_count'] > 0 || $dateErrors['error_count'] > 0))) {
    $respond(400, ['error' => 'The customer or invoice date is invalid.']);
}

$rawItems = $_POST['items'] ?? [];
if (!is_array($rawItems) || count($rawItems) > 150) {
    $respond(400, ['error' => 'Invoice product list is invalid.']);
}

try {
    $pdo = db();
    $customer = $pdo->prepare('SELECT id FROM clients WHERE id=? AND active=1');
    $customer->execute([$customerId]);
    if (!$customer->fetchColumn()) {
        $respond(404, ['error' => 'The selected customer is unavailable.']);
    }

    if ($invoiceId) {
        $invoice = $pdo->prepare('SELECT status,finalized_at,voided_at FROM invoices WHERE id=?');
        $invoice->execute([$invoiceId]);
        $invoiceState = $invoice->fetch(PDO::FETCH_ASSOC);
        if (!$invoiceState) {
            $respond(404, ['error' => 'The invoice draft was not found.']);
        }
        if ($invoiceState['finalized_at'] !== null || $invoiceState['voided_at'] !== null || in_array($invoiceState['status'], ['Invoiced', 'Queued', 'Processing', 'Uncertain Result'], true)) {
            $respond(409, ['error' => 'Pricing cannot be refreshed for a submitted invoice.']);
        }
    }

    $items = [];
    $requestedIds = [];
    foreach ($rawItems as $index => $raw) {
        if (!is_array($raw)) {
            $respond(400, ['error' => 'An invoice product is invalid.']);
        }
        $productId = filter_var($raw['product_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
        if (!$productId) {
            $items[(string) $index] = null;
            continue;
        }
        $unit = $raw['u_m'] ?? '';
        if (!is_string($unit) || trim($unit) === '' || mb_strlen(trim($unit)) > 40 || preg_match('/[\x00-\x1F\x7F]/', $unit)) {
            $respond(400, ['error' => 'A product selling unit is invalid.']);
        }
        $requestedIds[(int) $productId] = (int) $productId;
        $items[(string) $index] = ['product_id' => (int)$productId, 'u_m' => trim($unit)];
    }

    $products = [];
    if ($requestedIds !== []) {
        $marks = implode(',', array_fill(0, count($requestedIds), '?'));
        $productQuery = $pdo->prepare('SELECT id FROM products WHERE active=1 AND id IN (' . $marks . ')');
        $productQuery->execute(array_values($requestedIds));
        foreach ($productQuery->fetchAll(PDO::FETCH_ASSOC) as $product) {
            $products[(int) $product['id']] = true;
        }
        if (count($products) !== count($requestedIds)) {
            $respond(422, ['error' => 'A selected product is inactive or unavailable.']);
        }
    }

    $lookupItems = [];
    foreach ($items as $index => $item) {
        if ($item !== null) {
            $unit = $item['u_m'];
            $lookupItems[] = ['product_id' => $item['product_id'], 'u_m' => $unit];
            $items[$index]['u_m'] = $unit;
        }
    }
    $prices = invoice_pricing_resolve_latest($pdo, (int) $customerId, $invoiceDate, $lookupItems, (int) ($invoiceId ?: 0));

    $resultItems = [];
    foreach ($items as $item) {
        $resolved = $item === null
            ? null
            : invoice_pricing_for_line($prices, $item['product_id'], $item['u_m']);
        if (($resolved['source'] ?? '') === 'historical') {
            $sourceDate = DateTimeImmutable::createFromFormat('!Y-m-d', $resolved['invoice_date']);
            $resolved['invoice_date_display'] = $sourceDate ? $sourceDate->format('M j, Y') : $resolved['invoice_date'];
        }
        $resultItems[] = [
            'product_id' => $item['product_id'] ?? null,
            'u_m' => $item['u_m'] ?? null,
            'price' => $resolved,
            'history' => ($resolved['source'] ?? '') === 'historical' ? $resolved : null,
        ];
    }

    $respond(200, ['items' => $resultItems]);
} catch (Throwable $error) {
    error_log('Historical invoice price lookup failed: ' . $error->getMessage());
    $respond(500, ['error' => 'Unable to look up invoice pricing. Please try again.']);
}
