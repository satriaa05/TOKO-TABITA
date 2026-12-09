# Tabita Modiste — E-Commerce + Web Security Audit

Website Laravel untuk **Tabita Modiste**: toko garment wanita dengan checkout multi-user aman,
pembayaran terverifikasi, pengiriman terlacak, promo otomatis, galeri warna, dashboard Admin/Owner,
serta modul **Web Security Audit & Bug Hunter** untuk tugas keamanan web.

---

## 1. Teknologi

| Lapisan | Teknologi |
|---|---|
| Backend | Laravel 12, PHP 8.4+, Eloquent/MySQL |
| Frontend | Blade, Bootstrap 5, Vite, Leaflet |
| Peta | OpenStreetMap + Nominatim + OSRM (tanpa API key) |
| Payment | Midtrans (QRIS/e-wallet/VA) + transfer bank manual |
| Shipping | Biteship (Grab, JNE, SiCepat) |
| PDF | DomPDF |
| Testing | PHPUnit (200 test / 975 assertion) |
| Deploy | Shared hosting cPanel / Docker + queue worker |

Arsitektur: **Multi-tier** — Presentation (Blade) → Application (Controller/Service/Job) →
Domain (Model/Enum/Middleware) → Database (MySQL).

---

## 2. Fitur Utama

### Storefront & transaksi
- Katalog, detail produk, keranjang per user/session.
- Checkout dengan alamat tersimpan/baru, kode pos, voucher, promo.
- Invoice unik + idempotensi; stok varian **warna × ukuran** dikunci dengan `lockForUpdate`.
- Restock otomatis saat pembayaran gagal/expired/refund, dijaga `stock_released_at`.
- Promo otomatis berdasarkan tanggal: harga lama dicoret di beranda, katalog, detail, cart, checkout.
- Galeri foto per warna: swatch, swipe, indikator foto, thumbnail warna.
- Tracking: timeline scan, peta Leaflet, Riwayat Lokasi, polling scan tiap 5 menit.

### Pembayaran & pengiriman
- Transfer bank: **BCA 7963069288 a.n. RETNO ADWIANTI**, verifikasi bukti oleh Admin.
- QRIS/GoPay/OVO/DANA/ShopeePay/VA tampil sebagai **Segera Hadir** sebelum API; aktif otomatis
  setelah `MIDTRANS_SERVER_KEY` diisi.
- Webhook terverifikasi & idempoten; status PAID hanya dari webhook/Admin.
- Kurir Grab/JNE/SiCepat, Reguler/Instan, ongkir maks Rp17.000, gratis ≥ Rp300.000.
- Estimasi instan format jam (`1-3 jam`), bisa diatur Owner.

### Admin & Owner
- Role/permission di sisi server (`role:`, `permission:`), default deny.
- Admin: pesanan, pembayaran, pengiriman, produk, promo sesuai izin.
- Owner: akses penuh, termasuk user, settings, metode pembayaran, security audit, laporan.
- Jejak Audit, PDF invoice, dan laporan transaksi.

### Web Security Audit & Bug Hunter
- Dashboard dark cybersecurity: Security Score 0–100, severity, grafik, riwayat.
- 5 modul pemeriksaan: Reconnaissance, Web Application, Database, Security Configuration, Laravel.
- Target wajib diverifikasi; IP/localhost ditolak untuk mencegah SSRF.
- Non-destruktif: GET/HEAD, payload jinak, tanpa brute force/DoS/delete data.
- Terminal progres real-time, Stop Scan, retest, PDF report.
- Bukti di-redact: tidak menyimpan password, token, API key, email, atau telepon.

### Modul kampus (CSA/UAS/IP)
- Halaman publik read-only: `/csa`.
- PDF UAS: `/csa/report` (arsitektur MVC, error log, trigger DB, dokumentasi sistem, skalabilitas).
- Slide video IP: `/csa/video`, naskah: `docs/IP-VIDEO-SCRIPT.md`.
- Export DB ter-redact: Owner → `/csa/database-export`.
- Identitas diatur Owner → Pengaturan Bisnis atau env `CSA_STUDENT_NAME`, `CSA_STUDENT_NIM`, `CSA_COURSE_NAME`.

---

