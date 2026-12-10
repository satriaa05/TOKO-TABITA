# Tabita Modiste

E-commerce garment wanita berbasis Laravel dengan checkout multi-user aman, pembayaran terverifikasi, pengiriman terlacak, promo otomatis, galeri warna, dashboard Admin/Owner, dan modul **Web Security Audit & Bug Hunter**.

## Teknologi utama

Laravel 12 · PHP 8.4+ · MySQL · Blade/Bootstrap · Leaflet + OpenStreetMap · Midtrans · Biteship · DomPDF.

## Fitur penting

- Cart & checkout per akun/session; invoice unik; stok **warna × ukuran** dikunci saat checkout.
- Transfer BCA terverifikasi Admin; QRIS/e-wallet/VA siap API Midtrans.
- Kurir Grab/JNE/SiCepat, Reguler/Instan, tracking scan & peta gratis.
- Promo otomatis: harga lama dicoret di katalog/detail/cart/checkout.
- Galeri foto per warna (swatch, swipe, thumbnail warna).
- Role Admin/Owner + permission sisi server; pembeli tidak bisa lihat pesanan orang lain.
- Security Audit: score 0–100, 15 jenis pemeriksaan, evidence aman, PDF, retest.
- Halaman CSA read-only `/csa`, PDF UAS, PDF penetration test, slide video IP, export DB ter-redact.

## Akun & password

> Kredensial default dari seeder. **Ganti sebelum produksi.**

| Role | Email / Username | Password | Akses |
|---|---|---|---|
| Owner | `owner@tokotabita.test` | `Tabita-Owner-123` | Akses penuh: user, pengaturan, produk, promo, security audit |
| Admin | `admin@tokotabita.test` | `Tabita-Admin-123` | Pesanan, pembayaran, pengiriman, produk, promo sesuai permission |
| Customer (uji) | `sim.bayar@tokotabita.test` | `SimBayar-123` | Beranda, katalog, cart, checkout, tracking, notifikasi sendiri |
| Customer (uji) | `cart.verify@tokotabita.test` | `CartVerify-123` | Akun uji keranjang/checkout |

Pembeli baru bisa daftar via `/register` dengan role `customer`.

## Instalasi singkat

```bash
composer install
npm install && npm run build
cp .env.example .env
php artisan key:generate
php artisan migrate --force
php artisan db:seed --class=PermissionSeeder --force
php artisan db:seed --class=PaymentChannelSeeder --force
php artisan storage:link
php artisan serve
```

Untuk membuat ulang file PDF setelah identitas/scan berubah:

```bash
php artisan csa:generate-reports
```

## Test

```bash
php artisan view:clear
php artisan test
```

Hasil: **203 test, 203 passed, 985 assertions**.

## Link penting

| Kebutuhan | Path |
|---|---|
| Beranda | `/` |
| Login | `/login` |
| Dashboard Admin/Owner | `/dashboard` |
| Security Audit | `/security` |
| CSA read-only | `/csa` |
| UAS CSA (5 poin) | `/csa/report` · `HASIL-UAS/UAS-CSA.pdf` |
| UAS IP (penetration test + perbaikan) | `/csa/penetration-report` · `HASIL-UAS/UAS-IP-Penetration-Test.pdf` |
| Export DB (Owner/Admin) | `/csa/database-export` · `HASIL-UAS/database-export.sql` |

## Pengumpulan tugas

1. Buka folder Windows `C:\Users\LENOVO\Documents\TOKO TABITA\HASIL-UAS`.
2. Upload `UAS-CSA.pdf`, `UAS-IP-Penetration-Test.pdf`, dan `database-export.sql` ke Drive.
3. Ambil URL video dengan merekam `/csa/video` (naskah: `docs/IP-VIDEO-SCRIPT.md`).
4. Kumpulkan link Drive + URL video di Cyber.

## Catatan

- Midtrans/Resend/Biteship live masih perlu kredensial; sebelum itu metode otomatis tampil sebagai “Segera Hadir”.
- Peta menampilkan **titik scan nyata**, bukan GPS kurir palsu.
- Documentasi lengkap ada di folder `docs/`, terutama `docs/RINGKASAN-PERCAKAPAN.md`, `docs/LAPORAN-AUDIT-PERBAIKAN.md`, `docs/PANDUAN-SECURITY-AUDIT.md`, dan `docs/DEPLOY-SHARED-HOSTING.md`.
