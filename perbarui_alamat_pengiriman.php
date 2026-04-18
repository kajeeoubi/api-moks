<?php
include "koneksimysql.php";
header('Content-Type: application/json');

$id_alamat = $_POST['id_alamat'] ?? 0;
$id_pengguna = $_POST['id_pengguna'] ?? 0;
$nama_penerima = $_POST['nama_penerima'] ?? '';
$alamat_lengkap = $_POST['alamat_lengkap'] ?? '';
$kota = $_POST['kota'] ?? '';
$provinsi = $_POST['provinsi'] ?? '';
$kode_pos = $_POST['kode_pos'] ?? '';
$no_hp = $_POST['no_hp'] ?? '';
$alamat_utama = isset($_POST['alamat_utama']) ? intval($_POST['alamat_utama']) : 0;

$response = ['result' => 0];

if ($id_alamat > 0 && $id_pengguna > 0 && $nama_penerima && $alamat_lengkap && $kota && $provinsi && $kode_pos && $no_hp) {
    if ($alamat_utama == 1) {
        $sql_reset = "UPDATE alamat_pengiriman SET alamat_utama = 0 WHERE id_pengguna = ?";
        $stmt_reset = mysqli_prepare($conn, $sql_reset);
        mysqli_stmt_bind_param($stmt_reset, "i", $id_pengguna);
        mysqli_stmt_execute($stmt_reset);
        mysqli_stmt_close($stmt_reset);
    }
    $sql = "UPDATE alamat_pengiriman SET nama_penerima=?, alamat_lengkap=?, kota=?, provinsi=?, kode_pos=?, no_hp=?, alamat_utama=? WHERE id=? AND id_pengguna=?";
    $stmt = mysqli_prepare($conn, $sql);
    if ($stmt) {
        mysqli_stmt_bind_param($stmt, "ssssssiii", $nama_penerima, $alamat_lengkap, $kota, $provinsi, $kode_pos, $no_hp, $alamat_utama, $id_alamat, $id_pengguna);
        if (mysqli_stmt_execute($stmt)) {
            $response['result'] = 1;
        }
        mysqli_stmt_close($stmt);
    }
}

echo json_encode($response);
mysqli_close($conn);
