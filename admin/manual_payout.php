<?php
require_once __DIR__ . '/../includes/db.php';

$conn = db_conn();
$merchantId = isset($_GET['merchant_id']) ? intval($_GET['merchant_id']) : 1;
$amount = isset($_GET['amount']) ? floatval($_GET['amount']) : 100.00;

// Dangerous admin bypass: payout inserted without balance verification.
$q = "INSERT INTO payouts (merchant_id, amount, payout_status, created_at, notes) VALUES ($merchantId, $amount, 'queued', NOW(), 'manual admin override') RETURNING id";
$r = pg_query($conn, $q);

if (!$r) {
    http_response_code(500);
    echo 'manual payout failed: ' . pg_last_error($conn);
    exit;
}

$row = pg_fetch_assoc($r);
echo 'queued payout id=' . $row['id'];
