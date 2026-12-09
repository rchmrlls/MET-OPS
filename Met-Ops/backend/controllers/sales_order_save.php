<?php
declare(strict_types=1);
require_once __DIR__ . '/../config/app.php';
require_login();
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: ' . APP_BASE_URL . '/frontend/withdrawals.php');
    exit;
}
verify_csrf();
$pdo = db();
$orderId = filter_var($_POST['sales_order_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
$withdrawalNo = is_string($_POST['withdrawal_no'] ?? null) ? trim($_POST['withdrawal_no']) : '';
$action = is_string($_POST['save_action'] ?? null) ? $_POST['save_action'] : 'draft';
if (!in_array($action, ['draft','finalize'], true)) { http_response_code(400); exit('Invalid Sales Order action.'); }
$finalize = $action === 'finalize';
$validDate = static function (string $value): bool {
    $date = DateTimeImmutable::createFromFormat('!Y-m-d', $value);
    $errors = DateTimeImmutable::getLastErrors();
    return $date !== false && $date->format('Y-m-d') === $value && ($errors === false || ($errors['warning_count'] === 0 && $errors['error_count'] === 0));
};
$toText = static fn(mixed $value): string => is_scalar($value) ? trim((string)$value) : '';
try {
    if (!$orderId || $withdrawalNo === '') throw new RuntimeException('Sales Order draft was not found.');
    $pdo->beginTransaction();
    $query = $pdo->prepare('SELECT so.*,w.withdrawal_no FROM sales_orders so JOIN withdrawals w ON w.id=so.withdrawal_id WHERE so.id=? FOR UPDATE');
    $query->execute([$orderId]);
    $order = $query->fetch();
    if (!$order || $order['withdrawal_no'] !== $withdrawalNo) throw new RuntimeException('Sales Order draft was not found.');
    $postedVersion = filter_var($_POST['lock_version'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
    if (!$postedVersion || $postedVersion !== (int)($order['lock_version'] ?? 1)) throw new RuntimeException('This transaction has been updated by another employee. Reload the latest version and review your changes before saving again.');
    if ($order['status'] === 'Finalized' || $order['finalized_at'] !== null) throw new RuntimeException('This Sales Order has been finalized and is read-only.');
    $withdrawalState = $pdo->prepare('SELECT status FROM withdrawals WHERE id=? FOR UPDATE');
    $withdrawalState->execute([$order['withdrawal_id']]);
    $currentWithdrawalStatus = $withdrawalState->fetchColumn();
    if ($currentWithdrawalStatus === 'Cancelled') throw new RuntimeException('A cancelled withdrawal cannot be changed through Sales Order processing.');

    $number = is_string($_POST['so_number'] ?? null) ? trim($_POST['so_number']) : '';
    if ($number === '' && trim((string)($order['so_number'] ?? '')) === '') $number = allocate_sales_order_number($pdo) ?? '';
    if ($number === '' && $finalize) throw new RuntimeException('Sales Order number configuration is not set. A number is required to finalize this order.');
    if (mb_strlen($number) > 100) throw new RuntimeException('S.O. NO. must be 100 characters or fewer.');
    $customerId = filter_var($_POST['customer_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
    $customerCheck = $pdo->prepare('SELECT id,qb_list_id FROM clients WHERE id=? AND active=1');
    $customerCheck->execute([$customerId ?: 0]);
    $customer = $customerCheck->fetch();
    if (!$customer) throw new RuntimeException('Customer Name must be an active customer.');
    $duplicate = $pdo->prepare('SELECT id FROM sales_orders WHERE so_number=? AND id<>?');
    if ($number !== '') { $duplicate->execute([$number, $orderId]); if ($duplicate->fetchColumn()) throw new RuntimeException('That S.O. NO. is already used by another Sales Order.'); }
    $date = $toText($_POST['sales_order_date'] ?? null);
    if (!$validDate($date)) throw new RuntimeException('Sales Order Date must be a valid date.');
    $po = trim(is_string($_POST['po_no'] ?? null) ? $_POST['po_no'] : '');
    $memo = trim(is_string($_POST['memo'] ?? null) ? $_POST['memo'] : '');
    if (mb_strlen($po) > 100 || mb_strlen($memo) > 65535) throw new RuntimeException('PO NO. or Memo exceeds its allowed length.');

    $rawItems = $_POST['items'] ?? null;
    if (!is_array($rawItems)) throw new RuntimeException('Sales Order lines are invalid.');
    $products = $pdo->prepare('SELECT id,product_name,qb_code,qb_list_id,qb_description,u_m,active FROM products WHERE id=?');
    $sites = $pdo->prepare('SELECT id FROM sites WHERE id=? AND active=1');
    $validItems = [];
    foreach ($rawItems as $index => $item) {
        $line = (int)$index + 1;
        if (!is_array($item)) throw new RuntimeException("Line {$line}: fields are invalid.");
        $productId = filter_var($item['product_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
        $description = trim(is_string($item['description'] ?? null) ? $item['description'] : '');
        $siteId = filter_var($item['site_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
        $quantityRaw = $toText($item['ordered_quantity'] ?? null);
        $rateRaw = $toText($item['rate'] ?? null);
        $empty = !$productId && $description === '' && !$siteId && $quantityRaw === '' && $rateRaw === '';
        foreach (['lot_number','u_m','class_name','line_status','fulfilled_quantity','expiration_date','tax_code'] as $field) $empty = $empty && $toText($item[$field] ?? null) === '';
        if ($empty) continue;
        if (!$productId) throw new RuntimeException("Line {$line}: ITEM is required.");
        if ($description === '') throw new RuntimeException("Line {$line}: DESCRIPTION is required and cannot contain only spaces.");
        if (mb_strlen($description) > 255) throw new RuntimeException("Line {$line}: DESCRIPTION must be 255 characters or fewer.");
        if (!$siteId) throw new RuntimeException("Line {$line}: SITE is required.");
        $sites->execute([$siteId]);
        if (!$sites->fetchColumn()) throw new RuntimeException("Line {$line}: SITE must be an active site.");
        if (!preg_match('/^[1-9]\d{0,8}$/D', $quantityRaw)) throw new RuntimeException("Line {$line}: ORDERED must be a positive whole quantity.");
        $plainRate = preg_match('/^\d{1,10}(?:\.\d{1,2})?$/D', $rateRaw);
        $groupedRate = preg_match('/^\d{1,3}(?:,\d{3})+(?:\.\d{1,2})?$/D', $rateRaw);
        if (!$plainRate && !$groupedRate) throw new RuntimeException("Line {$line}: RATE must be a non-negative amount with valid comma grouping and up to two decimal places.");
        $rateRaw = str_replace(',', '', $rateRaw);
        if (strlen(explode('.', $rateRaw, 2)[0]) > 10) throw new RuntimeException("Line {$line}: RATE exceeds the supported amount.");
        $products->execute([$productId]);
        $product = $products->fetch();
        if (!$product || (int)$product['active'] !== 1) throw new RuntimeException("Line {$line}: ITEM must be an active product in Product Master.");
        $lot = $toText($item['lot_number'] ?? null);
        $unit = $toText($item['u_m'] ?? null);
        $class = $toText($item['class_name'] ?? null);
        $lineStatus = $toText($item['line_status'] ?? null);
        $fulfilledRaw = $toText($item['fulfilled_quantity'] ?? null);
        $expiration = $toText($item['expiration_date'] ?? null);
        $tax = $toText($item['tax_code'] ?? null);
        if (mb_strlen($lot) > 100 || mb_strlen($unit) > 40 || mb_strlen($class) > 100 || mb_strlen($lineStatus) > 40) throw new RuntimeException("Line {$line}: an optional text field exceeds its allowed length.");
        if ($fulfilledRaw !== '' && !preg_match('/^\d{1,9}$/D', $fulfilledRaw)) throw new RuntimeException("Line {$line}: FULFILLED QUANTITY must be a non-negative whole quantity or blank.");
        if ($expiration !== '' && !$validDate($expiration)) throw new RuntimeException("Line {$line}: EXPIRATION DATE must be a valid date or blank.");
        if ($tax !== '' && !in_array($tax, ['Non','Tax','Exempt'], true)) throw new RuntimeException("Line {$line}: TAX must be blank or one of the existing local tax choices.");
        $quantity = (int)$quantityRaw;
        $rate = (float)$rateRaw;
        $amount = round($quantity * $rate, 2, PHP_ROUND_HALF_UP);
        $sourceUnit = $toText($item['source_unit'] ?? null);
        if ($sourceUnit !== '' && !in_array($sourceUnit, ['box','packs'], true)) throw new RuntimeException("Line {$line}: source unit snapshot is invalid.");
        $sourceQuantityRaw = $toText($item['source_quantity'] ?? null);
        $factorRaw = $toText($item['conversion_factor'] ?? null);
        if (($sourceQuantityRaw !== '' && !preg_match('/^\d{1,9}$/D', $sourceQuantityRaw)) || ($factorRaw !== '' && !preg_match('/^[1-9]\d{0,8}$/D', $factorRaw))) throw new RuntimeException("Line {$line}: source quantity snapshot is invalid.");
        if ($finalize && $sourceUnit === 'box' && $sourceQuantityRaw !== '' && $factorRaw === '') throw new RuntimeException("Line {$line}: the Box-to-Packs conversion factor is missing. Review the source quantity before finalizing.");
        $validItems[] = ['line_no'=>count($validItems)+1,'product'=>$product,'site_id'=>$siteId,'description'=>$description,'quantity'=>$quantity,'rate'=>$rate,'amount'=>$amount,'lot'=>$lot ?: null,'u_m'=>$unit ?: null,'class'=>$class ?: null,'status'=>$lineStatus ?: null,'fulfilled'=>$fulfilledRaw === '' ? null : (int)$fulfilledRaw,'expiration'=>$expiration ?: null,'tax'=>$tax ?: null,'source_unit'=>$sourceUnit ?: null,'source_quantity'=>$sourceQuantityRaw === '' ? null : (int)$sourceQuantityRaw,'conversion_factor'=>$factorRaw === '' ? null : (int)$factorRaw];
    }
    if (!$validItems) throw new RuntimeException('Add at least one complete Sales Order line.');

    $pdo->prepare('UPDATE sales_orders SET customer_id=?,qb_customer_list_id=?,so_number=?,sales_order_date=?,po_no=?,memo=?,updated_by=?,lock_version=lock_version+1 WHERE id=?')->execute([$customerId,$customer['qb_list_id'],$number ?: null,$date,$po ?: null,$memo ?: null,$_SESSION['user']['id'],$orderId]);
    $pdo->prepare('DELETE FROM sales_order_items WHERE sales_order_id=?')->execute([$orderId]);
    $insert = $pdo->prepare('INSERT INTO sales_order_items(sales_order_id,line_no,product_id,item_name,item_code,qb_item_list_id,site_id,description,ordered_quantity,source_unit,source_quantity,conversion_factor,lot_number,u_m,rate,class_name,amount,line_status,fulfilled_quantity,expiration_date,tax_code) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)');
    foreach ($validItems as $line) {
        $product = $line['product'];
        $insert->execute([$orderId,$line['line_no'],$product['id'],$product['product_name'],$product['qb_code'],$product['qb_list_id'],$line['site_id'],$line['description'],$line['quantity'],$line['source_unit'],$line['source_quantity'],$line['conversion_factor'],$line['lot'],$line['u_m'],$line['rate'],$line['class'],$line['amount'],$line['status'],$line['fulfilled'],$line['expiration'],$line['tax']]);
    }
    if ($finalize) {
        $finalized = $pdo->prepare("UPDATE sales_orders SET status='Finalized',finalized_at=NOW(),finalized_by=?,updated_by=? WHERE id=? AND status='Draft' AND finalized_at IS NULL");
        $finalized->execute([$_SESSION['user']['id'],$_SESSION['user']['id'],$orderId]);
        if ($finalized->rowCount() !== 1) throw new RuntimeException('This Sales Order was already finalized.');
    }
    $pdo->prepare("UPDATE withdrawals SET status='Sales Order',updated_by=? WHERE id=? AND status NOT IN ('Cancelled','Invoiced','Invoice Preparation') AND NOT EXISTS (SELECT 1 FROM invoices WHERE invoices.withdrawal_id=? AND invoices.finalized_at IS NOT NULL)")
        ->execute([$_SESSION['user']['id'],$order['withdrawal_id'],$order['withdrawal_id']]);
    log_activity($pdo,$finalize ? 'FINALIZE_SALES_ORDER' : 'SAVE_DRAFT','sales_order',$orderId,($finalize ? 'Finalized' : 'Saved local Sales Order draft').' '.$number.' for withdrawal '.$withdrawalNo.' with '.count($validItems).' line(s)');
    $pdo->commit();
    flash('success',$finalize ? 'Sales Order finalized and locked. It was not sent to QuickBooks.' : 'Sales Order draft saved locally. It was not sent to QuickBooks.');
} catch (Throwable $e) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    $message = $e instanceof PDOException ? 'Unable to save this Sales Order. Check that its number is unique and the Sales Order migration has been applied.' : $e->getMessage();
    if ($orderId && is_array($_POST['items'] ?? null)) {
        $headers = [];
        foreach (['so_number','customer_id','sales_order_date','po_no','memo'] as $field) $headers[$field] = is_scalar($_POST[$field] ?? null) ? (string)$_POST[$field] : '';
        $items = [];
        foreach ($_POST['items'] as $item) {
            if (!is_array($item)) continue;
            $row = [];
            foreach (['product_id','description','site_id','ordered_quantity','lot_number','u_m','rate','class_name','line_status','fulfilled_quantity','expiration_date','tax_code','source_unit','source_quantity','conversion_factor'] as $field) $row[$field] = is_scalar($item[$field] ?? null) ? (string)$item[$field] : '';
            $items[] = $row;
        }
        $_SESSION['_sales_order_form'] = ['id'=>$orderId,'header'=>$headers,'items'=>$items];
    }
    flash('danger',$message);
}
header('Location: ' . APP_BASE_URL . '/frontend/sales_order_preparation.php?withdrawal_no=' . rawurlencode($withdrawalNo));
exit;
