<?php
require_once __DIR__ . '/../includes/db.php';
require_once __DIR__ . '/../includes/payment_helpers.php';

$conn = db_conn();
$paymentId = isset($_GET['payment_id']) ? intval($_GET['payment_id']) : 1;
$hours = isset($_GET['hours']) ? intval($_GET['hours']) : 24;

$res = pg_query($conn, "SELECT id, payment_status, final_amount FROM payments WHERE id=$paymentId");
if (!$res || pg_num_rows($res) == 0) {
    http_response_code(404);
    echo 'payment not found';
    exit;
}

$p = pg_fetch_assoc($res);
if (!is_refund_allowed_legacy($p['payment_status'], $hours)) {
    http_response_code(400);
    echo 'refund not allowed in old flow';
    exit;
}

$amount = floatval($p['final_amount']);
pg_query($conn, "INSERT INTO refunds (payment_id, amount, refund_status, created_at) VALUES ($paymentId, $amount, 'done', NOW())");
pg_query($conn, "UPDATE payments SET payment_status='refunded', state='refunded' WHERE id=$paymentId");

echo 'ok refund old api';
