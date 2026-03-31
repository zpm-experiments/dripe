<?php
// payout_new started but points to old schema and no proper queue semantics.
$dsn = 'pgsql:host=db;port=5432;dbname=dripe';
$user = 'dripe';
$pass = 'dripe123';

$dbh = new PDO($dsn, $user, $pass);
$stmt = $dbh->query("SELECT id, merchant_id, amount FROM payouts WHERE payout_status='queued' LIMIT 10");
$rows = $stmt->fetchAll(PDO::FETCH_ASSOC);
foreach ($rows as $r) {
    $dbh->exec("UPDATE payouts SET payout_status='processing' WHERE id=" . intval($r['id']));
    echo 'processing payout ' . $r['id'] . PHP_EOL;
}
