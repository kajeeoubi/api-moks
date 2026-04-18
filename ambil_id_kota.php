<?php
include "koneksimysql.php";
header('Content-Type: application/json');

$id_alamat = $_GET['id_alamat'] ?? 0;
$response = ['result' => 0];

if ($id_alamat > 0) {
    $sql = "SELECT kota, provinsi FROM alamat_pengiriman WHERE id = ?";
    $stmt = mysqli_prepare($conn, $sql);
    if ($stmt) {
        mysqli_stmt_bind_param($stmt, "i", $id_alamat);
        mysqli_stmt_execute($stmt);
        mysqli_stmt_bind_result($stmt, $kota, $provinsi);
        if (mysqli_stmt_fetch($stmt)) {
            
            $apiKey = '66ef7af46247b306a361b87e4bf6774a';
            
            // Cari province_id
            $curl = curl_init();
            curl_setopt_array($curl, [
                CURLOPT_URL => "https://api.rajaongkir.com/starter/province",
                CURLOPT_RETURNTRANSFER => true,
                CURLOPT_HTTPHEADER => [
                    "key: $apiKey"
                ]
            ]);
            $provResponse = curl_exec($curl);
            $provResult = json_decode($provResponse, true);
            $province_id = '';
            if (isset($provResult['rajaongkir']['results'])) {
                foreach ($provResult['rajaongkir']['results'] as $prov) {
                    if (strcasecmp($prov['province'], $provinsi) == 0) {
                        $province_id = $prov['province_id'];
                        break;
                    }
                }
            }

            // Cari city_id
            $city_id = '';
            if ($province_id) {
                curl_setopt_array($curl, [
                    CURLOPT_URL => "https://api.rajaongkir.com/starter/city?province=$province_id",
                    CURLOPT_RETURNTRANSFER => true,
                    CURLOPT_HTTPHEADER => [
                        "key: $apiKey"
                    ]
                ]);
                $cityResponse = curl_exec($curl);
                $cityResult = json_decode($cityResponse, true);
                if (isset($cityResult['rajaongkir']['results'])) {
                    foreach ($cityResult['rajaongkir']['results'] as $city) {
                        if (strcasecmp($city['city_name'], $kota) == 0) {
                            $city_id = $city['city_id'];
                            break;
                        }
                    }
                }
            }
            curl_close($curl);
            if ($city_id && $province_id) {
                $response['result'] = 1;
                $response['data'] = [
                    'city_id' => $city_id,
                    'province_id' => $province_id
                ];
            }
        }
        mysqli_stmt_close($stmt);
    }
}

echo json_encode($response);
mysqli_close($conn);
