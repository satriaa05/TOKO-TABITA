@extends('layouts.store')

@section('title', 'Slide Video IP')

@push('styles')
<style>
    .ip-slide { min-height: 460px; display: none; }
    .ip-slide.active { display: block; }
    .ip-code { font-family: Consolas, monospace; background: #241c18; color: #f6ebe2; border-radius: .6rem; padding: 14px; white-space: pre-wrap; }
    .ip-num { font-family: Georgia, serif; font-size: 4rem; color: var(--blush); }
</style>
@endpush

@section('content')
<section class="container py-4">
    <nav class="st-breadcrumb mb-3">
        <a href="{{ route('csa.public') }}">CSA / UAS</a>
        <span aria-hidden="true">&nbsp;/&nbsp;</span>
        <span>Slide Video IP</span>
    </nav>

    <div class="d-flex flex-wrap justify-content-between align-items-end gap-2 mb-3">
        <div>
            <p class="st-eyebrow mb-1">Tugas IP</p>
            <h1 class="store-section-title mb-1">Video Penjelasan Fitur Web</h1>
            <p class="small text-muted-2 mb-0">{{ $studentName }} · {{ $studentNim }} · Mode read only. Tekan Play lalu screen-record.</p>
        </div>
        <div class="d-flex gap-2">
            <button type="button" class="st-btn" id="ip-play"><i class="bi bi-play-fill" aria-hidden="true"></i> Play Auto</button>
            <button type="button" class="st-btn st-btn-outline" id="ip-next">Next</button>
        </div>
    </div>

    <div class="st-card p-4">
        <div class="ip-slide active" data-index="0">
            <span class="ip-num">01</span>
            <h2 class="st-section">Tabita Modiste</h2>
            <p class="text-muted-2">E-commerce garment dengan checkout aman, pembayaran terverifikasi, pengiriman terlacak, dan dashboard Admin/Owner.</p>
            <div class="ip-code">Teknologi: Laravel · MySQL · Blade/Bootstrap · Leaflet/OSM · Midtrans · Biteship · DomPDF</div>
        </div>

        <div class="ip-slide" data-index="1">
            <span class="ip-num">02</span>
            <h2 class="st-section">Multi-user & Checkout</h2>
            <p>Setiap pelanggan punya keranjang &amp; session terpisah. Invoice unik, stok varian (warna × ukuran) dikunci dengan transaksi database saat checkout.</p>
            <div class="ip-code">Hitam/M 5 · Putih/S 3 · Cream/L 4 → stok diambil per kombinasi, bukan total produk.</div>
        </div>

        <div class="ip-slide" data-index="2">
            <span class="ip-num">03</span>
            <h2 class="st-section">Pembayaran</h2>
            <p>Transfer BCA terverifikasi Admin. QRIS, GoPay, OVO, DANA, ShopeePay, dan VA tampil sebagai “Segera Hadir” lalu aktif otomatis setelah kredensial Midtrans diisi.</p>
            <div class="ip-code">BCA · 7963069288 · RETNO ADWIANTI → status hanya berubah via webhook/Admin, bukan redirect browser.</div>
        </div>

        <div class="ip-slide" data-index="3">
            <span class="ip-num">04</span>
            <h2 class="st-section">Produk, Promo & Galeri</h2>
            <p>Warna sebagai entitas: galeri foto mengikuti warna, swatch + swipe + indikator foto. Promo otomatis berdasarkan tanggal, harga lama dicoret di katalog hingga checkout.</p>
            <div class="ip-code">Owner/Admin bisa CRUD produk, warna, varian, stok, foto, urutan, dan promo.</div>
        </div>

        <div class="ip-slide" data-index="4">
            <span class="ip-num">05</span>
            <h2 class="st-section">Pengiriman & Tracking</h2>
            <p>Grab, JNE, SiCepat dengan Reguler/Instan. Estimasi instan format jam. Peta Leaflet + OpenStreetMap menampilkan asal, tujuan, dan titik scan nyata.</p>
            <div class="ip-code">Tidak ada GPS palsu: scan dari Biteship di-polling tiap 5 menit; peta tidak mengarang pergerakan kurir.</div>
        </div>

        <div class="ip-slide" data-index="5">
            <span class="ip-num">06</span>
            <h2 class="st-section">Admin, Owner & Keamanan</h2>
            <p>Role &amp; permission di sisi server. Pembeli tidak bisa melihat pesanan pembeli lain; Admin tidak otomatis mendapat hak Owner. Jejak Audit mencatat aksi sensitif.</p>
            <div class="ip-code">Security Audit: score, 15 jenis pemeriksaan, evidence aman, PDF, retest, target terverifikasi.</div>
        </div>

        <div class="ip-slide" data-index="6">
            <span class="ip-num">07</span>
            <h2 class="st-section">Arsitektur & Error Log</h2>
            <p>Multi-tier: Presentation → Application/Service → Domain/Model → Database. Trigger MySQL mencatat perubahan status pembayaran &amp; webhook gagal.</p>
            <div class="ip-code">AuditLog · PaymentWebhookLog · SystemErrorLog · SecurityScanLog → laporan Owner/Admin.</div>
        </div>

        <div class="ip-slide" data-index="7">
            <span class="ip-num">08</span>
            <h2 class="st-section">Skalabilitas & Deploy</h2>
            <p>Transaksi + lock mencegah duplikasi saat banyak user bersamaan. Queue untuk scan/sinkron, cache geocoding, seeder idempoten, cron 5 menit di shared hosting.</p>
            <div class="ip-code">Test otomatis: 195 passed / 945 assertions. PDF UAS &amp; export DB tersedia di halaman CSA.</div>
        </div>
    </div>

    <p class="small text-muted-2 mt-3 mb-0">Naskah narasi lengkap: <code>docs/IP-VIDEO-SCRIPT.md</code>. Untuk merekam: buka halaman ini, tekan F11, klik Play Auto, lalu gunakan screen recorder.</p>
</section>
@endsection

@push('scripts')
<script>
(function () {
    const slides = Array.from(document.querySelectorAll('.ip-slide'));
    const next = document.getElementById('ip-next');
    const play = document.getElementById('ip-play');
    let current = 0;
    let timer = null;

    function show(index) {
        current = (index + slides.length) % slides.length;
        slides.forEach((s, i) => s.classList.toggle('active', i === current));
    }

    function stop() {
        if (timer) clearInterval(timer);
        timer = null;
        if (play) play.innerHTML = '<i class="bi bi-play-fill"></i> Play Auto';
    }

    if (next) next.addEventListener('click', function () { stop(); show(current + 1); });
    if (play) play.addEventListener('click', function () {
        if (timer) { stop(); return; }
        play.innerHTML = '<i class="bi bi-pause-fill"></i> Pause';
        timer = setInterval(function () { show(current + 1); }, 7000);
    });
})();
</script>
@endpush
