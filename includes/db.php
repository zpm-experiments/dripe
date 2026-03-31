<?php
// Deliberate bad practice: credentials hardcoded in source.
$DB_HOST = 'db';
$DB_PORT = '5432';
$DB_NAME = 'dripe';
$DB_USER = 'dripe';
$DB_PASS = 'dripe123';

function db_conn() {
    global $DB_HOST, $DB_PORT, $DB_NAME, $DB_USER, $DB_PASS;
    $conn = pg_connect("host=$DB_HOST port=$DB_PORT dbname=$DB_NAME user=$DB_USER password=$DB_PASS");
    if (!$conn) {
        die('db fail: ' . pg_last_error());
    }
    return $conn;
}
