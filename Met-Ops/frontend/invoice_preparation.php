<?php

//declare(strict_types=1);
$page_title = 'Invoice Preparation';
require __DIR__ . '/includes/layout_start.php';
require_once __DIR__ . '/../backend/core/invoice_pricing.php';

$pdo = db();
$no = trim($_GET['withdrawal_no'] ?? '');
$sites = get_sites($pdo);
$defaultSiteId = null;
foreach ($sites as $site) {
    if (strcasecmp(trim((string) $site['site_name']), 'High Tower Cold Storage') === 0) {
        $defaultSiteId = (int) $site['id'];
        break;
    }
}

$s = $pdo->prepare(
    'SELECT w.*, c.client_name, c.tin, c.business_address, c.payment_terms
     FROM withdrawals w
     JOIN clients c ON c.id = w.client_id
     WHERE w.withdrawal_no = ?'
);
$s->execute([$no]);
$w = $s->fetch();

if (!$w) {
    echo '<div class="alert alert-warning">Select a saved withdrawal before preparing an invoice.</div>
      <a class="btn btn-primary mb-3" href="withdrawals.php">Choose withdrawal</a>';
    require __DIR__ . '/includes/footer.php';
    exit;
}
$s = $pdo->prepare('SELECT * FROM invoices WHERE withdrawal_id = ? AND voided_at IS NULL ORDER BY id DESC LIMIT 1');
$s->execute([$w['id']]);
$inv = $s->fetch();
$createdInvoiceNow = false;
$initialPriceSources = [];

if (!$inv) {
    if (in_array($w['status'], ['Cancelled', 'Invoiced'], true)) {
        echo '<div class="alert alert-warning">This withdrawal is ' . e($w['status']) . ' and cannot start a new invoice draft.</div><a class="btn btn-light mb-3" href="withdrawals.php">Return to register</a>';
        require __DIR__ . '/includes/footer.php';
        exit;
    }
    acquire_invoice_number_lock($pdo);
    $pdo->beginTransaction();
    $generatedInvoiceNumber = next_invoice_number($pdo);

    $s = $pdo->prepare(
        'INSERT INTO invoices
         (withdrawal_id, customer_id, customer_name_snapshot, customer_tin_snapshot,
          customer_address_snapshot, customer_terms_snapshot, invoice_number, invoice_date, po_no,
          status, created_by, updated_by)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, "Draft", ?, ?)'
    );

    $s->execute([
        $w['id'],
        $w['client_id'],
        $w['client_name'],
        $w['tin'],
        $w['business_address'],
        $w['payment_terms'],
        $generatedInvoiceNumber,
        $w['form_date'],
        $w['po_no'],
        $_SESSION['user']['id'],
        $_SESSION['user']['id']
    ]);

    $iid = (int) $pdo->lastInsertId();

    $s = $pdo->prepare(
        'SELECT wi.*, p.qb_code, p.qb_description, p.u_m, p.vat_classification,
                p.packs_per_box
         FROM withdrawal_items wi
         LEFT JOIN products p ON p.id = wi.product_id
         WHERE wi.withdrawal_id = ?
         ORDER BY wi.line_no'
    );

    $s->execute([$w['id']]);
    $copy = $s->fetchAll();
    $resolvedPrices = invoice_pricing_resolve_latest(
        $pdo,
        (int) $w['client_id'],
        (string) $w['form_date'],
        $copy,
        $iid
    );

    $ins = $pdo->prepare(
        'INSERT INTO invoice_items
         (invoice_id, withdrawal_item_id, source_type, source_unit, product_id, site_id,
          product_name, quantity, item_code, description, u_m,
          price_each, amount, tax_code, created_by, updated_by)
         VALUES (?, ?, "WITHDRAWAL", ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)'
    );

    foreach ($copy as $it) {
        $resolvedPrice = invoice_pricing_for_line($resolvedPrices, $it['product_id'] ?? null, $it['u_m'] ?? null);
        $price = $resolvedPrice === null ? 0.0 : (float) $resolvedPrice['price_each'];
        $sourceQuantity = (int) $it['quantity'];
        $packsPerBox = (int) ($it['packs_per_box'] ?? 0);
        $isPacks = ($it['unit'] ?? 'box') === 'packs';
        $quantity = !$isPacks && $packsPerBox > 0 && $sourceQuantity <= intdiv(999999999, $packsPerBox)
            ? $sourceQuantity * $packsPerBox
            : $sourceQuantity;

        $ins->execute([
            $iid,
            $it['id'],
            ($it['unit'] ?? 'box') === 'packs' ? 'packs' : 'box',
            $it['product_id'],
            $defaultSiteId,
            $it['product_name'],
            $quantity,
            $it['qb_code'],
            $it['qb_description'],
            $it['u_m'],
            $price,
            $price * $quantity,
            ($it['vat_classification'] ?? '') === 'vatable' ? 'Tax' : 'Non',
            $_SESSION['user']['id'],
            $_SESSION['user']['id']
        ]);
        $lineId = (int) $pdo->lastInsertId();
        $initialPriceSources[$lineId] = $resolvedPrice === null
            ? ['source' => 'manual_required']
            : $resolvedPrice;
    }

    $pdo->prepare(
        "UPDATE withdrawals SET status = ?, updated_by = ? WHERE id = ? AND status NOT IN ('Cancelled','Invoiced')"
    )->execute([
        'Invoice Preparation',
        $_SESSION['user']['id'],
        $w['id']
    ]);

    $pdo->commit();
    release_invoice_number_lock($pdo);
    $createdInvoiceNow = true;

    $s = $pdo->prepare('SELECT * FROM invoices WHERE id = ?');
    $s->execute([$iid]);
    $inv = $s->fetch();
}

