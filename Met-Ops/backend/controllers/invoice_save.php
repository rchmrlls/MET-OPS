<?php
declare(strict_types=1);
require_once __DIR__ . '/../config/app.php';
require_login();
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: ' . APP_BASE_URL . '/frontend/withdrawals.php'); exit;
}
verify_csrf();
$pdo = db();
$hasLockVersion = database_column_exists($pdo, 'invoices', 'lock_version');
$invoiceId = filter_var($_POST['invoice_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
$saveAction = $_POST['save_action'] ?? 'draft';
if (!in_array($saveAction, ['draft', 'finalize'], true)) {
    http_response_code(400);
    exit('Invalid invoice action.');
}
$finalize = $saveAction === 'finalize';
$no = is_string($_POST['withdrawal_no'] ?? null) ? trim($_POST['withdrawal_no']) : '';
$validDate = static function (string $value): bool {
    $d = DateTimeImmutable::createFromFormat('!Y-m-d', $value);
    $errors = DateTimeImmutable::getLastErrors();
    return $d !== false && $d->format('Y-m-d') === $value && ($errors === false || ($errors['warning_count'] === 0 && $errors['error_count'] === 0));
};
try {
    if (!$invoiceId || $no === '') throw new RuntimeException('Invoice draft was not found.');
    $pdo->beginTransaction();
    $s = $pdo->prepare('SELECT i.*,w.withdrawal_no,w.status AS withdrawal_status FROM invoices i JOIN withdrawals w ON w.id=i.withdrawal_id WHERE i.id=? FOR UPDATE');
    $s->execute([$invoiceId]); $inv = $s->fetch();
    if (!$inv || $inv['withdrawal_no'] !== $no) throw new RuntimeException('Invoice draft was not found.');
    $postedVersion = filter_var($_POST['lock_version'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
    if ($hasLockVersion && (!$postedVersion || $postedVersion !== (int)$inv['lock_version'])) throw new RuntimeException('This transaction has been updated by another employee. Reload the latest version and review your changes before saving again.');
    if ($inv['finalized_at'] !== null) throw new RuntimeException('This invoice has been finalized and is read-only.');
    if ($inv['voided_at'] !== null) throw new RuntimeException('This invoice has been voided and is read-only.');
    if ($inv['withdrawal_status'] === 'Cancelled') throw new RuntimeException('A cancelled withdrawal cannot be invoiced.');
    if (in_array($inv['status'], ['Invoiced', 'Queued', 'Processing', 'Uncertain Result'], true)) throw new RuntimeException('This invoice is locked because it was submitted or may have been submitted to QuickBooks.');
    $invoiceNumber = is_string($_POST['invoice_number'] ?? null) ? trim($_POST['invoice_number']) : '';
    if ($invoiceNumber === '' || mb_strlen($invoiceNumber) > 100) throw new RuntimeException('Invoice Number is required and must be 100 characters or fewer.');
    if ($invoiceNumber !== (string)($inv['invoice_number'] ?? '') && !preg_match('/^LF[0-9]+$/D', $invoiceNumber)) throw new RuntimeException('Enter an LF invoice number using the active LF plus digits format.');
    $customerId = filter_var($_POST['customer_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
    $cs = $pdo->prepare('SELECT id,client_name,tin,business_address,payment_terms FROM clients WHERE id=? AND active=1');
    $cs->execute([$customerId ?: 0]);
    $customer = $cs->fetch();
    if (!$customer) throw new RuntimeException('Select an active customer for this invoice.');
    $customerSnapshot = invoice_print_customer_snapshot($inv, $customer, (int) $customerId);
    $dupe = $pdo->prepare('SELECT id FROM invoices WHERE invoice_number=? AND id<>?'); $dupe->execute([$invoiceNumber, $invoiceId]);
    if ($dupe->fetchColumn()) throw new RuntimeException('That invoice number is already used by another invoice.');
    $date = trim((string)($_POST['invoice_date'] ?? ''));
    if (!$validDate($date)) throw new RuntimeException('Enter a valid invoice date.');
    $po = trim(is_string($_POST['po_no'] ?? null) ? $_POST['po_no'] : '');
    if (mb_strlen($po) > 100) throw new RuntimeException('PO # must be 100 characters or fewer.');
    $memo = $inv['memo'] ?? null;
    if (array_key_exists('memo', $_POST)) {
        if (!is_string($_POST['memo'])) throw new RuntimeException('Memo must be text.');
        $memo = trim($_POST['memo']);
        if (strlen($memo) > 65535) throw new RuntimeException('Memo is too long.');
        if ($memo === '') $memo = null;
    }
    $vatMode = is_string($_POST['print_vat_mode'] ?? null) ? trim($_POST['print_vat_mode']) : '';
    $ewtMode = is_string($_POST['print_ewt_mode'] ?? null) ? trim($_POST['print_ewt_mode']) : '';
    $discountName = is_string($_POST['print_discount_name'] ?? null) ? trim($_POST['print_discount_name']) : '';
    if (!in_array($vatMode, ['Regular', 'Non-VAT', 'Zero Rated', 'Discount'], true)) {
        throw new RuntimeException('Select an invoice VAT treatment.');
    }
    if (!in_array($ewtMode, ['NO EWT', '1% EWT'], true)) {
        throw new RuntimeException('Select a withholding tax treatment.');
    }
    if ($discountName !== '' && !array_key_exists($discountName, invoice_print_discount_options())) {
        throw new RuntimeException('Select a valid invoice discount.');
    }
    $raw = $_POST['items'] ?? [];
    if (!is_array($raw)) throw new RuntimeException('Invoice lines are invalid.');
    $products = $pdo->prepare('SELECT id,product_name,qb_code,qb_description,item_code,description,u_m,qb_list_id,vat_classification FROM products WHERE id=? AND active=1');
    $codeMatches = $pdo->prepare('SELECT id FROM products WHERE LOWER(TRIM(qb_code))=LOWER(TRIM(?))');
    $sites = $pdo->prepare('SELECT id FROM sites WHERE id=? AND active=1');
    $withdrawalLine = $pdo->prepare('SELECT product_id,unit FROM withdrawal_items WHERE id=? AND withdrawal_id=?');
    $existingInvoiceLine = $pdo->prepare('SELECT source_unit FROM invoice_items WHERE id=? AND invoice_id=?');
    $valid = [];
    foreach ($raw as $it) {
        if (!is_array($it)) throw new RuntimeException('Invoice lines are invalid.');
        $productId = filter_var($it['product_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
        $qtyRaw = trim((string)($it['quantity'] ?? '')); $priceRaw = trim((string)($it['price_each'] ?? ''));
        if (!$productId && $qtyRaw === '' && $priceRaw === '') continue;
        if (!$productId) throw new RuntimeException('Select a valid product in DESCRIPTION for every invoice line.');
        if (!preg_match('/^\d{1,9}$/D', $qtyRaw) || (float)$qtyRaw <= 0) throw new RuntimeException('Quantity must be a positive whole number.');
        if ($priceRaw === '') throw new RuntimeException('Enter a unit price for each line marked Manual Entry Required.');
        $plainPrice = preg_match('/^\d{1,10}(?:\.\d{1,2})?$/D', $priceRaw);
        $groupedPrice = preg_match('/^\d{1,3}(?:,\d{3})+(?:\.\d{1,2})?$/D', $priceRaw);
        if (!$plainPrice && !$groupedPrice) throw new RuntimeException('PRICE EACH must be a non-negative amount with valid comma grouping and up to two decimal places.');
        $priceRaw = str_replace(',', '', $priceRaw);
        if (strlen(explode('.', $priceRaw, 2)[0]) > 10) throw new RuntimeException('PRICE EACH exceeds the supported amount.');
        $products->execute([$productId]); $product = $products->fetch();
        if (!$product) throw new RuntimeException('A selected product is inactive or invalid.');
        if (!in_array($product['vat_classification'], ['vatable', 'non_vatable'], true)) throw new RuntimeException('This product needs a VAT Classification in Products & Sites before it can be used on an invoice.');
        $submittedCode = trim((string)($it['item_code'] ?? ''));
        if ($submittedCode === '' || strcasecmp($submittedCode, trim((string)$product['qb_code'])) !== 0) throw new RuntimeException('The selected QB Code does not match this product. Select the intended invoice item again.');
        $codeMatches->execute([$submittedCode]); $mappedIds=$codeMatches->fetchAll(PDO::FETCH_COLUMN);
        if (count($mappedIds)!==1 || (int)$mappedIds[0] !== (int)$product['id']) throw new RuntimeException('This QB Code is missing or ambiguous in Product Master. Correct the mapping before saving.');
        $siteId = filter_var($it['site_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
        $sites->execute([$siteId ?: 0]); if (!$sites->fetchColumn()) throw new RuntimeException('Select an active SITE for every line.');
        $tax = (string)($it['tax_code'] ?? '');
        if (!in_array($tax, ['Non', 'Tax', 'Exempt'], true)) throw new RuntimeException('Select a valid TAX value.');
        $printType = (string)($it['print_type'] ?? '');
        if (!in_array($printType, ['Regular', 'Non-Vat'], true)) throw new RuntimeException('Select a valid PRINT TYPE for every invoice line.');
        $expiry = trim((string)($it['expiration_date'] ?? ''));
        if ($expiry !== '' && !$validDate($expiry)) throw new RuntimeException('Enter a valid EXPIRATION DATE or leave it blank.');
        $qty = (int)$qtyRaw; $price = (float)$priceRaw;
        $source = ($it['source_type'] ?? '') === 'ADDITIONAL' ? 'ADDITIONAL' : 'WITHDRAWAL';
        $wi = filter_var($it['withdrawal_item_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
        $lineId = filter_var($it['id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
        $sourceUnit = null;
        if ($source === 'WITHDRAWAL' && $wi) {
            $withdrawalLine->execute([$wi, $inv['withdrawal_id']]);
            $sourceItem = $withdrawalLine->fetch();
            if (!$sourceItem || ($sourceItem['product_id'] !== null && (int)$sourceItem['product_id'] !== (int)$product['id'])) throw new RuntimeException('A source invoice line no longer matches this withdrawal product.');
            $sourceUnit = $sourceItem['unit'] ?? 'box';
        } elseif ($source === 'WITHDRAWAL' && $lineId) {
            $existingInvoiceLine->execute([$lineId, $invoiceId]);
            $sourceUnit = $existingInvoiceLine->fetchColumn();
            if ($sourceUnit === false) throw new RuntimeException('A source invoice line is no longer available.');
            $sourceUnit = $sourceUnit === null ? 'box' : $sourceUnit;
        } elseif ($source === 'WITHDRAWAL') {
            throw new RuntimeException('A source withdrawal line is required for every withdrawal invoice item.');
        }
        if ($sourceUnit !== null && !in_array($sourceUnit, ['box', 'packs'], true)) throw new RuntimeException('An invoice line has an invalid source unit.');
        if (mb_strlen($it['lot_number'] ?? '') > 100 || mb_strlen($it['item_code'] ?? '') > 100 || mb_strlen($it['description'] ?? '') > 255 || mb_strlen($it['u_m'] ?? '') > 40) throw new RuntimeException('A line value exceeds its allowed length.');
        $valid[] = ['product'=>$product,'site'=>$siteId,'qty'=>$qty,'price'=>$price,'tax'=>$tax,'print_type'=>$printType,'expiry'=>$expiry ?: null,'lot'=>trim((string)($it['lot_number'] ?? '')),'code'=>trim((string)($it['item_code'] ?? '')),'desc'=>trim((string)($it['description'] ?? '')),'um'=>trim((string)($it['u_m'] ?? '')),'source'=>$source,'source_unit'=>$sourceUnit,'wi'=>$source === 'WITHDRAWAL' && $wi ? $wi : null];
    }
    if (!$valid) throw new RuntimeException('Add at least one valid invoice line.');
    $calculationItems = [];
    foreach ($valid as $line) {
        $amount = round($line['qty'] * $line['price'], 2, PHP_ROUND_HALF_UP);
        $calculationItems[] = [
            'amount' => number_format($amount, 2, '.', ''),
            'tax_code' => $line['tax'],
            'print_type' => $line['print_type'],
        ];
    }
    $totals = calculate_invoice_print_totals(
        $calculationItems,
        $vatMode,
        $discountName !== '' ? $discountName : null,
        $ewtMode
    );
    $pdo->prepare(
        'UPDATE invoices SET customer_id=?,customer_name_snapshot=?,customer_tin_snapshot=?,
         customer_address_snapshot=?,customer_terms_snapshot=?,invoice_number=?,invoice_date=?,
         po_no=?,memo=?,print_vat_mode=?,print_discount_name=?,print_ewt_mode=?,print_subtotal=?,
         print_discount_amount=?,print_regular_sales=?,print_vat_amount=?,print_zero_rated_sales=?,
         print_non_vat_sales=?,print_withholding_amount=?,print_total_due=?,status="Draft",updated_by=?' . ($hasLockVersion ? ',lock_version=lock_version+1' : '') . '
         WHERE id=?'
    )->execute([
        $customerId,
        $customerSnapshot['customer_name_snapshot'],
        $customerSnapshot['customer_tin_snapshot'],
        $customerSnapshot['customer_address_snapshot'],
        $customerSnapshot['customer_terms_snapshot'],
        $invoiceNumber,
        $date,
        $po ?: null,
        $memo,
        $vatMode,
        $discountName !== '' ? $discountName : null,
        $ewtMode,
        $totals['subtotal'],
        $totals['discount_amount'],
        $totals['regular_sales'],
        $totals['vat_amount'],
        $totals['zero_rated_sales'],
        $totals['non_vat_sales'],
        $totals['withholding_amount'],
        $totals['total_due'],
        $_SESSION['user']['id'],
        $invoiceId
    ]);
    $pdo->prepare('DELETE FROM invoice_items WHERE invoice_id=?')->execute([$invoiceId]);
    $ins = $pdo->prepare('INSERT INTO invoice_items(invoice_id,withdrawal_item_id,source_type,source_unit,product_id,site_id,product_name,quantity,lot_number,item_code,description,u_m,price_each,amount,tax_code,print_type,expiration_date,created_by,updated_by,price_source) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)');
    foreach ($valid as $line) {
        $p = $line['product'];
        $amount = round($line['qty'] * $line['price'], 2, PHP_ROUND_HALF_UP);
        $priceSource = $line['price'] == 0.0 ? 'explicit_zero' : 'mfc_entered';
        $ins->execute([$invoiceId,$line['wi'],$line['source'],$line['source_unit'],$p['id'],$line['site'],$p['product_name'],$line['qty'],$line['lot'] ?: null,$p['qb_code'], $p['qb_description'],$line['um'],$line['price'],$amount,$line['tax'],$line['print_type'],$line['expiry'],$_SESSION['user']['id'],$_SESSION['user']['id'],$priceSource]);
    }
    if ($finalize) {
        $finalizeStmt = $pdo->prepare('UPDATE invoices SET finalized_at=NOW(), finalized_by=?, updated_by=? WHERE id=? AND finalized_at IS NULL');
        $finalizeStmt->execute([$_SESSION['user']['id'], $_SESSION['user']['id'], $invoiceId]);
        if ($finalizeStmt->rowCount() !== 1) throw new RuntimeException('This invoice was already finalized.');
        $pdo->prepare("UPDATE withdrawals SET status='Invoiced',updated_by=? WHERE id=? AND status<>'Cancelled'")
            ->execute([$_SESSION['user']['id'], $inv['withdrawal_id']]);
    }
    log_activity($pdo,$finalize ? 'FINALIZE_INVOICE' : 'SAVE_DRAFT','invoice',$invoiceId,($finalize ? 'Finalized' : 'Saved draft for').' '.$no.' with '.count($valid).' line(s)');
    $pdo->commit(); flash('success',$finalize ? 'Invoice finalized. Ordinary editing is now locked.' : 'Invoice draft saved.');
} catch (Throwable $e) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    $message = $e instanceof PDOException && str_contains($e->getMessage(), '1062') ? 'That invoice number is already assigned. Enter a different LF number.' : ($e instanceof PDOException ? 'Unable to save invoice draft. Check the invoice number and database connection.' : $e->getMessage());
    flash('danger',$message);
}
header('Location: ' . APP_BASE_URL . '/frontend/invoice_preparation.php?withdrawal_no=' . rawurlencode($no)); exit;
