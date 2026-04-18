<?php
include "koneksimysql.php";
header('Content-Type: application/json');

$response = array();
$id_pengguna = $_GET['id_pengguna'] ?? 0;

if ($id_pengguna > 0) {
    $sql = "SELECT 
                p.id, 
                p.status, 
                p.dibuat_pada, 
                p.total_bayar,
                ap.alamat_lengkap, 
                ap.nama_penerima, 
                ap.no_hp,
                (SELECT COUNT(*) FROM detail_pesanan dp WHERE dp.id_pesanan = p.id) as total_item 
            FROM pesanan p 
            JOIN alamat_pengiriman ap ON p.id_alamat = ap.id
            WHERE p.id_pengguna = ? 
            ORDER BY p.dibuat_pada DESC";
            
    $stmt = mysqli_prepare($conn, $sql);
    mysqli_stmt_bind_param($stmt, "i", $id_pengguna);
    mysqli_stmt_execute($stmt);

    mysqli_stmt_bind_result(
        $stmt,
        $id,
        $status,
        $dibuat_pada,
        $total_bayar,
        $alamat_lengkap,
        $nama_penerima,
        $no_hp,
        $total_item
    );

    $data = array();
    while (mysqli_stmt_fetch($stmt)) {
        $total_produk = $total_item . " produk";
        $data[] = array(
            'id' => $id,
            'status' => ucfirst($status),
            'dibuat_pada' => date('d/m/Y H:i', strtotime($dibuat_pada)),
            'alamat_lengkap' => $alamat_lengkap,
            'nama_penerima' => $nama_penerima,
            'no_hp' => $no_hp,
            'total_produk' => $total_produk,
            'total_bayar' => floatval($total_bayar)
        );
    }

    if (count($data) > 0) {
        $response['result'] = 1;
        $response['data'] = $data;
    } else {
        $response['result'] = 0;
        $response['message'] = "Belum ada pesanan";
    }
    mysqli_stmt_close($stmt);
} else {
    $response['result'] = 0;
    $response['message'] = "ID pengguna tidak valid";
}

echo json_encode($response);
mysqli_close($conn);
