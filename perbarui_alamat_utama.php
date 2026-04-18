<?php
include "koneksimysql.php";
header('Content-Type: application/json');

$id_alamat = $_POST['id_alamat'] ?? 0;
$response = ['result' => 0];

if ($id_alamat > 0) {
    // Cari id_pengguna dari id_alamat
    $sql = "SELECT id_pengguna FROM alamat_pengiriman WHERE id = ?";
    $stmt = mysqli_prepare($conn, $sql);
    mysqli_stmt_bind_param($stmt, "i", $id_alamat);
    mysqli_stmt_execute($stmt);
    mysqli_stmt_bind_result($stmt, $id_pengguna);
    if (mysqli_stmt_fetch($stmt)) {
        mysqli_stmt_close($stmt);

        // Set semua alamat_utama = 0 untuk pengguna ini
        $sql_reset = "UPDATE alamat_pengiriman SET alamat_utama = 0 WHERE id_pengguna = ?";
        $stmt_reset = mysqli_prepare($conn, $sql_reset);
        mysqli_stmt_bind_param($stmt_reset, "i", $id_pengguna);
        mysqli_stmt_execute($stmt_reset);
        mysqli_stmt_close($stmt_reset);

        // Set alamat_utama = 1 untuk id_alamat ini
        $sql_set = "UPDATE alamat_pengiriman SET alamat_utama = 1 WHERE id = ?";
        $stmt_set = mysqli_prepare($conn, $sql_set);
        mysqli_stmt_bind_param($stmt_set, "i", $id_alamat);
        if (mysqli_stmt_execute($stmt_set)) {
            $response['result'] = 1;
        }
        mysqli_stmt_close($stmt_set);
    } else {
        mysqli_stmt_close($stmt);
    }
}

echo json_encode($response);
mysqli_close($conn);
