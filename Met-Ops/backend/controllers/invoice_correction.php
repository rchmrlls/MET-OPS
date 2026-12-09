<?php
declare(strict_types=1);
require_once __DIR__ . '/../config/app.php';
require_admin();
if ($_SERVER['REQUEST_METHOD'] !== 'POST') { http_response_code(405); exit('POST required.'); }
verify_csrf();
$pdo = db();
$hasLockVersion = database_column_exists($pdo, 'invoices', 'lock_version');
$invoiceId = filter_var($_POST['invoice_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
$action = $_POST['action'] ?? '';
$reason = trim(is_string($_POST['void_reason'] ?? null) ? $_POST['void_reason'] : '');
$no = '';
try {
    if (!$invoiceId || !in_array($action, ['void','copy','void_copy'], true)) throw new RuntimeException('Invalid invoice correction request.');
    if (in_array($action, ['void','void_copy'], true) && ($reason === '' || mb_strlen($reason) > 500)) throw new RuntimeException('Enter a reason of 1 to 500 characters.');
    if (in_array($action, ['copy','void_copy'], true)) acquire_invoice_number_lock($pdo);
    $pdo->beginTransaction();
    $q=$pdo->prepare('SELECT i.*,w.withdrawal_no,w.status AS withdrawal_status FROM invoices i JOIN withdrawals w ON w.id=i.withdrawal_id WHERE i.id=? FOR UPDATE');
    $q->execute([$invoiceId]); $source=$q->fetch();
    if (!$source) throw new RuntimeException('Invoice not found.');
    $postedVersion = filter_var($_POST['lock_version'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
    if ($hasLockVersion && (!$postedVersion || $postedVersion !== (int)$source['lock_version'])) throw new RuntimeException('This transaction has been updated by another employee. Reload the latest version and review your changes before saving again.');
    $no=(string)$source['withdrawal_no'];
    if ($source['withdrawal_status']==='Cancelled') throw new RuntimeException('A cancelled withdrawal cannot be corrected.');
    if ($action==='copy' && $source['voided_at']===null) throw new RuntimeException('Void the active invoice before creating its replacement copy.');
    if (in_array($action,['void','void_copy'],true) && ($source['finalized_at']===null || $source['voided_at']!==null)) throw new RuntimeException('Only a finalized, not-yet-voided invoice can be voided.');
    if (in_array($action,['void','void_copy'],true)) {
        $versionUpdate = $hasLockVersion ? ',lock_version=lock_version+1' : '';
        $u=$pdo->prepare('UPDATE invoices SET voided_at=NOW(),voided_by=?,void_reason=?'.$versionUpdate.' WHERE id=? AND voided_at IS NULL AND finalized_at IS NOT NULL');
        $u->execute([$_SESSION['user']['id'],$reason,$invoiceId]);
        if ($u->rowCount()!==1) throw new RuntimeException('The invoice state changed. Reload and try again.');
    }
    if (in_array($action,['copy','void_copy'],true)) {
        if ($source['withdrawal_status']==='Cancelled') throw new RuntimeException('A cancelled withdrawal cannot receive a replacement invoice.');
        $number=next_invoice_number($pdo);
        $insert=$pdo->prepare('INSERT INTO invoices(withdrawal_id,source_invoice_id,customer_id,customer_name_snapshot,customer_tin_snapshot,customer_address_snapshot,customer_terms_snapshot,invoice_number,invoice_date,po_no,memo,print_vat_mode,print_discount_name,print_ewt_mode,status,created_by,updated_by) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?, ?,\'Draft\',?,?)');
        $insert->execute([$source['withdrawal_id'],$invoiceId,$source['customer_id'],$source['customer_name_snapshot'],$source['customer_tin_snapshot'],$source['customer_address_snapshot'],$source['customer_terms_snapshot'],$number,date('Y-m-d'),$source['po_no'],$source['memo'],$source['print_vat_mode'],$source['print_discount_name'],$source['print_ewt_mode'],$_SESSION['user']['id'],$_SESSION['user']['id']]);
        $newId=(int)$pdo->lastInsertId();
        $copy=$pdo->prepare('INSERT INTO invoice_items(invoice_id,withdrawal_item_id,source_type,source_unit,product_id,site_id,product_name,quantity,lot_number,item_code,description,u_m,price_each,amount,tax_code,print_type,expiration_date,created_by,updated_by,price_source) SELECT ?,withdrawal_item_id,source_type,source_unit,product_id,site_id,product_name,quantity,lot_number,item_code,description,u_m,price_each,amount,tax_code,print_type,expiration_date,?, ?,price_source FROM invoice_items WHERE invoice_id=?');
        $copy->execute([$newId,$_SESSION['user']['id'],$_SESSION['user']['id'],$invoiceId]);
        if ($copy->rowCount()<1) throw new RuntimeException('The source invoice has no saved lines to copy.');
        $pdo->prepare("UPDATE withdrawals SET status='Invoice Preparation',updated_by=? WHERE id=? AND status<>'Cancelled'")->execute([$_SESSION['user']['id'],$source['withdrawal_id']]);
    } elseif ($action==='void') {
        $pdo->prepare("UPDATE withdrawals SET status=CASE WHEN EXISTS (SELECT 1 FROM invoices ai WHERE ai.withdrawal_id=? AND ai.voided_at IS NULL AND ai.finalized_at IS NOT NULL) THEN 'Invoiced' WHEN EXISTS (SELECT 1 FROM sales_orders so WHERE so.withdrawal_id=?) THEN 'Sales Order' ELSE 'Ready for Invoicing' END,updated_by=? WHERE id=? AND status<>'Cancelled'")
            ->execute([$source['withdrawal_id'],$source['withdrawal_id'],$_SESSION['user']['id'],$source['withdrawal_id']]);
    }
    log_activity($pdo,strtoupper($action),'invoice',$invoiceId,'Invoice correction for '.$source['invoice_number'].($action==='void' || $action==='void_copy' ? '; reason: '.$reason : ''));
    $pdo->commit();
    if (in_array($action,['copy','void_copy'],true)) { release_invoice_number_lock($pdo); flash('success',($action==='void_copy'?'Voided '.$source['invoice_number'].' and created replacement ':'Created replacement draft ').$number.'.'); header('Location: '.APP_BASE_URL.'/frontend/invoice_preparation.php?withdrawal_no='.rawurlencode($no)); exit; }
    flash('success','Invoice '.$source['invoice_number'].' was voided and retained for audit.');
} catch (Throwable $e) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    try { release_invoice_number_lock($pdo); } catch (Throwable) {}
    flash('danger',$e instanceof PDOException ? 'Unable to complete the invoice correction. Check uniqueness and database migration status.' : $e->getMessage());
}
header('Location: '.APP_BASE_URL.'/frontend/invoices.php'); exit;
