# Naskah Narasi Video IP — Tabita Modiste

Video ini menjelaskan fitur website Tabita Modiste. Gunakan halaman `/csa/video` sebagai slide,
tekan F11, klik **Play Auto**, lalu rekam layar. Durasi ideal 8 slide × 7 detik ≈ 56 detik.
Naskah di bawah dibacakan mengikuti nomor slide.

## Slide 1 — Pembukaan

"Website Tabita Modiste adalah toko garment dengan alur belanja lengkap: katalog, keranjang, checkout, pembayatan terverifikasi, pengiriman terlacak, dan dashboard Admin serta Owner. Sistem dibangun dengan Laravel, MySQL, Blade dan Bootstrap, Leaflet untuk peta, Midtrans untuk gateway, Biteship untuk pengiriman, serta DomPDF untuk laporan."

## Slide 2 — Multi-user & Checkout

"Setiap pelanggan memiliki keranjang dan sesi tersendiri, jadi barang pelanggan A tidak muncul di pelanggan B. Saat checkout, sistem membuat nomor invoice unik dan mengunci stok per kombinasi warna dan ukuran. Misalnya Hitam M lima, Putih S tiga, Cream L empat — yang dipotong adalah varian yang dipilih, bukan stok total produk."

## Slide 3 — Pembayaran

"Untuk transfer manual, pembeli mengirim ke rekening BCA 7963069288 atas nama Retno Adwianti, lalu Admin memverifikasi bukti. Metode QRIS, GoPay, OVO, DANA, ShopeePay, dan Virtual Account sudah ditampilkan sebagai ‘Segera Hadir’. Begitu kredensial Midtrans diisi, metode tersebut aktif otomatis. Status lunas hanya diubah oleh webhook terverifikasi atau Admin — bukan oleh redirect browser."

## Slide 4 — Produk, Promo & Galeri

"Owner dan Admin dapat mengelola produk, warna, varian, stok, foto, urutan galeri, dan promo. Galeri foto mengikuti warna yang dipilih pembeli, lengkap dengan swatch, geser gambar, dan indikator posisi foto. Promo aktif otomatis sesuai tanggal; harga lama dicoret dan diganti harga promo di beranda, katalog, detail, keranjang, dan checkout."

## Slide 5 — Pengiriman & Tracking

"Kurir yang tersedia adalah Grab, JNE, dan SiCepat dengan layanan Reguler serta Instan. Estimasi instan memakai format jam seperti e-commerce. Peta memakai Leaflet dan OpenStreetMap tanpa API key. Titik pada peta berasal dari scan nyata Biteship yang disinkron tiap lima menit — sistem tidak membuat pergerakan kurir palsu."

## Slide 6 — Admin, Owner & Keamanan

"Hak akses dijaga middleware di sisi server. Pembeli hanya melihat pesanannya sendiri. Admin bekerja sesuai permission yang diberikan Owner, sementara Owner memiliki akses penuh. Modul Web Security Audit mampu memindai target yang sudah terverifikasi dengan metode aman, menghasilkan skor, temuan, bukti, rekomendasi, laporan PDF, dan retest."

## Slide 7 — Arsitektur & Error Log

"Arsitektur aplikasi memakai multi-tier: presentation, application/service, domain/model, dan database. Aktivitas penting tercatat di AuditLog, PaymentWebhookLog, dan SystemErrorLog. Trigger database otomatis mencatat perubahan status pembayaran serta webhook yang gagal, sehingga mudah diaudit."

## Slide 8 — Penutup & Skalabilitas

"Skalabilitas dijaga dengan transaksi database, lock stok, antrean untuk scan dan sinkronisasi, cache geocoding, seeder yang aman dijalankan ulang, serta cron lima menit untuk shared hosting. Seluruh fitur diuji otomatis — 195 test dengan 945 assertion. PDF UAS dan export database tersedia di halaman CSA. Terima kasih."

---

## Checklist pengumpulan

- [ ] Rekam layar `/csa/video` dengan narasi di atas.
- [ ] Upload video ke Drive.
- [ ] Upload folder code / repository ke Drive.
- [ ] Download `tabita-modiste-csa-db.sql` dari Owner → Pengaturan Bisnis.
- [ ] Ambil `HASIL-UAS/UAS-CSA.pdf` (UAS CSA) dan `HASIL-UAS/UAS-IP-Penetration-Test.pdf` (UAS IP point 3).
- [ ] Kumpulkan link Drive di Cyber.
