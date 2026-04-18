<?php

define('host', 'localhost');
define('user', 'root');
define('password', '');
define('database', 'moks');

$conn = mysqli_connect(host, user, password, database);
if (!$conn) {
    header('Content-Type: application/json');
    echo json_encode([
        'result' => 0,
        'data' => [],
        'error' => 'Koneksi database gagal.'
    ]);
    exit;
}