$s = $pdo->prepare(
    'SELECT ii.*, si.site_name, COALESCE(ii.source_unit, wi.unit, "box") AS source_unit
     FROM invoice_items ii
     LEFT JOIN sites si ON si.id = ii.site_id
     LEFT JOIN withdrawal_items wi ON wi.id = ii.withdrawal_item_id
     WHERE ii.invoice_id = ?
     ORDER BY ii.id'
);
$s->execute([$inv['id']]);
$lines = $s->fetchAll();
$customerPriceVersions = invoice_pricing_find_customer_prices(
    $pdo,
    (int)$inv['customer_id'],
    array_map(static fn(array $line): array => ['product_id' => $line['product_id'], 'u_m' => $line['u_m']], $lines)
);

$products = get_products($pdo);
$products = array_values(array_filter($products, static fn($p) => trim((string)($p['qb_code'] ?? '')) !== ''));
$customers = $pdo->query('SELECT id,client_name,qb_list_id FROM clients WHERE active=1 ORDER BY client_name')->fetchAll();
$discountOptions = invoice_print_discount_options();
$finalized = $inv['finalized_at'] !== null;
$voided = $inv['voided_at'] !== null;
$locked = $finalized || $voided || in_array($inv['status'], ['Invoiced', 'Queued', 'Processing', 'Uncertain Result'], true);

$sum = 0;
foreach ($lines as $ln) {
    $sum += (float) $ln['amount'];
}
$priceUiByLineId = [];
foreach ($lines as $ln) {
    $lineId = (int) $ln['id'];
    $source = $createdInvoiceNow
        ? ($initialPriceSources[$lineId] ?? ['source' => 'manual_required'])
        : ['source' => 'saved'];
    if ($source['source'] === 'customer') {
        $sourceLabel = 'Customer Price (current) Â· review for backdated invoices';
    } elseif ($source['source'] === 'historical') {
        $sourceDate = DateTimeImmutable::createFromFormat('!Y-m-d', (string) $source['invoice_date']);
        $sourceLabel = 'Previous Invoice Price';
        if ($sourceDate) {
            $sourceLabel .= ' · Last invoice: '
                . (trim((string) ($source['invoice_number'] ?? '')) !== '' ? (string) $source['invoice_number'] : 'number unavailable')
                . ' | ' . $sourceDate->format('M j, Y');
        }
    } elseif ($source['source'] === 'manual_required') {
        $sourceLabel = 'Manual Entry Required · No saved customer or invoice price';
    } else {
        $sourceLabel = 'Saved invoice price';
    }
    $priceUiByLineId[$lineId] = [
        'source' => $source['source'],
        'label' => $sourceLabel,
        'value' => $createdInvoiceNow && $source['source'] === 'manual_required'
            ? ''
            : number_format((float) $ln['price_each'], 2, '.', ','),
        'customer_price_version' => (int)(invoice_pricing_for_line($customerPriceVersions, $ln['product_id'] ?? null, $ln['u_m'])['version'] ?? 0),
        'customer_saved_price' => invoice_pricing_for_line($customerPriceVersions, $ln['product_id'] ?? null, $ln['u_m'])['price_each'] ?? '',
    ];
}
?>

<div class="page-intro">
    <div>
        <!-- QuickBooks-specific heading temporarily disabled: <h2>Prepare QuickBooks Invoice</h2> -->
        <h2>Prepare Invoice</h2>
        <p>
            Invoice draft for withdrawal <?= e($no) ?>.
            Invoice edits never overwrite the original withdrawal.
        </p>
    </div>

    <div class="toolbar">
        <?php if (!$voided && !empty($inv['invoice_number'])): ?>
            <span class="status-pill <?= $inv['printed_at'] === null ? 'status-warning' : 'status-success' ?>" data-invoice-print-status="<?= (int) $inv['id'] ?>"><?= $inv['printed_at'] === null ? 'NOT PRINTED' : 'PRINTED' ?></span>
            <a data-invoice-print href="invoice_print.php?invoice_id=<?= (int) $inv['id'] ?>" class="btn btn-outline-primary">
                <i class="bi bi-printer" aria-hidden="true"></i>
                Print Invoice
            </a>
        <?php endif; ?>
        <a href="withdrawals.php" class="btn btn-light">
            <i class="bi bi-arrow-left" aria-hidden="true"></i>
            Select withdrawal
        </a>
    </div>
</div>

<!-- QuickBooks connection and posting notice temporarily disabled.
<div class="notice warning">
    <strong>QuickBooks posting is unavailable:</strong>
    this installation has no Web Connector service or verified company-file mappings. Drafts save locally; sending is disabled to prevent unsupported fields or duplicate inventory effects.
</div> -->

