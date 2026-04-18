-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 28 Jun 2025 pada 12.15
-- Versi server: 8.0.30
-- Versi PHP: 8.2.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `moks`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `alamat_pengiriman`
--

CREATE TABLE `alamat_pengiriman` (
  `id` int NOT NULL,
  `id_pengguna` int NOT NULL,
  `nama_penerima` varchar(100) NOT NULL,
  `alamat_lengkap` text NOT NULL,
  `kota` varchar(100) NOT NULL,
  `provinsi` varchar(100) NOT NULL,
  `kode_pos` varchar(20) NOT NULL,
  `no_hp` varchar(20) NOT NULL,
  `alamat_utama` tinyint(1) NOT NULL DEFAULT '0',
  `dibuat_pada` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `detail_pesanan`
--

CREATE TABLE `detail_pesanan` (
  `id` int NOT NULL,
  `id_pesanan` int NOT NULL,
  `id_produk` int NOT NULL,
  `jumlah` int NOT NULL,
  `harga_satuan` double NOT NULL,
  `subtotal` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori`
--

CREATE TABLE `kategori` (
  `id` int NOT NULL,
  `nama_kategori` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kategori`
--

INSERT INTO `kategori` (`id`, `nama_kategori`) VALUES
(1, 'Sporty Jersey'),
(2, 'Taekwondo Jersey'),
(3, 'Karate Jersey'),
(4, 'Esport Jersey'),
(5, 'Celana Basket'),
(6, 'Basket Jersey'),
(7, 'Jaket Training'),
(8, 'Bola Sepak'),
(9, 'Sepatu Futsal');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengguna`
--

CREATE TABLE `pengguna` (
  `id` int NOT NULL,
  `nama` varchar(200) DEFAULT NULL,
  `alamat` varchar(200) DEFAULT NULL,
  `kota` varchar(100) DEFAULT NULL,
  `provinsi` varchar(100) DEFAULT NULL,
  `kode_pos` varchar(20) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `kata_sandi` varchar(255) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pengguna`
--

INSERT INTO `pengguna` (`id`, `nama`, `alamat`, `kota`, `provinsi`, `kode_pos`, `no_hp`, `email`, `kata_sandi`, `status`, `avatar`) VALUES
(1, 'Kibo', 'Desa Tulakan', 'Jepara', 'Jawa Tengah', '50229', '085163600234', 'kibo@mail.com', '$2y$10$sg6JDFw.aXysb/Q3aaCD9eBOzKo84pHk8iBqMvBfiHQ3bHVrGR/lG', 1, '685fa4c2c0462_profile.jpg');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pesanan`
--

CREATE TABLE `pesanan` (
  `id` int NOT NULL,
  `id_pengguna` int NOT NULL,
  `id_alamat` int NOT NULL,
  `total_harga_produk` double NOT NULL,
  `biaya_ongkir` double NOT NULL,
  `total_bayar` double NOT NULL,
  `kurir` varchar(50) NOT NULL,
  `layanan_kurir` varchar(100) NOT NULL,
  `metode_bayar` enum('transfer','cod') NOT NULL DEFAULT 'transfer',
  `status` enum('menunggu','diproses','dikirim','selesai','dibatalkan') DEFAULT 'menunggu',
  `bukti_bayar` varchar(255) DEFAULT NULL,
  `dibuat_pada` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `produk`
--

CREATE TABLE `produk` (
  `id` int NOT NULL,
  `nama_produk` varchar(100) DEFAULT NULL,
  `id_kategori` int DEFAULT NULL,
  `deskripsi` text,
  `stok` int DEFAULT NULL,
  `berat` int DEFAULT '1',
  `harga` double DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `viewer` int DEFAULT '0',
  `terjual` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `produk`
--

INSERT INTO `produk` (`id`, `nama_produk`, `id_kategori`, `deskripsi`, `stok`, `berat`, `harga`, `gambar`, `viewer`, `terjual`) VALUES
(1, 'MOKS Sporty Jersey Series 44', 1, 'MOKS SPORTY JERSEY dibuat untuk kamu yang suka beraktifitas tanpa membatasi ruang gerakmu.\n\nProduk yang kami sediakan berbahan 100% polyester, berbahan kualitas terbaik dengan jahitan yang sangat rapi dan bagus dengan standar import.\n\nNama : MOKS Sporty Jersey Series 44\nWarna : Biru Hitam - Sublim Printing\nModel : Kerah Shanghai\nBahan/Material : Dryfit Premium', 95, 1, 127000, '1.png', 1, 5),
(2, 'MOKS Sporty Jersey Series 45', 1, 'MOKS SPORTY JERSEY dibuat untuk kamu yang suka beraktifitas tanpa membatasi ruang gerakmu.\r\n\r\nProduk yang kami sediakan berbahan 100% polyester, berbahan kualitas terbaik dengan jahitan yang sangat rapi dan bagus dengan standar import.\r\n\r\nNama : MOKS Sporty Jersey Series 45\r\nWarna : Biru Putih - Sublim Printing\r\nModel : Kerah Shanghai\r\nBahan/Material : Dryfit Premium', 100, 1, 127000, '2.png', 0, 0),
(3, 'MOKS Sporty Jersey Series 41', 1, 'MOKS SPORTY JERSEY dibuat untuk kamu yang suka beraktifitas tanpa membatasi ruang gerakmu.\r\n\r\nProduk yang kami sediakan berbahan 100% polyester, berbahan kualitas terbaik dengan jahitan yang sangat rapi dan bagus dengan standar import.\r\n\r\nNama : MOKS Sporty Jersey Series 41\r\nWarna : Biru Hitam - Sublim Printing\r\nModel : Kerah Shanghai\r\nBahan/Material : Dryfit Premium', 100, 1, 127000, '3.png', 0, 0),
(4, 'MOKS Sporty Jersey Series 38', 1, 'MOKS SPORTY JERSEY dibuat untuk kamu yang suka beraktifitas tanpa membatasi ruang gerakmu.\r\n\r\nProduk yang kami sediakan berbahan 100% polyester, berbahan kualitas terbaik dengan jahitan yang sangat rapi dan bagus dengan standar import.\r\n\r\nNama : MOKS Sporty Jersey Series 38\r\nWarna : Hijau Hitam - Sublim Printing\r\nModel : Kerah Shanghai\r\nBahan/Material : Dryfit Premium', 20, 1, 127000, '4.png', 0, 0),
(5, 'MOKS Taekwondo Fighter Series 33 - White', 2, 'MOKS SPORT Taekwondo Jersey, dibuat untuk kamu para pecinta Taekwondo yang ingin merasakan kenyamanan dalam latihan karena berbahan Polyester dan Dryfit yang tentunya sangat mudah menyerap keringat dan memiliki motif Desain yang banyak.\r\n\r\nNama : MOKS Taekwondo Fighter Series 33\r\nWarna : Putih Sublim Printing\r\nModel : Kerah Shanghai\r\nBahan/Material : Dryfit Premium', 100, 1, 127000, '5.png', 0, 1),
(6, 'MOKS Karate Fighter Series 9 - Black', 3, 'MOKS SPORT Karate Jersey, dibuat untuk kamu para pecinta Karate yang ingin merasakan kenyamanan dalam latihan karena berbahan Polyester dan Dryfit yang tentunya sangat mudah menyerap keringat dan memiliki motif Desain yang banyak.\r\n\r\nNama : MOKS Karate Fighter Series 9\r\nWarna : Hitam - Sublim Printing\r\nModel : Kerah Shanghai\r\nBahan/Material : Dryfit Premium', 100, 1, 127000, '6.png', 0, 0),
(7, 'MOKS Karate Fighter Series 3 -White', 3, 'MOKS SPORT Karate Jersey, dibuat untuk kamu para pecinta Karate yang ingin merasakan kenyamanan dalam latihan karena berbahan Polyester dan Dryfit yang tentunya sangat mudah menyerap keringat dan memiliki motif Desain yang banyak.\r\n\r\nNama : MOKS Karate Fighter Series 3\r\nWarna : Putih - Sublim Printing\r\nModel : Kerah Shanghai\r\nBahan/Material : Dryfit Premium', 100, 1, 127000, '7.png', 0, 0),
(8, 'MOKS Gamers Series 9', 4, 'MOKS SPORT E-Sport Jersey, hadir untuk kamu para gamers atau komunitas esport yang sedang mencari jersey, jadikan tim kesayanganmu tampil lebih kece dengan jersey kami.\r\n\r\nNama : MOKS Gamers Series 9\r\nWarna : Ungu Putih - Sublim Printing\r\nModel : Kerah Shanghai\r\nBahan/Material : Dryfit Premium', 100, 1, 127000, '8.png', 0, 0),
(9, 'MOKS Gamers Series 13', 4, 'MOKS SPORT E-Sport Jersey, hadir untuk kamu para gamers atau komunitas esport yang sedang mencari jersey, jadikan tim kesayanganmu tampil lebih kece dengan jersey kami.\r\n\r\nNama : MOKS Gamers Series 13\r\nWarna : Biru Hitam - Sublim Printing\r\nModel : Kerah Shanghai\r\nBahan/Material : Dryfit Premium', 100, 1, 127000, '9.png', 0, 0),
(10, 'MOKS Basket Pants Series 1 - Black', 5, 'MOKS BASKET pants, dibuat untuk kamu para pecinta Basket yang ingin merasakan kenyamanan dalam latihan dan pertandingan karena berbahan Polyester dan Dryfit yang tentunya sangat mudah menyerap keringat dan memiliki motif Desain yang banyak.\r\n\r\nNama : MOKS Basket Pants Series 1\r\nWarna : Hitam - Sublim Printing\r\nModel : Celana Pendek\r\nBahan/Material : Dryfit Premium', 100, 1, 100000, '10.png', 0, 0),
(11, 'MOKS Basket Pants Series 1 - White', 5, 'MOKS BASKET pants, dibuat untuk kamu para pecinta Basket yang ingin merasakan kenyamanan dalam latihan dan pertandingan karena berbahan Polyester dan Dryfit yang tentunya sangat mudah menyerap keringat dan memiliki motif Desain yang banyak.MOKS BASKET pants, dibuat untuk kamu para pecinta Basket yang ingin merasakan kenyamanan dalam latihan dan pertandingan karena berbahan Polyester dan Dryfit yang tentunya sangat mudah menyerap keringat dan memiliki motif Desain yang banyak.\r\n\r\nNama : MOKS Basket Pants Series 1\r\nWarna : Putih - Sublim Printing\r\nModel : Celana Pendek\r\nBahan/Material : Dryfit Premium', 100, 1, 100000, '11.png', 0, 0),
(12, 'MOKS Basket Jersey Series 4 - Blue', 6, 'MOKS BASKET Jersey, dibuat untuk kamu para pecinta Basket yang ingin merasakan kenyamanan dalam latihan karena berbahan Polyester dan Dryfit yang tentunya sangat mudah menyerap keringat dan memiliki motif Desain yang banyak.\r\n\r\nNama : MOKS Basket Jersey Series 4\r\nWarna : Biru - Sublim Printing\r\nModel : Kerah Oblong\r\nBahan/Material : Dryfit Premium', 100, 1, 138800, '12.png', 0, 0),
(13, 'MOKS Basket Jersey Series 1 - Green', 6, 'MOKS BASKET Jersey, dibuat untuk kamu para pecinta Basket yang ingin merasakan kenyamanan dalam latihan karena berbahan Polyester dan Dryfit yang tentunya sangat mudah menyerap keringat dan memiliki motif Desain yang banyak.MOKS BASKET Jersey, dibuat untuk kamu para pecinta Basket yang ingin merasakan kenyamanan dalam latihan karena berbahan Polyester dan Dryfit yang tentunya sangat mudah menyerap keringat dan memiliki motif Desain yang banyak.\r\n\r\nNama : MOKS Basket Jersey Series 1\r\nWarna : Hijau - Sublim Printing\r\nModel : Kerah Oblong\r\nBahan/Material : Dryfit Premium', 100, 1, 138800, '13.png', 0, 0),
(14, 'MOKS Basket Jersey Series 1 - White', 6, 'MOKS BASKET Jersey, dibuat untuk kamu para pecinta Basket yang ingin merasakan kenyamanan dalam latihan karena berbahan Polyester dan Dryfit yang tentunya sangat mudah menyerap keringat dan memiliki motif Desain yang banyak.\r\n\r\nNama : MOKS Basket Jersey Series 1\r\nWarna : Putih - Sublim Printing\r\nModel : Kerah Oblong\r\nBahan/Material : Dryfit Premium', 100, 1, 138800, '14.png', 0, 0),
(15, 'MOKS Casual Jacket Training series 31', 7, 'MOKS Casual Jacket dibuat oleh tangan-tangan profesional dengan standar produksi international, MOKS hadir untuk melengkapi kebutuhan outfit mu tanpa membatasi ruang gerak tubuh.\r\n\r\nNama : MOKS Casual Jacket Training series 31\r\nWarna : Hijau - Sublim Printing\r\nModel : Zipper\r\nBahan/Material : Dryfit Premium', 100, 1, 255000, '15.png', 0, 0),
(16, 'MOKS Casual Jacket Training series 41', 7, 'MOKS Casual Jacket dibuat oleh tangan-tangan profesional dengan standar produksi international, MOKS hadir untuk melengkapi kebutuhan outfit mu tanpa membatasi ruang gerak tubuh.\r\n\r\nNama : MOKS Casual Jacket Training series 41\r\nWarna : Hitam Abu - Sublim Printing\r\nModel : Zipper\r\nBahan/Material : Dryfit Premium', 100, 1, 255000, '16.png', 0, 0),
(17, 'MOKS Casual Jacket Training series 28', 7, 'MOKS Casual Jacket dibuat oleh tangan-tangan profesional dengan standar produksi international, MOKS hadir untuk melengkapi kebutuhan outfit mu tanpa membatasi ruang gerak tubuh.MOKS Casual Jacket dibuat oleh tangan-tangan profesional dengan standar produksi international, MOKS hadir untuk melengkapi kebutuhan outfit mu tanpa membatasi ruang gerak tubuh.\r\n\r\nNama : MOKS Casual Jacket Training series 28\r\nWarna : Donker Merah - Sublim Printing\r\nModel : Zipper\r\nBahan/Material : Dryfit Premium', 100, 1, 255000, '17.png', 0, 0),
(18, 'Adidas Unisex Football - JH1271', 8, 'MOKS hadir untuk melengkapi perlengkapan olahraga mu.\r\n\r\nNama : Adidas Unisex Football - JH1271\r\nWarna : Putih – Laminasi\r\nBahan/Material : Kulit Sintetis', 100, 1, 230000, '18.png', 0, 0),
(19, 'Adidas Unisex Ball Starlancer Club - IT6383', 8, 'MOKS hadir untuk melengkapi perlengkapan olahraga mu.\r\n\r\nNama : adidas Unisex Ball Starlancer Club - IT6383\r\nWarna : Kuning Lemon – Laminasi\r\nBahan/Material : Kulit Sintetis', 100, 1, 300000, '19.png', 0, 0),
(20, 'Ortuseight Forte Claws IN – Cloud Blue 11020561', 9, 'MOKS hadir untuk melengkapi perlengkapan olahraga mu.\r\n\r\nNama : Ortuseight Forte Claws IN\r\nWarna : Cloud Blue – Laminasi\r\nBahan/Material : Kulit Sintetis', 100, 1, 509000, '20.png', 0, 0);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `alamat_pengiriman`
--
ALTER TABLE `alamat_pengiriman`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_pengguna` (`id_pengguna`);

--
-- Indeks untuk tabel `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_pesanan` (`id_pesanan`),
  ADD KEY `id_produk` (`id_produk`);

--
-- Indeks untuk tabel `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indeks untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_pengguna` (`id_pengguna`),
  ADD KEY `pesanan_ibfk_2` (`id_alamat`);

--
-- Indeks untuk tabel `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_kategori` (`id_kategori`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `alamat_pengiriman`
--
ALTER TABLE `alamat_pengiriman`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `produk`
--
ALTER TABLE `produk`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `alamat_pengiriman`
--
ALTER TABLE `alamat_pengiriman`
  ADD CONSTRAINT `alamat_pengiriman_ibfk_1` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD CONSTRAINT `detail_pesanan_ibfk_1` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `detail_pesanan_ibfk_2` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  ADD CONSTRAINT `pesanan_ibfk_1` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pesanan_ibfk_2` FOREIGN KEY (`id_alamat`) REFERENCES `alamat_pengiriman` (`id`);

--
-- Ketidakleluasaan untuk tabel `produk`
--
ALTER TABLE `produk`
  ADD CONSTRAINT `produk_ibfk_1` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
