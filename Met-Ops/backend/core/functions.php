<?php

declare(strict_types=1);
function e(mixed $value): string
{
    return htmlspecialchars((string)$value, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}
function current_page(): string
{
    return basename($_SERVER['PHP_SELF'] ?? 'dashboard.php');
}
function nav_active(string $page): string
{
    return current_page() === $page ? 'active' : '';
}
function status_class(string $status): string
{
    $s = strtolower($status);
    if (str_contains($s, 'invoiced') || str_contains($s, 'completed')) return 'status-success';
    if (str_contains($s, 'error') || str_contains($s, 'uncertain')) return 'status-danger';
    if (str_contains($s, 'processing') || str_contains($s, 'queued')) return 'status-info';
    if (str_contains($s, 'ready')) return 'status-teal';
    return 'status-muted';
}
function csrf_token(): string
{
    if (empty($_SESSION['_csrf'])) $_SESSION['_csrf'] = bin2hex(random_bytes(32));
    return $_SESSION['_csrf'];
}
function verify_csrf(): void
{
    if (!hash_equals($_SESSION['_csrf'] ?? '', (string)($_POST['_csrf'] ?? ''))) {
        http_response_code(419);
        exit('Your session token expired. Refresh the page and try again.');
    }
}
function flash(string $type, string $message): void
{
    $_SESSION['_flash'] = ['type' => $type, 'message' => $message];
}
function take_flash(): ?array
{
    $f = $_SESSION['_flash'] ?? null;
    unset($_SESSION['_flash']);
    return $f;
}
function log_activity(PDO $pdo, string $action, string $entity, ?int $entityId, string $details = ''): void
{
    $stmt = $pdo->prepare('INSERT INTO activity_logs(employee_id,action,entity_type,entity_id,details,ip_address,created_at) VALUES(?,?,?,?,?,?,NOW())');
    $stmt->execute([$_SESSION['user']['id'] ?? null, $action, $entity, $entityId, $details, substr($_SERVER['REMOTE_ADDR'] ?? '', 0, 45)]);
}
function database_column_exists(PDO $pdo, string $table, string $column): bool
{
    $check = $pdo->prepare('SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=? AND COLUMN_NAME=? LIMIT 1');
    $check->execute([$table, $column]);
    return (bool)$check->fetchColumn();
}
function next_withdrawal_no(PDO $pdo): string
{
    $prefix = date('Y-');
    $stmt = $pdo->prepare('SELECT withdrawal_no FROM withdrawals WHERE withdrawal_no LIKE ?');
    $stmt->execute([$prefix . '%']);
    $highest = 101000;
    while (($number = $stmt->fetchColumn()) !== false) {
        if (preg_match('/^\d{4}-(\d+)$/D', (string)$number, $matches)) {
            $sequence = (int)$matches[1];
            if ($sequence > $highest) $highest = $sequence;
        }
    }
    $seq = $highest + 1;
    return $prefix . str_pad((string)$seq, 6, '0', STR_PAD_LEFT);
}

function acquire_invoice_number_lock(PDO $pdo): void
{
    $stmt = $pdo->prepare("SELECT GET_LOCK('metops_lf_invoice_number', 10)");
    $stmt->execute();
    if ((int) $stmt->fetchColumn() !== 1) throw new RuntimeException('Invoice number allocation is busy. Please try again.');
}

function release_invoice_number_lock(PDO $pdo): void
{
    $pdo->query("SELECT RELEASE_LOCK('metops_lf_invoice_number')");
}

function next_invoice_number(PDO $pdo): string
{
    $rows = $pdo->query("SELECT invoice_number FROM invoices WHERE invoice_number LIKE 'LF%' AND invoice_number IS NOT NULL")->fetchAll(PDO::FETCH_COLUMN);
    $max = null; $width = 0;
    foreach ($rows as $number) {
        if (!preg_match('/^LF([0-9]+)$/D', (string) $number, $m)) continue;
        $value = (int) $m[1];
        if ($max === null || $value > $max) { $max = $value; $width = strlen($m[1]); }
    }
    if ($max === null) throw new RuntimeException('No valid LF invoice number history exists. Enter the first LF number manually.');
    $next = $max + 1;
    $candidate = 'LF' . str_pad((string) $next, $width, '0', STR_PAD_LEFT);
    $check = $pdo->prepare('SELECT 1 FROM invoices WHERE invoice_number=?');
    while (true) { $check->execute([$candidate]); if (!$check->fetchColumn()) return $candidate; $next++; $candidate = 'LF' . str_pad((string) $next, $width, '0', STR_PAD_LEFT); }
}

function allocate_sales_order_number(PDO $pdo): ?string
{
    $prefix = getenv('WQ_SO_NUMBER_PREFIX');
    if (!is_string($prefix) || trim($prefix) === '') return null;
    $prefix = trim($prefix);
    $separator = getenv('WQ_SO_NUMBER_SEPARATOR');
    $separator = is_string($separator) ? $separator : '';
    $padding = filter_var(getenv('WQ_SO_NUMBER_PADDING') ?: '6', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1, 'max_range' => 12]]);
    $start = filter_var(getenv('WQ_SO_NUMBER_START') ?: '1', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
    if (!$padding || !$start || mb_strlen($prefix . $separator) > 80) throw new RuntimeException('Sales Order numbering configuration is invalid.');
    $lock = $pdo->prepare("SELECT GET_LOCK('metops_sales_order_number', 10)");
    $lock->execute();
    if ((int)$lock->fetchColumn() !== 1) throw new RuntimeException('Sales Order number allocation is busy. Please try again.');
    try {
        $base = $prefix . $separator;
        $rows = $pdo->prepare('SELECT so_number FROM sales_orders WHERE so_number LIKE ?');
        $rows->execute([$base . '%']);
        $max = $start - 1;
        foreach ($rows->fetchAll(PDO::FETCH_COLUMN) as $number) {
            if (preg_match('/^' . preg_quote($base, '/') . '([0-9]+)$/D', (string)$number, $m)) $max = max($max, (int)$m[1]);
        }
        $candidate = $base . str_pad((string)($max + 1), $padding, '0', STR_PAD_LEFT);
        $exists = $pdo->prepare('SELECT 1 FROM sales_orders WHERE so_number=?');
        while (true) { $exists->execute([$candidate]); if (!$exists->fetchColumn()) return $candidate; $max++; $candidate = $base . str_pad((string)($max + 1), $padding, '0', STR_PAD_LEFT); }
    } finally {
        $pdo->query("SELECT RELEASE_LOCK('metops_sales_order_number')");
    }
}
function get_sites(PDO $pdo): array
{
    return $pdo->query('SELECT id,site_name,active FROM sites WHERE active=1 ORDER BY site_name')->fetchAll();
}
function get_products(PDO $pdo): array
{
    return $pdo->query('SELECT id,product_name,ht_code,qb_code,ht_description,qb_description,item_code,description,u_m,default_price,kg_per_box,packs_per_box,qb_list_id,vat_classification,active FROM products WHERE active=1 ORDER BY product_name')->fetchAll();
}

function withdrawal_product_label(string $name, ?string $description): string
{
    $name = trim($name);
    $label = $name;
    $description = trim((string)$description);
    if ($description !== '' && strcasecmp($name, $description) !== 0) $label .= ' - ' . $description;
    return $label;
}