<form
    method="post"
    action="<?= e(APP_BASE_URL) ?>/backend/controllers/invoice_save.php"
    id="invoiceForm">
    <input type="hidden" name="_csrf" value="<?= e(csrf_token()) ?>">
    <input type="hidden" name="invoice_id" value="<?= (int) $inv['id'] ?>">
    <input type="hidden" name="lock_version" value="<?= (int) ($inv['lock_version'] ?? 1) ?>">
    <input type="hidden" name="withdrawal_no" value="<?= e($no) ?>">
    <input type="hidden" name="save_action" value="draft" data-save-action>

    <section class="panel">
        <div class="panel-header">
            <div>
                <h3>Invoice Header</h3>
                <p>Source withdrawal and invoice details</p>
            </div>

            <span class="status-pill <?= e(status_class($inv['status'])) ?>">
                <?= $voided ? 'Voided' : ($finalized ? 'Finalized' : e($inv['status'])) ?>
            </span>
        </div>

        <div class="panel-body">
            <div class="row g-3">
                <div class="col-md-3">
                    <label class="form-label">Source Withdrawal No.</label>
                    <input class="form-control" value="<?= e($no) ?>" readonly>
                </div>

                <div class="col-md-3">
                    <label class="form-label">CUSTOMER NAME <span class="required-mark">*</span></label>
                    <select class="form-select" id="invoiceCustomer" name="customer_id" required <?= $locked ? 'disabled' : '' ?>>
                        <option value="">Select customer</option>
                        <?php foreach ($customers as $customer): ?>
                            <option value="<?= (int)$customer['id'] ?>" <?= (int)$inv['customer_id'] === (int)$customer['id'] ? 'selected' : '' ?>><?= e($customer['client_name']) ?><?php if (false): ?> — QuickBooks mapping required<?php endif; ?></option>
                        <?php endforeach; ?>
                    </select>
                    <?php if (!$locked): ?><div class="form-text">Defaults to the source withdrawal customer. Changing it affects this invoice only.</div><?php endif; ?>
                </div>
                <div class="col-md-3">
                    <label class="form-label">INVOICE NUMBER <span class="required-mark">*</span></label>
                    <input class="form-control" name="invoice_number" maxlength="100" value="<?= e($inv['invoice_number'] ?? '') ?>" required <?= $locked ? 'readonly' : '' ?>>
                </div>

                <div class="col-md-3">
                    <label class="form-label">
                        Invoice Date
                    </label>
                    <input
                        class="form-control"
                        type="date"
                        id="invoiceDate"
                        name="invoice_date"
                        value="<?= e($inv['invoice_date']) ?>"
                        required
                        <?= $locked ? 'readonly' : '' ?>>
                </div>

                <div class="col-md-3">
                    <label class="form-label">PO #</label>
                    <input
                        class="form-control"
                        name="po_no"
                        value="<?= e($inv['po_no'] ?? '') ?>"
                        <?= $locked ? 'readonly' : '' ?>>
                </div>

                <div class="col-md-3">
                    <label class="form-label" for="invoiceMemo">Memo</label>
                    <textarea
                        class="form-control"
                        id="invoiceMemo"
                        name="memo"
                        rows="1"
                        <?= $locked ? 'readonly' : '' ?>><?= e($inv['memo'] ?? '') ?></textarea>
                </div>
                <div class="col-md-3">
                    <label class="form-label" for="printVatMode">Invoice VAT treatment <span class="required-mark">*</span></label>
                    <select class="form-select" id="printVatMode" name="print_vat_mode" required <?= $locked ? 'disabled' : '' ?>>
                        <option value="">Select VAT treatment</option>
                        <?php foreach (['Regular', 'Non-VAT', 'Zero Rated', 'Discount'] as $vatMode): ?>
                            <option value="<?= e($vatMode) ?>" <?= $vatMode === 'Discount' ? 'disabled' : '' ?> <?= ($inv['print_vat_mode'] ?? '') === $vatMode ? 'selected' : '' ?>><?= e($vatMode) ?><?= $vatMode === 'Discount' ? ' — unavailable pending business rule' : '' ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="col-md-3">
                    <label class="form-label" for="printDiscount">Discount</label>
                    <select class="form-select" id="printDiscount" name="print_discount_name" <?= $locked ? 'disabled' : '' ?>>
                        <option value="">No discount</option>
                        <?php foreach ($discountOptions as $discountName => $discountRate): ?>
                            <option value="<?= e($discountName) ?>" disabled <?= ($inv['print_discount_name'] ?? '') === $discountName ? 'selected' : '' ?>><?= e($discountName) ?> — unavailable pending business rule</option>
                        <?php endforeach; ?>
                    </select>
                    <div class="form-text">Discount options are disabled because the workbook produces formula errors or conflicting totals for these scenarios. No discount is currently supported.</div>
                </div>
                <div class="col-md-3">
                    <label class="form-label" for="printEwtMode">Withholding tax <span class="required-mark">*</span></label>
                    <select class="form-select" id="printEwtMode" name="print_ewt_mode" required <?= $locked ? 'disabled' : '' ?>>
                        <option value="">Select withholding treatment</option>
                        <?php foreach (['NO EWT', '1% EWT'] as $ewtMode): ?>
                            <option value="<?= e($ewtMode) ?>" <?= ($inv['print_ewt_mode'] ?? '') === $ewtMode ? 'selected' : '' ?>><?= e($ewtMode) ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
            </div>
        </div>
    </section>

    <section class="panel">
        <div class="panel-header">
            <div>
                <h3>Invoice Lines</h3>
                <p>Site, quantity, optional lot/expiration, item details, price and tax.</p>
            </div>

            <?php if (!$locked): ?>
                <div class="toolbar">
                    <button
                        type="button"
                        class="btn btn-light"
                        id="addInvoiceLine">
                        <i class="bi bi-plus-lg" aria-hidden="true"></i>
                        Add invoice-only item
                    </button>
                </div>
            <?php endif; ?>
        </div>

        <div class="table-responsive">
            <table class="table invoice-lines-table" id="invoiceLines" data-pagination-exempt>
                <colgroup>
                    <col class="invoice-col-site">
                    <col class="invoice-col-quantity">
                    <col class="invoice-col-lot">
                    <col class="invoice-col-item-code">
                    <col class="invoice-col-description">
                    <col class="invoice-col-unit">
                    <col class="invoice-col-price">
                    <col class="invoice-col-amount">
                    <col class="invoice-col-expiration">
                    <col class="invoice-col-tax">
                    <col class="invoice-col-print-type">
                </colgroup>
                <thead>
                    <tr>
                        <th>SITE</th>
                        <th>QUANTITY</th>
                        <th>LOT NUMBER</th>
                        <th>ITEM CODE</th>
                        <th>DESCRIPTION</th>
                        <th>U/M</th>
                        <th>PRICE EACH (PHP)</th>
                        <th>AMOUNT (PHP)</th>
                        <th>EXPIRATION DATE</th>
                        <th>TAX</th>
                        <th>PRINT TYPE</th>
                    </tr>
                </thead>

                <tbody>
                    <?php foreach ($lines as $i => $ln): $selectedSiteId = ($ln['site_id'] ?? '') !== '' ? (int) $ln['site_id'] : $defaultSiteId; ?>
                        <tr>
                            <td>
                                <select class="form-select table-input" name="items[<?= $i ?>][site_id]" required <?= $locked ? 'disabled' : '' ?>>
                                    <option value="">Select site</option><?php foreach ($sites as $site): ?><option value="<?= (int)$site['id'] ?>" <?= $selectedSiteId === (int)$site['id'] ? 'selected' : '' ?>><?= e($site['site_name']) ?></option><?php endforeach; ?>
                                </select>
                                <input
                                    type="hidden"
                                    name="items[<?= $i ?>][id]"
                                    value="<?= (int) $ln['id'] ?>">
                                <input
                                    type="hidden"
                                    name="items[<?= $i ?>][source_type]"
                                    value="<?= e($ln['source_type']) ?>">
                                <input
                                    type="hidden"
                                    name="items[<?= $i ?>][withdrawal_item_id]"
                                    value="<?= e($ln['withdrawal_item_id'] ?? '') ?>">
                            </td>

                            <td>
                                <?php if (($ln['source_type'] ?? '') === 'WITHDRAWAL' && ($ln['source_unit'] ?? 'box') === 'packs'): ?>
                                    <small class="text-muted d-block">Packs</small>
                                <?php endif; ?>
                                <input
                                    class="form-control table-input invoice-qty"
                                    type="number"
                                    min="1"
                                    step="1"
                                    name="items[<?= $i ?>][quantity]"
                                    value="<?= e($ln['quantity']) ?>"
                                    required
                                    <?= $locked ? 'readonly' : '' ?>>
                            </td>

                            <td>
                                <input
                                    class="form-control table-input invoice-lot"
                                    name="items[<?= $i ?>][lot_number]"
                                    value="<?= e($ln['lot_number'] ?? '') ?>"
                                    <?= $locked ? 'readonly' : '' ?>>
                            </td>

                            <td>
                                <input
                                    class="form-control table-input invoice-item-code"
                                    name="items[<?= $i ?>][item_code]"
                                    value="<?= e($ln['item_code'] ?? '') ?>"
                                    <?= $locked ? 'readonly' : '' ?>>
                            </td>

                            <td>
                                <div class="d-flex gap-1 invoice-description-picker"><select class="form-select table-input product-select" name="items[<?= $i ?>][product_id]" required aria-label="Product description" <?= $locked ? 'disabled' : '' ?>>
                                        <option value="">Select description</option><?php foreach ($products as $pr): ?><option value="<?= (int)$pr['id'] ?>" data-code="<?= e($pr['qb_code'] ?? '') ?>" data-desc="<?= e($pr['qb_description'] ?? '') ?>" data-name="<?= e($pr['product_name'] ?? '') ?>" data-um="<?= e($pr['u_m'] ?? '') ?>" data-price="<?= e($pr['default_price'] ?? '') ?>" data-vat-classification="<?= e($pr['vat_classification'] ?? '') ?>" <?= (int)$ln['product_id'] === (int)$pr['id'] ? 'selected' : '' ?>><?= e($pr['qb_description'] ?? '') ?><?= empty($pr['vat_classification']) ? ' — NEEDS VAT CLASSIFICATION' : '' ?></option><?php endforeach; ?>
                                    </select><?php if (!$locked): ?><button type="button" class="btn btn-sm btn-outline-danger remove-invoice-line" title="Remove line" aria-label="Remove invoice line">×</button><?php endif; ?></div><input type="hidden" name="items[<?= $i ?>][description]" value="<?= e($ln['description'] ?? '') ?>"><input type="hidden" name="items[<?= $i ?>][product_name]" value="<?= e($ln['product_name']) ?>">
                            </td>

                            <td>
                                <input
                                    class="form-control table-input invoice-unit"
                                    name="items[<?= $i ?>][u_m]"
                                    value="<?= e($ln['u_m'] ?? '') ?>"
                                    <?= $locked ? 'readonly' : '' ?>>
                            </td>

                            <td>
                                <input
                                    class="form-control table-input invoice-price currency-input"
                                    type="text"
                                    inputmode="decimal"
                                    name="items[<?= $i ?>][price_each]"
                                    value="<?= e($priceUiByLineId[(int) $ln['id']]['value']) ?>"
                                    data-price-source="<?= e($priceUiByLineId[(int) $ln['id']]['source']) ?>"
                                    data-customer-price-version="<?= (int)$priceUiByLineId[(int)$ln['id']]['customer_price_version'] ?>"
                                    data-customer-saved-price="<?= e($priceUiByLineId[(int)$ln['id']]['customer_saved_price']) ?>"
                                    data-user-edited="0"
                                    required
                                    <?= $locked ? 'readonly' : '' ?>>
                                <div class="small text-secondary mt-1 invoice-price-source" data-price-source-label role="status"><?= e($priceUiByLineId[(int) $ln['id']]['label']) ?></div>
                            </td>

                            <td>
                                <input
                                    class="form-control table-input amount"
                                    value="<?= number_format((float) $ln['quantity'] * (float) $ln['price_each'], 2, '.', ',') ?>"
                                    readonly>
                            </td>

                            <td>
                                <input class="form-control table-input invoice-expiration" type="date" name="items[<?= $i ?>][expiration_date]" value="<?= e($ln['expiration_date'] ?? '') ?>" <?= $locked ? 'readonly' : '' ?>>
                            </td>
                            <td>
                                <select class="form-select table-input invoice-tax" name="items[<?= $i ?>][tax_code]" required <?= $locked ? 'disabled' : '' ?>>
                                    <?php foreach (['Non', 'Tax', 'Exempt'] as $tax): ?>
                                        <option <?= ($ln['tax_code'] === $tax ? 'selected' : '') ?>>
                                            <?= e($tax) ?>
                                        </option>
                                    <?php endforeach; ?>
                                </select>
                            </td>
                            <td>
                                <select class="form-select table-input" name="items[<?= $i ?>][print_type]" required <?= $locked ? 'disabled' : '' ?>>
                                    <option value="">Select type</option>
                                    <?php foreach (['Regular', 'Non-Vat'] as $printType): ?>
                                        <option value="<?= e($printType) ?>" <?= ($ln['print_type'] ?? 'Regular') === $printType ? 'selected' : '' ?>><?= e($printType) ?></option>
                                    <?php endforeach; ?>
                                </select>
                            </td>

                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>

        <div class="panel-body d-flex justify-content-end">
            <div class="total-card">
                <div class="total-row">
                    <span>Subtotal (line amounts)</span>
                    <strong>
                        &#8369;
                        <span data-invoice-total><?= number_format($sum, 2) ?></span>
                    </strong>
                </div>

                <!-- QuickBooks tax configuration note temporarily disabled.
                <div class="form-text mt-2">
                    Tax treatment is stored as the selected tax code;
                    actual tax calculation follows QuickBooks configuration.
                </div>
                -->
            </div>
        </div>
    </section>

    <div class="page-bottom-actions">
        <!-- QuickBooks submission status temporarily disabled.
        <span class="muted text-small">
            Status: <?= e($inv['status']) ?>.
            No invoice has been sent to QuickBooks.
        </span>
        -->

        <div class="right">
            <a
                href="withdrawal_form.php?withdrawal_no=<?= e($no) ?>"
                class="btn btn-light">
                View source withdrawal
            </a>

            <?php if (!$locked): ?>
                <button class="btn btn-outline-primary" type="button" id="saveCustomerPrices">
                    Save Customer Prices
                </button>
                <button class="btn btn-primary" type="submit" name="save_action" value="draft">
                    Save Invoice Draft
                </button>
                <button class="btn btn-success" type="submit" name="save_action" value="finalize" data-finalize-invoice>
                    Finalize Invoice
                </button>

                <!-- QuickBooks submission action temporarily disabled.
                <button
                    class="btn btn-teal"
                    type="button"
                    disabled
                    title="Phase 2 integration not configured">
                    Send to QuickBooks Setup Required
                </button>
                -->
            <?php endif; ?>
        </div>
        <?php if (!$locked): ?>
            <span class="small text-secondary mt-2 d-block" id="customerPriceSaveStatus" role="status" aria-live="polite"></span>
        <?php endif; ?>
    </div>