## 3. Hak Akses Ringkas

| Role | Akses utama |
|---|---|
| Customer | Katalog, cart, checkout, pembayaran, tracking, notifikasi milik sendiri |
| Admin | Pesanan, verifikasi bayar, pengiriman, produk, promo sesuai permission |
| Owner | Semua modul + user + settings + security audit + CSA export |

Pembeli tidak bisa membuka pesanan pembeli lain; Admin tidak mendapat hak Owner tanpa izin.

---

## 4. Instalasi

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

Untuk produksi shared hosting, ikuti `docs/DEPLOY-SHARED-HOSTING.md`.

---

## 5. Konfigurasi penting

```env
APP_ENV=production
APP_DEBUG=false
APP_URL=https://domain-anda
DB_CONNECTION=mysql
MAIL_MAILER=resend
RESEND_API_KEY=
MIDTRANS_SERVER_KEY=
MIDTRANS_CLIENT_KEY=
BITESHIP_API_KEY=
BITESHIP_WEBHOOK_TOKEN=
SECURITY_SCAN_SYNC=false
CSA_STUDENT_NAME="Nama Mahasiswa"
CSA_STUDENT_NIM="000000000"
CSA_COURSE_NAME="Mata Kuliah"
```

`MIDTRANS_*`, `RESEND_API_KEY`, dan Biteship live masih perlu diisi untuk integrasi produksi.
Sebelum itu, metode otomatis tampil sebagai “Segera Hadir” dan email masih `log`.

---

## 6. Testing

```bash
php artisan view:clear
php artisan test
```

Hasil terakhir: **200 test, 200 passed, 975 assertions**.

---

## 7. Dokumentasi

| File | Isi |
|---|---|
| `docs/RINGKASAN-PERCAKAPAN.md` | Ringkasan seluruh percakapan & keputusan |
| `docs/LAPORAN-AUDIT-PERBAIKAN.md` | Daftar perbaikan & error yang teratasi |
| `docs/LAPORAN-TESTING.md` | Status PASS/BLOCKED & command test |
| `docs/PANDUAN-MULTIUSER-GALERI.md` | Cart, stok, varian, galeri, konkurensi |
| `docs/PANDUAN-SECURITY-AUDIT.md` | Modul Bug Hunter & target verification |
| `docs/PANDUAN-TUNNEL-LOKAL.md` | Cloudflare Tunnel + webhook lokal |
| `docs/PANDUAN-PETA-GRATIS.md` | Leaflet/OSM/Nominatim/OSRM |
| `docs/DEPLOY-SHARED-HOSTING.md` | Deploy cPanel/Rumahweb |
| `docs/IP-VIDEO-SCRIPT.md` | Naskah narasi video IP |
| `docs/env.production.example` | Template .env produksi |

---

## 8. Pengumpulan Tugas

1. Upload folder/repository code ke Drive.
2. Download `tabita-modiste-csa-db.sql` dari Owner → `/csa/database-export`.
3. Download `UAS-Tabita-Modiste.pdf` dari `/csa/report`.
4. Download `Penetration-Testing-Hasil-Perbaikan-Tabita-Modiste.pdf` dari `/csa/penetration-report`.
5. Rekam `/csa/video` dengan naskah `docs/IP-VIDEO-SCRIPT.md`, upload ke Drive.
6. Kumpulkan link Drive di Cyber.

> Halaman `/csa` adalah **read only** untuk publik. Tidak ada aksi tulis di sana.

---

## 9. Catatan kejujuran

- QRIS/e-wallet/VA belum live sampai kredensial Midtrans diisi.
- Email belum masuk inbox sampai `MAIL_MAILER=resend` + `RESEND_API_KEY` aktif.
- Biteship masih bisa dalam mode testing; saldo/top up perlu diverifikasi di dashboard.
- GPS kurir live tidak tersedia untuk JNE/SiCepat; peta menampilkan **titik scan nyata**, bukan pergerakan palsu.
- Security scan tidak melakukan eksploitasi aktif; temuan bersifat potensial dan perlu konfirmasi manual.

---

## 10. Lisensi

Kode aplikasi dibuat untuk kebutuhan proyek Tabita Modiste dan tugas mata kuliah.
