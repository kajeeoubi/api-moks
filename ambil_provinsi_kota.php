<?php
header('Content-Type: application/json');
include "koneksimysql.php";

$apiKey = '66ef7af46247b306a361b87e4bf6774a';

$tipe = $_GET['tipe'] ?? '';
$provinceId = $_GET['province'] ?? '';

if ($tipe == 'provinsi') {
    $curl = curl_init();
    curl_setopt_array($curl, [
        CURLOPT_URL => "https://api.rajaongkir.com/starter/province",
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_HTTPHEADER => [
            "key: $apiKey"
        ]
    ]);
    $response = curl_exec($curl);
    curl_close($curl);

    $result = json_decode($response, true);
    $provinsi = [];
    if (isset($result['rajaongkir']['results'])) {
        foreach ($result['rajaongkir']['results'] as $prov) {
            $provinsi[] = [
                'province_id' => $prov['province_id'],
                'province' => $prov['province']
            ];
        }
    }
    echo json_encode(['provinsi' => $provinsi]);
    exit;
} elseif ($tipe == 'kota' && $provinceId) {
    $curl = curl_init();
    curl_setopt_array($curl, [
        CURLOPT_URL => "https://api.rajaongkir.com/starter/city?province=$provinceId",
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_HTTPHEADER => [
            "key: $apiKey"
        ]
    ]);
    $response = curl_exec($curl);
    curl_close($curl);

    $result = json_decode($response, true);
    $kota = [];
    if (isset($result['rajaongkir']['results'])) {
        foreach ($result['rajaongkir']['results'] as $city) {
            $kota[] = [
                'city_id' => $city['city_id'],
                'city_name' => $city['city_name']
            ];
        }
    }
    echo json_encode(['kota' => $kota]);
    exit;
} else {
    echo json_encode(['error' => 'Parameter tidak valid']);
    exit;
}