</form>

<script>
    document.addEventListener('DOMContentLoaded', () => {
        const invoiceForm = document.getElementById('invoiceForm');
        let submitting = false;
        invoiceForm?.addEventListener('submit', async event => {
            if (invoiceForm.dataset.confirmedFinalize === '1') {
                delete invoiceForm.dataset.confirmedFinalize;
                return;
            }
            if (submitting) {
                event.preventDefault();
                return;
            }
            if (event.submitter?.matches('[data-finalize-invoice]')) {
                event.preventDefault();
                const result = await Swal.fire({
                    title: 'Finalize Invoice?',
                    text: 'This invoice will be recorded as a completed transaction. Its saved product prices will be available for future invoice preparation, and ordinary editing will no longer be permitted.',
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonText: 'Finalize Invoice',
                    cancelButtonText: 'Review invoice',
                    confirmButtonColor: '#198754'
                });
                if (!result.isConfirmed) return;
                submitting = true;
                invoiceForm.querySelector('[data-save-action]').value = 'finalize';
                invoiceForm.querySelectorAll('button[type="submit"]').forEach(button => button.disabled = true);
                invoiceForm.submit();
                return;
            }
            if (invoiceForm.dataset.confirmedFinalize === '1') {
                delete invoiceForm.dataset.confirmedFinalize;
                return;
            }
            submitting = true;
            invoiceForm.querySelectorAll('button[type="submit"]').forEach(button => button.disabled = true);
        });
        const tbody = document.querySelector('#invoiceLines tbody');
        const customer = document.getElementById('invoiceCustomer');
        const invoiceDate = document.getElementById('invoiceDate');
        const invoiceId = document.querySelector('input[name="invoice_id"]')?.value || '';
        const csrf = document.querySelector('input[name="_csrf"]')?.value || '';
        const requestNumberByRow = new WeakMap();
        if (!tbody || !customer || !invoiceDate) return;

        const priceField = row => row.querySelector('.invoice-price');
        const sourceField = row => row.querySelector('[data-price-source-label]');
        const selectedProduct = row => row.querySelector('.product-select')?.selectedOptions[0];

        function setPriceSource(row, source, label) {
            const price = priceField(row);
            const message = sourceField(row);
            if (price) price.dataset.priceSource = source;
            if (message) message.textContent = label;
        }

        function historyLabel(history) {
            const invoiceNumber = history.invoice_number || 'number unavailable';
            return 'Previous Invoice Price · Last invoice: ' + invoiceNumber + ' | ' + history.invoice_date_display;
        }

        function applyResolvedPrice(row, resolved) {
            const price = priceField(row);
            if (!price) return;
            price.dataset.userEdited = '0';
            price.dataset.customerPriceVersion = resolved?.source === 'customer' ? String(resolved.version) : '0';
            price.dataset.customerSavedPrice = resolved?.source === 'customer' ? String(resolved.price_each) : '';
            if (resolved) {
                price.value = window.formatMoneyValue(resolved.price_each);
                if (resolved.source === 'customer') {
                    setPriceSource(row, 'customer', 'Customer Price (current) · Review for backdated invoices');
                } else {
                    setPriceSource(row, 'historical', historyLabel(resolved));
                }
            } else {
                price.value = '';
                setPriceSource(row, 'manual_required', 'Manual Entry Required · No saved customer or invoice price');
            }
            updateAmount(row);
        }

        async function refreshPrices(rows, customerId = customer.value, date = invoiceDate.value) {
            const requested = rows.filter(row => selectedProduct(row)?.value);
            if (!requested.length) return;
            const tokens = new Map();
            requested.forEach(row => {
                const token = (requestNumberByRow.get(row) || 0) + 1;
                requestNumberByRow.set(row, token);
                tokens.set(row, token);
                setPriceSource(row, 'loading', 'Checking customer history…');
            });

            const payload = new URLSearchParams();
            payload.set('_csrf', csrf);
            payload.set('customer_id', customerId);
            payload.set('invoice_id', invoiceId);
            payload.set('invoice_date', date);
            requested.forEach((row, index) => {
                const option = selectedProduct(row);
                payload.set(`items[${index}][product_id]`, option.value);
                payload.set(`items[${index}][u_m]`, row.querySelector('.invoice-unit')?.value ?? option.dataset.um ?? '');
            });

            try {
                const response = await fetch('<?= e(APP_BASE_URL) ?>/backend/api/invoice_historical_prices.php', {
                    method: 'POST',
                    credentials: 'same-origin',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8',
                        Accept: 'application/json'
                    },
                    body: payload.toString()
                });
                const result = await response.json();
                if (!response.ok) throw new Error(result.error || 'The price lookup failed.');
                requested.forEach((row, index) => {
                    if (requestNumberByRow.get(row) !== tokens.get(row)) return;
                    const selected = selectedProduct(row);
                    const item = result.items?.[index];
                    const resolved = item?.product_id === Number(selected?.value) ? item.price : null;
                    applyResolvedPrice(row, resolved);
                });
            } catch (error) {
                requested.forEach(row => {
                    if (requestNumberByRow.get(row) !== tokens.get(row)) return;
                    const price = priceField(row);
                    if (price) {
                        price.value = '';
                        price.dataset.userEdited = '0';
                        price.dataset.customerPriceVersion = '0';
                        price.dataset.customerSavedPrice = '';
                    }
                    setPriceSource(row, 'manual_required', 'Price history unavailable · Enter a price manually');
                    updateAmount(row);
                });
            }
        }

        function updateProductFields(row, option) {
            row.querySelector("input[name$='[item_code]']").value = option.dataset.code || '';
            row.querySelector("input[name$='[description]']").value = option.dataset.desc || '';
            row.querySelector("input[name$='[product_name]']").value = option.dataset.name || '';
            row.querySelector("input[name$='[u_m]']").value = option.dataset.um || '';
            const taxControl = row.querySelector('.invoice-tax');
            if (taxControl) taxControl.value = option.dataset.vatClassification === 'vatable' ? 'Tax' : 'Non';
        }

        tbody.querySelectorAll('.product-select').forEach(select => {
            select.dataset.previousProductId = select.value;
        });

        document.querySelector('#addInvoiceLine')?.addEventListener('click', () => {
            const row = tbody.rows[0]?.cloneNode(true);
            if (!row) return;
            const index = tbody.rows.length;
            row.querySelectorAll('[name]').forEach((el) => {
                el.name = el.name.replace(/items\[\d+\]/, 'items[' + index + ']');
                if (el.name.endsWith('[source_type]')) el.value = 'ADDITIONAL';
                else if (el.name.endsWith('[id]') || el.name.endsWith('[withdrawal_item_id]')) el.value = '';
                else if (el.matches('select')) el.selectedIndex = 0;
                else if (el.classList.contains('amount')) el.value = '0.00';
                else if (el.name.endsWith('[tax_code]')) el.value = 'Non';
                else if (el.type === 'hidden' || el.name.endsWith('[lot_number]') || el.name.endsWith('[item_code]') || el.name.endsWith('[description]') || el.name.endsWith('[u_m]') || el.name.endsWith('[expiration_date]')) el.value = '';
                else if (el.name.endsWith('[quantity]')) el.value = '1';
                else if (el.name.endsWith('[price_each]')) el.value = '0.00';
            });
            const price = priceField(row);
            if (price) {
                price.value = '';
                price.dataset.priceSource = 'manual_required';
                price.dataset.userEdited = '0';
                price.dataset.customerPriceVersion = '0';
                price.dataset.customerSavedPrice = '';
            }
            const priceSource = sourceField(row);
            if (priceSource) priceSource.textContent = 'Select a product to check customer history';
            const productSelect = row.querySelector('.product-select');
            if (productSelect) productSelect.dataset.previousProductId = '';
            row.querySelector("input[name$='[source_type]']").value = 'ADDITIONAL';
            const printType = row.querySelector("select[name$='[print_type]']");
            if (printType) printType.value = 'Regular';
            tbody.appendChild(row);
            recalculateInvoiceTotal();
        });
        tbody.addEventListener('click', event => {
            const button = event.target.closest('.remove-invoice-line');
            if (button && tbody.rows.length > 1) {
                button.closest('tr').remove();
                recalculateInvoiceTotal();
            }
        });
        tbody.addEventListener('change', event => {
            if (event.target.matches('.invoice-unit')) {
                const row = event.target.closest('tr');
                const price = priceField(row);
                if (price?.value && !window.confirm('Changing the selling unit will check for a customer or invoice price in that unit. Continue?')) return;
                void refreshPrices([row]);
                return;
            }
            if (!event.target.matches('.product-select')) return;
            const select = event.target;
            const row = select.closest('tr');
            const price = priceField(row);
            const nextProductId = select.value;
            const previousProductId = select.dataset.previousProductId || '';
            if (nextProductId !== previousProductId && price?.value && price.dataset.userEdited === '1' &&
                !window.confirm('Changing the product will replace this manually adjusted price with the selected customer’s history when available. Continue?')) {
                select.value = previousProductId;
                return;
            }

            select.dataset.previousProductId = nextProductId;
            if (!nextProductId) {
                row.querySelector("input[name$='[item_code]']").value = '';
                row.querySelector("input[name$='[description]']").value = '';
                row.querySelector("input[name$='[product_name]']").value = '';
                row.querySelector("input[name$='[u_m]']").value = '';
                if (price) {
                    price.value = '';
                    price.dataset.userEdited = '0';
                }
                setPriceSource(row, 'manual_required', 'Select a product to check customer history');
                updateAmount(row);
                return;
            }

            updateProductFields(row, selectedProduct(row));
            if (price) {
                price.value = '';
                price.dataset.userEdited = '0';
            }
            void refreshPrices([row]);
        });

        let lastCustomerId = customer.value;
        customer.addEventListener('change', async () => {
            const nextCustomerId = customer.value;
            if (nextCustomerId === lastCustomerId) return;
            const hasPrices = [...tbody.querySelectorAll('.invoice-price')].some(price => price.value.trim() !== '');
            if (hasPrices && !window.confirm('Changing the customer will replace current line prices with that customer’s history where available. Continue?')) {
                customer.value = lastCustomerId;
                return;
            }
            lastCustomerId = nextCustomerId;
            await refreshPrices([...tbody.rows], nextCustomerId, invoiceDate.value);
        });

        let lastInvoiceDate = invoiceDate.value;
        invoiceDate.addEventListener('change', async () => {
            const nextDate = invoiceDate.value;
            if (nextDate === lastInvoiceDate) return;
            const hasPrices = [...tbody.querySelectorAll('.invoice-price')].some(price => price.value.trim() !== '');
            if (hasPrices && !window.confirm('Changing the invoice date may change which historical prices qualify. Refresh the current line prices?')) {
                invoiceDate.value = lastInvoiceDate;
                return;
            }
            lastInvoiceDate = nextDate;
            await refreshPrices([...tbody.rows], customer.value, nextDate);
        });

        tbody.addEventListener('input', event => {
            if (event.target.matches('.invoice-price')) {
                const price = event.target;
                const row = price.closest('tr');
                if (['customer', 'historical', 'saved'].includes(price.dataset.priceSource)) {
                    const prior = price.dataset.priceSource === 'customer' ? 'Customer Price' : (price.dataset.priceSource === 'historical' ? 'Previous Invoice Price' : 'Saved invoice price');
                    setPriceSource(row, 'adjusted', 'Modified · ' + prior);
                } else if (price.dataset.priceSource === 'manual_required') {
                    setPriceSource(row, 'manual_entered', price.value.trim() === '' ? 'Manual Entry Required' : 'Manual Price Entered');
                }
                price.dataset.userEdited = '1';
            }
            if (event.target.matches('.invoice-qty,.invoice-price')) updateAmount(event.target.closest('tr'));
        });

        const saveCustomerPricesButton = document.getElementById('saveCustomerPrices');
        const saveCustomerPricesStatus = document.getElementById('customerPriceSaveStatus');
        const customerPriceKey = item => `${item.product_id}|${String(item.u_m || '').trim().toLocaleLowerCase()}`;
        saveCustomerPricesButton?.addEventListener('click', async () => {
            if (saveCustomerPricesButton.disabled) return;
            const rows = [...tbody.rows];
            const items = [];
            const grouped = new Map();
            const changes = [];
            for (const [index, row] of rows.entries()) {
                const option = selectedProduct(row);
                const productId = option?.value || '';
                const unit = row.querySelector('.invoice-unit')?.value.trim() || '';
                const price = priceField(row)?.value.trim() || '';
                if (!productId && !price) continue;
                if (!productId) {
                    saveCustomerPricesStatus.textContent = `Line ${index + 1}: select a product before saving its customer price.`;
                    return;
                }
                const priceInput = priceField(row);
                const parsedPrice = price === '' ? null : window.parseMoneyValue(price);
                if (price !== '' && (!Number.isFinite(parsedPrice) || parsedPrice < 0)) {
                    saveCustomerPricesStatus.textContent = `Line ${index + 1}: enter a valid non-negative unit price.`;
                    priceInput?.focus();
                    return;
                }
                const item = {
                    line_index: index,
                    product_id: Number(productId),
                    u_m: unit,
                    price_each: price,
                    expected_version: Number(priceInput?.dataset.customerPriceVersion || 0),
                };
                items.push(item);
                if (price === '') continue;
                const key = customerPriceKey(item);
                const canonical = parsedPrice.toFixed(2);
                if (grouped.has(key) && grouped.get(key).price_each !== canonical) {
                    saveCustomerPricesStatus.textContent = `Conflicting prices appear on multiple lines for ${option.textContent.trim()} / ${unit}. Correct the lines before saving.`;
                    return;
                }
                grouped.set(key, {
                    price_each: canonical,
                    expected_version: item.expected_version
                });
                const savedPrice = priceInput?.dataset.customerSavedPrice || '';
                if (savedPrice === '' || Number(savedPrice).toFixed(2) !== canonical) {
                    changes.push(`${option.textContent.trim()} / ${unit}: ${savedPrice === '' ? 'No saved price' : savedPrice} → ${canonical}`);
                }
            }
            if (!items.some(item => item.price_each !== '')) {
                saveCustomerPricesStatus.textContent = 'Enter at least one unit price. Blank prices are not saved.';
                return;
            }
            if (changes.length === 0) {
                saveCustomerPricesStatus.textContent = 'No customer prices changed; no records were rewritten.';
                return;
            }
            if (!window.confirm(`Review customer price changes for ${customer.selectedOptions[0]?.textContent.trim() || 'the selected customer'}:\n\n${changes.join('\n')}\n\nSave these customer prices? The current invoice will not be saved or finalized.`)) return;

            const payload = new URLSearchParams();
            payload.set('_csrf', csrf);
            payload.set('invoice_id', invoiceId);
            payload.set('withdrawal_no', document.querySelector('input[name="withdrawal_no"]')?.value || '');
            payload.set('customer_id', customer.value);
            payload.set('items_json', JSON.stringify(items));
            saveCustomerPricesButton.disabled = true;
            saveCustomerPricesStatus.textContent = 'Saving customer prices…';
            try {
                const response = await fetch('<?= e(APP_BASE_URL) ?>/backend/controllers/customer_prices_save.php', {
                    method: 'POST',
                    credentials: 'same-origin',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8',
                        Accept: 'application/json'
                    },
                    body: payload.toString()
                });
                const result = await response.json();
                if (!response.ok) throw new Error(result.error || 'Customer prices were not saved.');
                for (const saved of result.items || []) {
                    const key = customerPriceKey(saved);
                    rows.forEach(row => {
                        const option = selectedProduct(row);
                        const unit = row.querySelector('.invoice-unit')?.value || '';
                        if (option?.value && customerPriceKey({
                                product_id: Number(option.value),
                                u_m: unit
                            }) === key) {
                            const input = priceField(row);
                            if (!input) return;
                            input.dataset.customerPriceVersion = String(saved.version);
                            input.dataset.customerSavedPrice = String(saved.price_each);
                            if (Number(window.parseMoneyValue(input.value || '')) === Number(saved.price_each)) {
                                setPriceSource(row, 'customer', 'Customer Price (current) · Review for backdated invoices');
                            }
                        }
                    });
                }
                const counts = result.counts || {};
                saveCustomerPricesStatus.textContent = `Customer prices saved: ${counts.inserted || 0} new, ${counts.updated || 0} updated, ${counts.unchanged || 0} unchanged, ${counts.excluded || 0} blank or unselected lines skipped. Invoice draft and status were not changed.`;
            } catch (error) {
                saveCustomerPricesStatus.textContent = error instanceof Error ? error.message : 'Customer prices were not saved.';
            } finally {
                saveCustomerPricesButton.disabled = false;
            }
        });

        function updateAmount(row) {
            row.querySelector('.amount').value = window.formatMoneyValue(Number(row.querySelector('.invoice-qty').value || 0) * window.parseMoneyValue(row.querySelector('.invoice-price').value || 0));
            recalculateInvoiceTotal();
        }

        function recalculateInvoiceTotal() {
            document.querySelector('[data-invoice-total]').textContent = [...tbody.querySelectorAll('.amount')].reduce((sum, input) => sum + window.parseMoneyValue(input.value), 0).toLocaleString('en-PH', {
                minimumFractionDigits: 2,
                maximumFractionDigits: 2
            });
        }
    });
</script>

<?php require __DIR__ . '/includes/footer.php'; ?>
