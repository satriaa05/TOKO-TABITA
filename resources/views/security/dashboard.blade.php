@extends('layouts.security')

@section('title', 'Security Dashboard')

@section('content')
    <div class="d-flex flex-wrap justify-content-between align-items-end gap-2 mb-4">
        <div>
            <div class="sec-muted small" style="letter-spacing:.16em;">WEB SECURITY AUDIT & BUG HUNTER</div>
            <h1 class="h3 mb-1" style="color:#e8f6ee;">Security Dashboard</h1>
            <p class="sec-muted small mb-0">Pemeriksaan nyata, non-destruktif, hanya untuk target terverifikasi.</p>
        </div>
        <a href="{{ route('security.targets') }}" class="sec-btn">
            <i class="bi bi-plus-lg" aria-hidden="true"></i> Target & Mulai Scan
        </a>
    </div>

    <div class="row g-3 mb-3">
        <div class="col-12 col-md-4">
            <div class="sec-card h-100">
                <div class="sec-card-header">SECURITY SCORE</div>
                <div class="sec-card-body d-flex align-items-center gap-3">
                    <div style="width:104px;height:104px;border-radius:50%;background:conic-gradient(#35e07f {{ (int) ($score ?? 0) }}%, #133047 0);display:grid;place-items:center;">
                        <div style="width:84px;height:84px;border-radius:50%;background:#07121c;display:grid;place-items:center;" class="sec-kpi">
                            {{ $score ?? '—' }}
                        </div>
                    </div>
                    <div>
                        <div class="fw-semibold">Skor terakhir</div>
                        <div class="sec-muted small">{{ $latestScan ? 'Scan #'.$latestScan->id.' · '.$latestScan->created_at->format('d M Y H:i') : 'Belum ada scan selesai' }}</div>
                        <div class="small mt-2">
                            Status:
                            @if ($score === null)
                                <span class="sec-badge sec-low">BELUM DIPERIKSA</span>
                            @elseif ($score >= 85)
                                <span class="sec-badge sec-ok">BAIK</span>
                            @elseif ($score >= 65)
                                <span class="sec-badge sec-med">PERLU PERHATIAN</span>
                            @else
                                <span class="sec-badge sec-crit">RISIKO TINGGI</span>
                            @endif
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-12 col-md-8">
            <div class="sec-card h-100">
                <div class="sec-card-header">RINGKASAN TEMUAN</div>
                <div class="sec-card-body">
                    <div class="row g-2 text-center">
                        <div class="col-6 col-md-3"><div class="sec-kpi" style="color:#ff8395;">{{ $counts['critical'] ?? 0 }}</div><div class="sec-muted small">Critical</div></div>
                        <div class="col-6 col-md-3"><div class="sec-kpi" style="color:#ffab73;">{{ $counts['high'] ?? 0 }}</div><div class="sec-muted small">High</div></div>
                        <div class="col-6 col-md-3"><div class="sec-kpi" style="color:#f5d76e;">{{ $counts['medium'] ?? 0 }}</div><div class="sec-muted small">Medium</div></div>
                        <div class="col-6 col-md-3"><div class="sec-kpi" style="color:#7fc8ff;">{{ $counts['low'] ?? 0 }}</div><div class="sec-muted small">Low</div></div>
                    </div>
                    <hr style="border-color:#143047;">
                    <div class="d-flex justify-content-between small">
                        <span class="sec-muted">Total vulnerabilities</span>
                        <strong class="text-light">{{ $totalVulnerabilities ?? 0 }}</strong>
                    </div>
                    <div class="d-flex justify-content-between small mt-1">
                        <span class="sec-muted">Total pengujian tercatat</span>
                        <strong class="text-light">{{ $totalTests ?? 0 }}</strong>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-3">
        <div class="col-12 col-lg-7">
            <div class="sec-card h-100">
                <div class="sec-card-header">PERKEMBANGAN SECURITY SCORE</div>
                <div class="sec-card-body">
                    @if ($history->isEmpty())
                        <p class="sec-muted small mb-0">Belum ada riwayat skor. Jalankan scan pertama untuk melihat grafik.</p>
                    @else
                        <div class="d-flex align-items-end gap-2" style="height:150px;">
                            @foreach ($history->reverse() as $item)
                                <div class="text-center flex-fill">
                                    <div class="small text-light mb-1">{{ $item->score }}</div>
                                    <div style="height:{{ max(4, (int) $item->score) }}px;background:linear-gradient(#35e07f,#0e6b45);border-radius:4px 4px 0 0;"></div>
                                    <div class="sec-muted" style="font-size:.62rem;">#{{ $item->id }}</div>
                                </div>
                            @endforeach
                        </div>
                    @endif
                </div>
            </div>
        </div>

        <div class="col-12 col-lg-5">
            <div class="sec-card h-100">
                <div class="sec-card-header">RIWAYAT SCAN</div>
                <div class="table-responsive">
                    <table class="sec-table">
                        <thead><tr><th>ID</th><th>Jenis</th><th>Status</th><th>Waktu</th></tr></thead>
                        <tbody>
                            @forelse ($scans as $scan)
                                <tr>
                                    <td><a href="{{ route('security.scans.show', $scan) }}" class="text-decoration-none" style="color:#35e07f;">#{{ $scan->id }}</a></td>
                                    <td>{{ strtoupper($scan->type) }}</td>
                                    <td><span class="sec-badge {{ $scan->status->badgeClass() }}">{{ $scan->status->label() }}</span></td>
                                    <td class="sec-muted">{{ $scan->created_at->format('d/m H:i') }}</td>
                                </tr>
                            @empty
                                <tr><td colspan="4" class="sec-muted text-center py-4">Belum ada scan.</td></tr>
                            @endforelse
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
@endsection
