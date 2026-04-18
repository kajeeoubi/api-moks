<?php
include "koneksimysql.php";
header('Content-Type: application/json');

$id_alamat = $_POST['id_alamat'] ?? 0;
$response = ['result' => 0];

if ($id_alamat > 0) {
    // Cek apakah alamat yang dihapus adalah alamat utama dan dapatkan id_pengguna-nya
    $sql_check = "SELECT id_pengguna, alamat_utama FROM alamat_pengiriman WHERE id = ?";
    $stmt_check = mysqli_prepare($conn, $sql_check);
    mysqli_stmt_bind_param($stmt_check, "i", $id_alamat);
    mysqli_stmt_execute($stmt_check);
    mysqli_stmt_bind_result($stmt_check, $id_pengguna, $alamat_utama);
    $isUtama = 0;
    $idPengguna = 0;
    if (mysqli_stmt_fetch($stmt_check)) {
        $idPengguna = $id_pengguna;
        $isUtama = $alamat_utama;
    }
    mysqli_stmt_close($stmt_check);

    // Hapus alamat
    $sql = "DELETE FROM alamat_pengiriman WHERE id = ?";
    $stmt = mysqli_prepare($conn, $sql);
    mysqli_stmt_bind_param($stmt, "i", $id_alamat);
    if (mysqli_stmt_execute($stmt)) {
        $response['result'] = 1;

        if ($isUtama == 1 && $idPengguna > 0) {
            $sql_top = "SELECT id FROM alamat_pengiriman WHERE id_pengguna = ? ORDER BY id ASC LIMIT 1";
            $stmt_top = mysqli_prepare($conn, $sql_top);
            mysqli_stmt_bind_param($stmt_top, "i", $idPengguna);
            mysqli_stmt_execute($stmt_top);
            mysqli_stmt_bind_result($stmt_top, $id_teratas);
            if (mysqli_stmt_fetch($stmt_top)) {
                $sql_set = "UPDATE alamat_pengiriman SET alamat_utama = 1 WHERE id = ?";
                $stmt_set = mysqli_prepare($conn, $sql_set);
                mysqli_stmt_bind_param($stmt_set, "i", $id_teratas);
                mysqli_stmt_execute($stmt_set);
                mysqli_stmt_close($stmt_set);
            }
            mysqli_stmt_close($stmt_top);
        }
    }
    mysqli_stmt_close($stmt);
}

echo json_encode($response);
mysqli_close($conn);
