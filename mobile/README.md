# Kasirku — Aplikasi Kasir Mobile

Aplikasi Android untuk kasir, dibangun dengan Flutter. Aplikasi ini mengonsumsi REST API Laravel yang ada di folder `backend`, dan dipakai berdampingan dengan aplikasi web admin di folder `web`.

Keunggulan utamanya ada pada pemindai barcode: kasir cukup mengarahkan kamera ke produk, dan produk langsung masuk ke keranjang tanpa perlu mengetik.

## Prasyarat

Flutter SDK, Android Studio beserta satu emulator atau perangkat fisik, dan backend Kasirku yang sudah berjalan. Jalankan `php artisan serve` dari folder `backend` sebelum memulai aplikasi ini.

## Konfigurasi

Alamat API berada pada konstanta `apiBaseUrl` di `lib/core/config.dart`, bernilai `http://10.0.2.2:8000/api` secara bawaan. Angka `10.0.2.2` adalah alias yang dipakai emulator Android untuk menjangkau komputer host, jadi nilai itu sudah benar untuk pengembangan di emulator. Untuk perangkat fisik, ganti dengan alamat IP komputer Anda di jaringan WiFi yang sama, misalnya `http://192.168.1.10:8000/api`.

## Menjalankan

```bash
flutter pub get
flutter run
```

Pemindai barcode memerlukan izin kamera. Pada perangkat fisik izin akan diminta saat layar pemindai pertama kali dibuka. Pada emulator, kamera virtual perlu diaktifkan terlebih dahulu di pengaturan AVD.

## Pengujian

```bash
flutter analyze
flutter test
```

Perintah pertama harus menghasilkan `No issues found!`, perintah kedua menjalankan pengujian unit untuk pemformatan rupiah dan label metode pembayaran. Keduanya juga dijalankan otomatis oleh GitHub Actions pada setiap perubahan di folder ini.

## Struktur `lib`

| Folder | Isi |
| --- | --- |
| `core` | `api_client.dart` untuk permintaan HTTP beserta token, `config.dart` untuk alamat API, `errors.dart` untuk penanganan galat, `format.dart` untuk pemformatan rupiah dan tanggal |
| `models` | `product.dart` dan `transaction.dart`, pemetaan data dari API |
| `providers` | `auth_provider.dart` untuk sesi masuk, `cart_provider.dart` untuk isi keranjang |
| `screens` | Satu berkas per layar |
| `services` | `product_service.dart`, pengambilan data produk termasuk pencarian berdasarkan barcode |
| `widgets` | `cart_sheet.dart`, `receipt_dialog.dart`, dan `status_badge.dart` |

## Layar

| Berkas | Fungsi |
| --- | --- |
| `login_screen.dart` | Masuk dengan akun kasir |
| `home_screen.dart` | Kerangka utama dan navigasi antarlayar |
| `cashier_screen.dart` | Layar kasir: daftar produk, keranjang, dan pembayaran |
| `scanner_screen.dart` | Pemindai barcode lewat kamera |
| `history_screen.dart` | Riwayat transaksi |
| `transaction_detail_screen.dart` | Rincian satu transaksi beserta struknya |

## Alur kasir

Kasir masuk dengan akunnya, lalu membuka layar kasir. Produk ditambahkan ke keranjang dengan memilih dari daftar atau dengan memindai barcode lewat kamera. Setelah keranjang terisi, kasir memilih metode pembayaran berupa tunai, QRIS, atau transfer, lalu menyelesaikan transaksi. Struk langsung ditampilkan, dan transaksinya tercatat di riwayat yang bisa dibuka kembali kapan saja.