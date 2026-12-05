# Kasirku — Aplikasi Web Admin dan Kasir

Antarmuka web Kasirku. Dibangun dengan Vue 3 (Composition API), Vite, Tailwind CSS, Pinia, dan Vue Router. Aplikasi ini mengonsumsi REST API Laravel yang ada di folder `backend`.

Admin memakainya untuk mengelola produk, kategori, stok, pengguna, dan pengaturan toko, serta membaca laporan penjualan. Kasir memakainya untuk melayani transaksi di layar kasir.

## Prasyarat

Node.js 20.19 atau lebih baru, serta backend Kasirku yang sudah berjalan. Jalankan `php artisan serve` dari folder `backend` sebelum memulai aplikasi web ini.

## Konfigurasi

Alamat API dibaca dari variabel `VITE_API_URL`, dan bila variabel itu tidak ada, dipakai nilai bawaan `http://127.0.0.1:8000/api`. Karena itu aplikasi ini sudah bisa dijalankan apa adanya tanpa berkas konfigurasi tambahan.

Bila backend Anda berjalan di host atau port lain, buat berkas `.env` di folder ini dengan isi:

```
VITE_API_URL=http://127.0.0.1:8000/api
```

lalu sesuaikan nilainya.

## Menjalankan

```bash
npm install
npm run dev
```

Aplikasi terbuka di `http://localhost:5173`. Masuk memakai akun admin atau kasir yang tersedia setelah seeder backend dijalankan; kredensialnya tercantum di README utama repositori.

## Build produksi

```bash
npm run build
npm run preview
```

Hasil build berada di folder `dist`. Perintah `npm run build` juga dijalankan otomatis oleh GitHub Actions pada setiap perubahan di folder ini.

## Struktur `src`

| Folder | Isi |
| --- | --- |
| `assets` | `main.css`, titik masuk gaya beserta Tailwind |
| `components` | `BaseModal.vue` dan `ReceiptModal.vue` |
| `layouts` | `AppLayout.vue`, kerangka halaman dengan navigasi |
| `lib` | `api.js` (Axios beserta interceptor token dan penanganan 401), `errors.js`, `format.js` |
| `router` | `index.js`, definisi rute beserta penjaga autentikasi |
| `stores` | `auth.js`, state Pinia untuk token dan data pengguna |
| `views` | Satu berkas per halaman |

Di luar folder tersebut ada `App.vue` sebagai akar komponen dan `main.js` sebagai titik masuk.

## Halaman

| Berkas | Fungsi |
| --- | --- |
| `LoginView.vue` | Masuk sebagai admin atau kasir |
| `DashboardView.vue` | Ringkasan penjualan harian, stok menipis, dan transaksi terbaru |
| `CashierView.vue` | Layar kasir: pilih produk, kelola keranjang, selesaikan pembayaran |
| `ProductsView.vue` | Kelola produk beserta harga dan barcode |
| `CategoriesView.vue` | Kelola kategori produk |
| `StockView.vue` | Penyesuaian dan pemantauan stok |
| `HistoryView.vue` | Riwayat transaksi beserta rinciannya |
| `ReportsView.vue` | Laporan penjualan |
| `UsersView.vue` | Kelola akun admin dan kasir |
| `StoreSettingsView.vue` | Identitas toko yang tampil di struk |
| `ProfileView.vue` | Profil pengguna dan ganti kata sandi |

## Autentikasi

Token Sanctum disimpan di `localStorage` dengan kunci `kasirku_token`, dan disisipkan otomatis ke setiap permintaan oleh interceptor di `lib/api.js`. Bila server membalas 401 di luar permintaan masuk, token dan data pengguna dihapus lalu pengguna diarahkan ke halaman masuk.