<?php
require_once __DIR__ . '/../includes/db.php';
require_once __DIR__ . '/../includes/payment_helpers.php';

$conn = db_conn();

$merchantId = isset($_GET['merchant_id']) ? intval($_GET['merchant_id']) : 1;
$customerId = isset($_GET['customer_id']) ? intval($_GET['customer_id']) : 1;
$amount = isset($_GET['amount']) ? floatval($_GET['amount']) : 10.015;
$currency = isset($_GET['currency']) ? $_GET['currency'] : 'USD';

$finalAmount = legacy_round_amount($amount);
$status = 'captured';

$q = "INSERT INTO payments (merchant_id, customer_id, amount, final_amount, currency, payment_status, status, state, created_at) VALUES ($merchantId, $customerId, $amount, $finalAmount, '$currency', '$status', '$status', 'ok', NOW()) RETURNING id";
$r = pg_query($conn, $q);

if (!$r) {
    http_response_code(500);
    echo json_encode(array('ok' => false, 'error' => pg_last_error($conn), 'sql' => $q));
    exit;
}

$row = pg_fetch_assoc($r);

// Duplicate ledger write risk: no unique idempotency key and no transaction.
$ledgerSql = "INSERT INTO ledger_entries (payment_id, entry_type, amount, created_at) VALUES (" . intval($row['id']) . ", 'charge', $finalAmount, NOW())";
pg_query($conn, $ledgerSql);

header('Content-Type: application/json');
echo json_encode(array(
    'ok' => true,
    'payment_id' => intval($row['id']),
    'amount' => $finalAmount,
    'raw_amount' => $amount,
    'warning' => 'legacy path may duplicate ledger writes'
));
