<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Security Report #{{ $scan->id }}</title>
    <style>
        body { font-family: DejaVu Sans, Arial, sans-serif; font-size: 10px; color: #222; }
        h1 { font-size: 20px; margin: 0 0 4px; }
        h2 { font-size: 13px; border-bottom: 1px solid #999; padding-bottom: 4px; margin-top: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 8px; }
        th, td { border: 1px solid #bbb; padding: 5px; text-align: left; vertical-align: top; }
        th { background: #eee; }
        .muted { color: #666; }
        .score { font-size: 28px; font-weight: bold; color: #16794a; }
        .box { border: 1px solid #bbb; padding: 8px; margin-top: 8px; }
        code { font-family: DejaVu Sans Mono, monospace; font-size: 9px; }
    </style>
</head>
<body>
    <h1>Web Security Audit Report</h1>
    <div class="muted">Tabita Modiste · Generated {{ now()->format('d F Y H:i') }} WIB</div>

    <h2>Informasi Target</h2>
    <table>
        <tr><th>Scan ID</th><td>#{{ $scan->id }}</td><th>Target</th><td>{{ $scan->target->url }}</td></tr>
        <tr><th>Tanggal</th><td>{{ $scan->created_at->format('d F Y H:i') }}</td><th>Jenis</th><td>{{ strtoupper($scan->type) }}</td></tr>
        <tr><th>Status</th><td>{{ $scan->status->label() }}</td><th>Oleh</th><td>{{ $scan->user->name }}</td></tr>
    </table>

    <h2>Security Score</h2>
    <div class="box"><span class="score">{{ $scan->score ?? '-' }}</span> / 100</div>
    <table>
        <tr>
            <th>Critical</th><th>High</th><th>Medium</th><th>Low</th><th>Total</th><th>Pengujian</th>
        </tr>
        <tr>
            @foreach (\App\Enums\SecuritySeverity::ordered() as $severity)
                <td>{{ $scan->summary['counts'][$severity->value] ?? 0 }}</td>
            @endforeach
            <td>{{ $scan->summary['total'] ?? $findings->count() }}</td>
            <td>{{ $scan->summary['tests'] ?? 0 }}</td>
        </tr>
    </table>

    <h2>Daftar Vulnerabilities</h2>
    @if ($findings->isEmpty())
        <p>Tidak ada temuan dari pengujian yang dijalankan.</p>
    @else
        <table>
            <thead>
                <tr><th>Risk</th><th>Vulnerability</th><th>Endpoint</th><th>OWASP</th><th>Status</th></tr>
            </thead>
            <tbody>
                @foreach ($findings as $finding)
                    <tr>
                        <td>{{ strtoupper($finding->severity->value) }}</td>
                        <td>{{ $finding->name }}</td>
                        <td><code>{{ $finding->endpoint }}</code></td>
                        <td>{{ $finding->owasp }}</td>
                        <td>{{ $finding->status->label() }}</td>
                    </tr>
                @endforeach
            </tbody>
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

    <h2>Retesting</h2>
    @if ($scan->parent_scan_id)
        <p>Scan ini adalah retest dari scan #{{ $scan->parent_scan_id }}. Status temuan sebelumnya diperbarui otomatis berdasarkan hasil ulang.</p>
    @else
        <p>Gunakan tombol Retest di dashboard setelah perbaikan diterapkan untuk memverifikasi ulang temuan.</p>
    @endif

    <h2>Referensi</h2>
    <p>OWASP Top 10 2021 dan OWASP Web Security Testing Guide (WSTG). Semua pengujian bersifat non-destruktif dan hanya dijalankan pada target terverifikasi.</p>

    <div class="muted" style="margin-top:24px;">
        Catatan privasi: laporan ini tidak memuat password, token, API key, email, nomor telepon, maupun data pribadi lainnya.
    </div>
</body>
</html>
