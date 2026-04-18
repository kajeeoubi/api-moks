<?php
include "koneksimysql.php";
header('Content-Type: application/json');

$id_pengguna = $_GET['id_pengguna'] ?? 0;

$response = [
    'result' => 0,
    'data' => []
];

if ($id_pengguna > 0) {
    $sql = "SELECT id, nama_penerima, alamat_lengkap, kota, provinsi, kode_pos, no_hp, alamat_utama FROM alamat_pengiriman WHERE id_pengguna = ?";
    $stmt = mysqli_prepare($conn, $sql);

    if ($stmt) {
        mysqli_stmt_bind_param($stmt, "i", $id_pengguna);
        mysqli_stmt_execute($stmt);
        mysqli_stmt_bind_result($stmt, $db_id, $db_nama, $db_alamat, $db_kota, $db_provinsi, $db_kode_pos, $db_no_hp, $db_utama);

        $data = [];
        while (mysqli_stmt_fetch($stmt)) {
            $data[] = [
                'id' => $db_id,
                'nama_penerima' => $db_nama,
                'alamat_lengkap' => $db_alamat,
                'kota' => $db_kota,
                'provinsi' => $db_provinsi,
                'kode_pos' => $db_kode_pos,
                'no_hp' => $db_no_hp,
                'alamat_utama' => $db_utama
            ];
        }
        mysqli_stmt_close($stmt);
        $response['data'] = $data;
        $response['result'] = count($data) > 0 ? 1 : 0;
    } else {
        $response['result'] = 0;
        $response['data'] = [];
    }
} else {
    $response['result'] = 0;
    $response['data'] = [];
}

echo json_encode($response);
mysqli_close($conn);
