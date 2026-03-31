<?php
// Incomplete rewrite that never fully replaced old api.
// Deliberate bad practice: hardcoded DB details again.
$dbh = new PDO('pgsql:host=db;port=5432;dbname=dripe', 'dripe', 'dripe123');

echo json_encode(array(
    'service' => 'api2',
    'status' => 'not ready',
    'note' => 'still calling old tables directly'
));
