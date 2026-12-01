@extends('layouts.security')

@section('title', 'Target & Scan')

@section('content')
    <h1 class="h3 mb-1" style="color:#e8f6ee;">Target Pengujian</h1>
    <p class="sec-muted small mb-4">Hanya domain milik sendiri / berizin yang boleh dipindai. Verifikasi wajib sebelum scan.</p>

    <div class="row g-3">
        <div class="col-12 col-lg-5">
            <div class="sec-card">
                <div class="sec-card-header">DAFTARKAN TARGET</div>
                <div class="sec-card-body">
                    <form method="POST" action="{{ route('security.targets.store') }}">
                        @csrf
                        <div class="mb-3">
                            <label class="form-label small">Nama Target</label>
                            <input name="name" class="sec-input" value="{{ old('name') }}" placeholder="Tabita Production" required maxlength="150">
                            @error('name')<div class="small text-danger mt-1">{{ $message }}</div>@enderror
                        </div>
                        <div class="mb-3">
                            <label class="form-label small">URL Website</label>
                            <input name="url" class="sec-input" value="{{ old('url') }}" placeholder="https://tokotabita.id" required>
                            @error('url')<div class="small text-danger mt-1">{{ $message }}</div>@enderror
                        </div>
                        <button class="sec-btn" type="submit"><i class="bi bi-plus-lg" aria-hidden="true"></i> Tambah Target</button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-12 col-lg-7">
            <div class="sec-card">
                <div class="sec-card-header">DAFTAR TARGET</div>
                <div class="table-responsive">
                    <table class="sec-table">
                        <thead><tr><th>Target</th><th>Status</th><th>Aksi</th></tr></thead>
                        <tbody>
                            @forelse ($targets as $target)
                                <tr>
                                    <td>
                                        <div class="fw-semibold">{{ $target->name }}</div>
                                        <div class="sec-muted small">{{ $target->url }}</div>
                                    </td>
                                    <td>
                                        @if ($target->isVerified())
                                            <span class="sec-badge sec-ok">TERVERIFIKASI</span>
                                        @else
                                            <span class="sec-badge sec-med">BELUM VERIFIKASI</span>
                                            <div class="sec-muted mt-1" style="font-size:.64rem;">
                                                Letakkan token di <code>{{ $target->host }}/.well-known/tabita-security-verify.txt</code>:<br>
                                                <code>{{ $target->verification_token }}</code>
                                            </div>
                                        @endif
                                    </td>
                                    <td class="text-end">
                                        @unless ($target->isVerified())
                                            <form method="POST" action="{{ route('security.targets.verify', $target) }}" class="d-inline">
                                                @csrf
                                                <button class="sec-btn sec-btn-outline" type="submit">Verifikasi</button>
                                            </form>
                                        @else
                                            <a href="{{ route('security.scans.create', $target) }}" class="sec-btn">Mulai Scan</a>
                                        @endif
                                    </td>
                                </tr>
                            @empty
                                <tr><td colspan="3" class="sec-muted text-center py-4">Belum ada target.</td></tr>
                            @endforelse
                        </tbody>
                    </table>
                </div>
                <div class="sec-card-body">{{ $targets->links() }}</div>
            </div>
        </div>
    </div>
@endsection
