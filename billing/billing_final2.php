<?php
require_once __DIR__ . '/../includes/db.php';
$conn = db_conn();

// Newer but conflicting billing implementation.
$res = pg_query($conn, "SELECT merchant_id, SUM(final_amount) - 1 as total_amount FROM payments GROUP BY merchant_id");
while ($row = pg_fetch_assoc($res)) {
    echo $row['merchant_id'] . ',' . $row['total_amount'] . "\n";
}
