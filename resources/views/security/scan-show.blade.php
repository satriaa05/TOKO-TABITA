@extends('layouts.security')

@section('title', 'Scan #'.$scan->id)

@section('content')
    @push('scripts')
    <script>
        (function () {
            const terminal = document.getElementById('sec-terminal');
            const progress = document.getElementById('sec-progress');
            const status = document.getElementById('sec-status');
            const endpoint = '{{ route('security.scans.logs', $scan) }}';
            let previous = status ? status.dataset.status : '';

            function render(data) {
                if (terminal) {
                    terminal.textContent = data.logs.map((l) => '[' + l.time + '] [' + l.level.toUpperCase() + '] ' + l.message).join('\n');
                    terminal.scrollTop = terminal.scrollHeight;
                }
                if (progress) progress.style.width = data.progress + '%';
                if (status) status.textContent = data.status.toUpperCase();

                if (data.status !== previous && ['completed', 'stopped', 'failed'].includes(data.status)) {
                    window.location.reload();
                }
                previous = data.status;
            }

            async function poll() {
                try {
                    const response = await fetch(endpoint, { headers: { 'Accept': 'application/json' } });
                    if (response.ok) render(await response.json());
                } catch (e) {}
            }

            poll();
            setInterval(poll, 1500);
        })();
    </script>
    @endpush

    <a href="{{ route('security.dashboard') }}" class="sec-muted small text-decoration-none"><i class="bi bi-arrow-left" aria-hidden="true"></i> Dashboard</a>
    <div class="d-flex flex-wrap justify-content-between align-items-end gap-2 mb-3">
        <div>
            <h1 class="h3 mt-2 mb-1" style="color:#e8f6ee;">Scan #{{ $scan->id }}</h1>
            <p class="sec-muted small mb-0">{{ $scan->target->url }} · {{ strtoupper($scan->type) }} · {{ $scan->created_at->format('d M Y H:i') }}</p>
        </div>
        <div class="d-flex flex-wrap gap-2">
            @if (in_array($scan->status, [\App\Enums\SecurityScanStatus::Queued, \App\Enums\SecurityScanStatus::Running], true))
                <form method="POST" action="{{ route('security.scans.stop', $scan) }}">
                    @csrf
                    <button class="sec-btn sec-btn-outline" type="submit"><i class="bi bi-stop-fill" aria-hidden="true"></i> Stop</button>
                </form>
            @endif
            @if ($scan->status === \App\Enums\SecurityScanStatus::Completed)
                <form method="POST" action="{{ route('security.scans.retest', $scan) }}">
                    @csrf
                    <button class="sec-btn sec-btn-outline" type="submit"><i class="bi bi-arrow-repeat" aria-hidden="true"></i> Retest</button>
                </form>
                <a href="{{ route('security.scans.report', $scan) }}" class="sec-btn"><i class="bi bi-file-earmark-pdf" aria-hidden="true"></i> Download PDF</a>
            @endif
        </div>
    </div>

    <div class="row g-3 mb-3">
        <div class="col-12 col-lg-8">
            <div class="sec-card">
                <div class="sec-card-header d-flex justify-content-between">
                    <span>scan activity // terminal</span>
                    <span id="sec-status" data-status="{{ $scan->status->value }}">{{ strtoupper($scan->status->value) }}</span>
                </div>
                <div class="sec-card-body">
                    <div class="progress mb-3" style="height:6px;background:#10273a;">
                        <div id="sec-progress" class="progress-bar" style="width:{{ (int) $scan->progress }}%;background:#35e07f;"></div>
                    </div>
                    <pre id="sec-terminal" class="sec-terminal mb-0">@foreach ($scan->logs as $log)[{{ $log->created_at->format('H:i:s') }}] [{{ strtoupper($log->level) }}] {{ $log->message }}
@endforeach</pre>
                </div>
            </div>
        </div>

        <div class="col-12 col-lg-4">
            <div class="sec-card h-100">
                <div class="sec-card-header">HASIL</div>
                <div class="sec-card-body">
                    <div class="d-flex justify-content-between small"><span class="sec-muted">Security Score</span><strong class="text-light">{{ $scan->score ?? '—' }}</strong></div>
                    <div class="d-flex justify-content-between small mt-2"><span class="sec-muted">Total temuan</span><strong class="text-light">{{ $findings->count() }}</strong></div>
                    <div class="d-flex justify-content-between small mt-2"><span class="sec-muted">Pengujian</span><strong class="text-light">{{ $scan->summary['tests'] ?? 0 }}</strong></div>
                    @if ($scan->error_message)
                        <div class="sec-alert sec-alert-error mt-3">{{ $scan->error_message }}</div>
                    @endif
                </div>
            </div>
        </div>
    </div>

    <div class="sec-card">
        <div class="sec-card-header">TEMUAN VULNERABILITAS</div>
        <div class="table-responsive">
            <table class="sec-table">
                <thead><tr><th>Risk</th><th>Vulnerability</th><th>Endpoint</th><th>Status</th><th>OWASP</th></tr></thead>
                <tbody>
                    @forelse ($findings as $finding)
                        <tr>
                            <td><span class="sec-badge sec-{{ $finding->severity->value }}">{{ $finding->severity->label() }}</span></td>
                            <td>
                                <details>
                                    <summary class="text-light" style="cursor:pointer;">{{ $finding->name }}</summary>
                                    <div class="sec-muted small mt-2" style="max-width:520px;">
                                        <p><strong>Deskripsi:</strong> {{ $finding->description }}</p>
                                        <p><strong>Dampak:</strong> {{ $finding->impact }}</p>
                                        <p><strong>Rekomendasi:</strong> {{ $finding->recommendation }}</p>
                                        <p><strong>Bukti aman:</strong> <code>{{ json_encode($finding->evidence ?? []) }}</code></p>
                                        <form method="POST" action="{{ route('security.findings.status', $finding) }}" class="d-flex gap-2 align-items-center mt-2">
                                            @csrf
                                            <select name="status" class="sec-input" style="width:auto;">
                                                @foreach (\App\Enums\SecurityFindingStatus::cases() as $option)
                                                    <option value="{{ $option->value }}" @selected($finding->status === $option)>{{ $option->label() }}</option>
                                                @endforeach
                                            </select>
                                            <button class="sec-btn sec-btn-outline" type="submit">Update</button>
                                        </form>
                                    </div>
                                </details>
                            </td>
                            <td class="sec-muted"><code>{{ $finding->endpoint }}</code></td>
                            <td>{{ $finding->status->label() }}</td>
                            <td class="sec-muted small">{{ $finding->owasp }}</td>
                        </tr>
                    @empty
                        <tr><td colspan="5" class="sec-muted text-center py-4">Tidak ada temuan.</td></tr>
                    @endforelse
                </tbody>
            </table>
        </div>
    </div>
@endsection
