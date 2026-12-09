<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>UAS - {{ $studentName }}</title>
    <style>
        body { font-family: DejaVu Sans, Arial, sans-serif; font-size: 10px; color: #222; line-height: 1.5; }
        h1 { font-size: 20px; margin-bottom: 2px; }
        h2 { font-size: 13px; border-bottom: 1px solid #999; padding-bottom: 3px; margin-top: 18px; }
        h3 { font-size: 11px; margin-bottom: 4px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { border: 1px solid #bbb; padding: 5px; text-align: left; }
        th { background: #eee; }
        pre { font-family: DejaVu Sans Mono, monospace; font-size: 8px; background: #f6f6f6; border: 1px solid #ccc; padding: 8px; white-space: pre-wrap; }
        .muted { color: #666; }
    </style>
</head>
<body>
    <h1>UAS — Web Security Audit &amp; E-Commerce Tabita Modiste</h1>
    <div class="muted">{{ $courseName }} · Generated {{ now()->format('d F Y H:i') }} WIB</div>

    <table style="margin-top:10px;">
        <tr><th>Nama</th><td>{{ $studentName }}</td><th>NIM</th><td>{{ $studentNim }}</td></tr>
        <tr><th>Mata Kuliah</th><td colspan="3">{{ $courseName }}</td></tr>
    </table>

    <h2>1. Arsitektur MVC (Multi Tier)</h2>
    <p>Aplikasi menggunakan arsitektur <strong>Multi Tier</strong> dengan pemisahan Presentation, Application/Service, Domain/Model, dan Database. Laravel berperan sebagai application tier; Blade sebagai presentation tier; Eloquent &amp; service classes sebagai domain/application tier; MySQL sebagai database tier.</p>
    <pre>
[Presentation]  Blade + Vite + Leaflet
      |
[Application]   Controller -> FormRequest -> Service -> Job/Queue
      |
[Domain]        Model + Enum + Policy/Middleware (role, permission)
      |
[Data]          MySQL (transaksi, stok, settings, log, scan security)
    </pre>
    <p>Keuntungan: perubahan tampilan tidak mengubah logika bisnis; service dapat dipakai ulang (checkout, pembayaran, stok, security scan); mudah diuji dengan test otomatis.</p>

    <h2>2. Error Log dan Reporting Service</h2>
    <p>Reporting dibangun dari <code>AuditLog</code>, <code>PaymentWebhookLog</code>, <code>CustomerNotification</code>, dan <code>SystemErrorLog</code>. Admin/Owner memiliki halaman Jejak Audit dan laporan security scan. Email notifikasi dikirim sinkron agar tidak bergantung queue worker pada shared hosting.</p>
    <table>
        <tr><th>Sumber</th><th>Fungsi</th></tr>
        <tr><td>AuditLog</td><td>Mencatat aksi sensitif Owner/Admin (settings, permission, produk, scan).</td></tr>
        <tr><td>PaymentWebhookLog</td><td>Mencatat webhook Midtrans/Biteship, termasuk kegagalan verifikasi.</td></tr>
        <tr><td>SystemErrorLog</td><td>Mencatat perubahan status pembayaran &amp; error level database melalui trigger.</td></tr>
        <tr><td>SecurityScanLog</td><td>Terminal-style activity log untuk modul Bug Hunter.</td></tr>
    </table>

    <h2>3. Database Level Error Log (Trigger)</h2>
    <p>Database memiliki trigger MySQL yang menulis ke tabel <code>system_error_logs</code> secara otomatis:</p>
    <ul>
        <li><code>trg_sales_payment_status_log</code>: aktif setelah <code>sales.payment_status</code> berubah.</li>
        <li><code>trg_webhook_failed_log</code>: aktif saat baris <code>payment_webhook_logs</code> berstatus <code>failed</code>.</li>
    </ul>
    <pre>
CREATE TRIGGER trg_sales_payment_status_log
AFTER UPDATE ON sales FOR EACH ROW
INSERT INTO system_error_logs (...)
SELECT 'info', 'sales.payment_status', ..., NOW(), NOW()
WHERE NEW.payment_status &lt;&gt; OLD.payment_status;
    </pre>
    <p>Contoh catatan terakhir (tanpa data pribadi):</p>
    @forelse ($errorLogs as $log)
        <p><strong>{{ $log->source }}</strong> — {{ $log->level }} — {{ $log->message }}</p>
    @empty
        <p class="muted">Belum ada catatan trigger.</p>
    @endforelse

    <h2>4. System Documentation</h2>

    <h3>App Flow (Checkout)</h3>
    <pre>
Login -> Cart -> Checkout (alamat, kurir, voucher) -> Sale + SaleItem
     -> PaymentTransaction -> Bayar (Manual/QRIS) -> Verifikasi -> Pengiriman
     -> Tracking (scan/peta) -> Selesai
    </pre>

    <h3>App Feature</h3>
    <table>
        <tr><th>Modul</th><th>Fitur</th></tr>
        <tr><td>Storefront</td><td>Katalog, produk, galeri warna, cart per user, checkout, voucher, promo coret.</td></tr>
        <tr><td>Transaksi</td><td>Invoice unik, stok varian terkunci, idempotensi, restock saat gagal/expired.</td></tr>
        <tr><td>Pembayaran</td><td>Transfer BCA terverifikasi admin, QRIS/e-wallet/VA siap API Midtrans.</td></tr>
        <tr><td>Pengiriman</td><td>Grab/JNE/SiCepat, ongkir maksimal, tracking scan, peta Leaflet/OSM.</td></tr>
        <tr><td>Keamanan</td><td>Security Audit &amp; Bug Hunter, role/permission, audit log.</td></tr>
    </table>

    <h3>Use Case Diagram (tekstual)</h3>
    <pre>
[Buyer]    -> Lihat katalog, Cart, Checkout, Bayar, Lacak, Notifikasi
[Owner]    -> Kelola produk, promo, metode bayar, pengaturan, laporan, security
[Admin]    -> Verifikasi bayar, input resi, pesanan, sesuai permission
[System]   -> Hitung stok, ongkir, promo, kirim notifikasi, scan security
    </pre>

    <h3>Class Diagram (ringkas)</h3>
    <pre>
User 1--* Sale 1--* SaleItem *--1 Product
Sale 1--* PaymentTransaction *--1 PaymentChannel
Sale 1--* Shipment 1--* ShipmentTrackingEvent
Product 1--* ProductVariant / ProductColor / Media
SecurityScanTarget 1--* SecurityScan 1--* SecurityScanFinding
    </pre>

    <h3>User Role &amp; Authorization</h3>
    <table>
        <tr><th>Role</th><th>Akses</th></tr>
        <tr><td>Customer</td><td>Hanya pesanan &amp; data milik sendiri (dicek user_id di server).</td></tr>
        <tr><td>Admin</td><td>Pesanan, pembayaran, pengiriman, produk, promo sesuai permission DB.</td></tr>
        <tr><td>Owner</td><td>Akses penuh &amp; bypass permission; termasuk user, settings, security audit.</td></tr>
    </table>
    <p>Authorization dijaga middleware <code>role:</code> dan <code>permission:</code> di sisi server, bukan hanya menyembunyikan tombol. Default deny bila permission belum diberikan.</p>

    <h2>5. Skalabilitas Aplikasi</h2>
    <ul>
        <li><strong>Database</strong>: lock transaksi + unique constraint mencegah overselling &amp; duplikat invoice saat banyak checkout bersamaan.</li>
        <li><strong>Queue</strong>: security scan &amp; sinkronisasi pembayaran/pengiriman di antrean agar request web pengguna tetap responsif.</li>
        <li><strong>Cache</strong>: geocoding Nominatim 24 jam &amp; routing OSRM 6 jam; cache konfigurasi produksi.</li>
        <li><strong>Modular</strong>: service &amp; check classes terpisah sehingga fitur baru bisa ditambah tanpa mengubah core.</li>
        <li><strong>Deploy</strong>: shared hosting kubatakan dengan PHP 8.4+, cron 5 menit, storage link, dan backup database harian.</li>
        <li><strong>Keamanan</strong>: rate limit, verifikasi target scan, audit log, dan redaction data sensitif.</li>
    </ul>

    <p class="muted" style="margin-top:20px;">Catatan privasi: dokumen ini tidak menampilkan password, token, API key, email asli, nomor telepon, atau isi file .env.</p>
</body>
</html>
