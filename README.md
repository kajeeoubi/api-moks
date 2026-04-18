# API MOKS (PHP + MySQL)

Backend API untuk aplikasi Android MOKS (e-commerce perlengkapan olahraga).

## Ringkasan

Project ini menyediakan endpoint untuk:

- autentikasi pengguna (login/register)
- katalog produk dan produk populer
- profil pengguna
- alamat pengiriman
- checkout dan riwayat/detail pesanan
- upload bukti pembayaran
- data ongkir (RajaOngkir)

## Teknologi

- PHP (native)
- MySQL
- Laragon/Apache (lokal)
- RajaOngkir API (provinsi, kota, ongkir)

## Struktur Folder

```text
moks/
|- koneksimysql.php
|- login.php
|- register.php
|- produk.php
|- checkout.php
|- upload_bukti_bayar.php
|- moks.sql
|- avatar/
|- gambar/
|- bukti_bayar/
```

## Prasyarat

- Laragon/XAMPP dengan PHP 8+ dan MySQL aktif
- Database MySQL bernama `moks`
- Ekstensi PHP `mysqli` dan `curl` aktif

## Setup Lokal

1. Letakkan folder project di:

   `C:\laragon\www\moks`

2. Buat database `moks` di MySQL.

3. Import file SQL:

   `moks.sql`

4. Sesuaikan konfigurasi database di file `koneksimysql.php`:

   - host
   - user
   - password
   - database

5. Pastikan folder upload ada dan bisa ditulis:

   - `avatar/`
   - `bukti_bayar/`
   - `gambar/`

6. Jalankan server Laragon, lalu akses API:

   `http://localhost/moks/`

## Daftar Endpoint

Base URL lokal:

`http://localhost/moks/`

### Autentikasi

- `POST /login.php`
- `POST /register.php`

### Produk

- `GET /produk.php`
- `GET /produk_populer.php`
- `POST /perbarui_viewer.php`
- `POST /tambah_produk.php`
- `POST /tambah_kategori.php`

### Profil Pengguna

- `POST /ambil_profile.php`
- `POST /perbarui_profile.php`
- `POST /perbarui_sandi.php`
- `POST /perbarui_avatar.php`

### Alamat Pengiriman

- `POST /ambil_alamat_pengiriman.php`
- `POST /tambah_alamat_pengiriman.php`
- `POST /perbarui_alamat_pengiriman.php`
- `POST /perbarui_alamat_utama.php`
- `POST /hapus_alamat_pengiriman.php`

### Pesanan

- `POST /checkout.php`
- `POST /riwayat_pesanan.php`
- `POST /detail_pesanan.php`
- `POST /upload_bukti_bayar.php`

### RajaOngkir

- `GET /ambil_provinsi_kota.php?tipe=provinsi`
- `GET /ambil_provinsi_kota.php?tipe=kota&province={id}`
- `POST /ambil_id_kota.php`
- `POST /cek_ongkir.php`

## Contoh Request

### Login

Endpoint:

`POST /login.php`

Body form-data:

- `email`
- `password`

Contoh respons sukses:

```json
{
  "result": 1,
  "data": {
    "id": 1,
    "nama": "Kibo",
    "email": "kibo@mail.com",
    "status": 1
  }
}
```

## Konfigurasi yang Perlu Diperhatikan

- RajaOngkir API key saat ini masih hardcoded di:
  - `ambil_provinsi_kota.php`
  - `cek_ongkir.php`

- Origin ongkir di `cek_ongkir.php` masih statis (`399` / Semarang).

Untuk produksi, disarankan memindahkan API key ke environment variable atau file konfigurasi terpisah yang tidak di-commit.

## Integrasi dengan Android

Jika project Android berada di device/emulator:

- Emulator Android Studio biasanya memakai `10.0.2.2` untuk akses localhost host machine.
- Contoh base URL Android:

  `http://10.0.2.2/moks/`

## Lisensi

Project ini digunakan untuk kebutuhan pembelajaran/perkuliahan.