<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Penetration Testing & Hasil Perbaikan</title>
    <style>
        body { font-family: DejaVu Sans, Arial, sans-serif; font-size: 9px; color: #222; line-height: 1.45; }
        h1 { font-size: 18px; margin-bottom: 2px; }
        h2 { font-size: 12px; border-bottom: 1px solid #999; padding-bottom: 3px; margin-top: 16px; }
        h3 { font-size: 10px; margin-bottom: 3px; }
        table { width: 100%; border-collapse: collapse; margin-top: 6px; }
        th, td { border: 1px solid #bbb; padding: 4px; text-align: left; vertical-align: top; }
        th { background: #eee; }
        code { font-family: DejaVu Sans Mono, monospace; font-size: 8px; }
        .muted { color: #666; }
        .box { border: 1px solid #bbb; padding: 7px; margin-top: 6px; }
    </style>
</head>
<body>
    <h1>Laporan Penetration Testing &amp; Hasil Perbaikan</h1>
    <div class="muted">{{ $courseName }} · {{ $studentName }} · NIM {{ $studentNim }} · Generated {{ now()->format('d F Y H:i') }} WIB</div>
    <div class="muted">Referensi: OWASP Top 10 2021 &amp; OWASP Web Security Testing Guide (WSTG). Metode aman, non-destruktif, tanpa brute force/DoS.</div>

    @if ($scan === null)
        <div class="box">Belum ada security scan selesai. Laporan ini akan terisi otomatis setelah scan dijalankan pada modul Security Audit.</div>
    @else
        <h2>Informasi Pengujian</h2>
        <table>
            <tr><th>Target</th><td>{{ $scan->target->url }}</td><th>Scan ID</th><td>#{{ $scan->id }}</td></tr>
            <tr><th>Tanggal</th><td>{{ $scan->created_at->format('d F Y H:i') }}</td><th>Jenis</th><td>{{ strtoupper($scan->type) }}</td></tr>
            <tr><th>Security Score</th><td>{{ $scan->score }}/100</td><th>Status</th><td>{{ $scan->status->label() }}</td></tr>
        </table>

        <h2>Ringkasan Temuan</h2>
        <table>
            <tr><th>Critical</th><th>High</th><th>Medium</th><th>Low</th><th>Info</th><th>Total</th></tr>
            <tr>
                @foreach (\App\Enums\SecuritySeverity::ordered() as $severity)
                    <td>{{ $scan->findings()->where('severity', $severity->value)->count() }}</td>
                @endforeach
                <td>{{ $findings->count() }}</td>
            </tr>
        </table>

        <h2>Metodologi Pengujian</h2>
        <table>
            <tr><th>Kategori</th><th>Pemeriksaan</th></tr>
            <tr><td>Reconnaissance</td><td>Teknologi, header HTTP, halaman publik.</td></tr>
            <tr><td>Web Application</td><td>Input reflection, XSS/SQLi jinak, authorization, session, API.</td></tr>
            <tr><td>Database Security</td><td>Konfigurasi DB &amp; deteksi dump terekspos tanpa mengambil data.</td></tr>
            <tr><td>Security Configuration</td><td>HTTPS, security headers, CORS, debug, file sensitif, directory listing.</td></tr>
            <tr><td>Laravel Specific</td><td>Middleware, CSRF, role, mass assignment, hashing, APP_DEBUG, storage.</td></tr>
        </table>

        <h2>Hasil Penetration Test</h2>
        @if ($findings->isEmpty())
            <div class="box">Tidak ada temuan pada scan terakhir.</div>
        @else
            <table>
                <tr><th>Risk</th><th>Vulnerability</th><th>Endpoint</th><th>OWASP</th><th>Status</th></tr>
                @foreach ($findings as $finding)
                    <tr>
                        <td>{{ strtoupper($finding->severity->value) }}</td>
                        <td>{{ $finding->name }}</td>
                        <td><code>{{ $finding->endpoint }}</code></td>
                        <td>{{ $finding->owasp }}</td>
                        <td>{{ $finding->status->label() }}</td>
                    </tr>
                @endforeach
            </table>

            @foreach ($findings as $finding)
                <div class="box">
                    <strong>{{ $finding->name }}</strong> · {{ strtoupper($finding->severity->value) }}<br>
                    <strong>Endpoint:</strong> <code>{{ $finding->endpoint }}</code><br>
                    <strong>Penjelasan:</strong> {{ $finding->description }}<br>
                    <strong>Dampak:</strong> {{ $finding->impact }}<br>
                    <strong>Rekomendasi:</strong> {{ $finding->recommendation }}<br>
                    <strong>Bukti aman:</strong> <code>{{ json_encode($finding->evidence ?? []) }}</code>
                </div>
            @endforeach
        @endif

        <h2>Hasil Perbaikan &amp; Retest</h2>
        @if ($previous === null)
            <div class="box">
                Scan terakhir bukan retest. Gunakan tombol <strong>Retest</strong> pada modul Security Audit setelah perbaikan diterapkan.
                Status perbaikan akan otomatis berubah menjadi <strong>Fixed</strong> bila temuan tidak muncul lagi, atau <strong>Retest</strong> bila masih ada.
            </div>
        @else
            <table>
                <tr><th>Temuan Sebelumnya</th><th>Risk</th><th>Status Sekarang</th><th>Hasil Retest</th></tr>
                @foreach ($previousFindings as $old)
                    @php
                        $still = $findings->first(fn ($f) => $f->code === $old->code);
                    @endphp
                    <tr>
                        <td>{{ $old->name }}</td>
                        <td>{{ strtoupper($old->severity->value) }}</td>
                        <td>{{ $old->fresh()?->status->label() }}</td>
                        <td>{{ $still ? 'MASIH DITEMUKAN' : 'TIDAK DITEMUKAN → FIXED' }}</td>
                    </tr>
                @endforeach
            </table>
            <p>Scan retest: #{{ $scan->id }} · parent scan #{{ $previous->id }} · skor {{ $previous->score ?? '-' }} → {{ $scan->score }}.</p>
        @endif

        <h2>Perkembangan Skor</h2>
        <table>
            <tr><th>Scan</th><th>Jenis</th><th>Skor</th><th>Waktu</th></tr>
            @foreach ($history as $item)
                <tr>
                    <td>#{{ $item->id }}</td>
                    <td>{{ strtoupper($item->type) }}</td>
                    <td>{{ $item->score }}</td>
                    <td>{{ $item->created_at->format('d/m/Y H:i') }}</td>
                </tr>
            @endforeach
        </table>

        <h2>Kesimpulan</h2>
        <p>Semua temuan di atas berasal dari pemeriksaan nyata terhadap target terverifikasi. Status perbaikan mengikuti hasil retest otomatis, bukan klaim manual. Laporan ini tidak memuat password, token, API key, email asli, nomor telepon, maupun isi file .env.</p>
    @endif
</body>
</html>
