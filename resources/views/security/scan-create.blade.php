@extends('layouts.security')

@section('title', 'Mulai Scan')

@section('content')
    <a href="{{ route('security.targets') }}" class="sec-muted small text-decoration-none"><i class="bi bi-arrow-left" aria-hidden="true"></i> Kembali ke target</a>
    <h1 class="h3 mt-2 mb-1" style="color:#e8f6ee;">Mulai Security Scan</h1>
    <p class="sec-muted small mb-4">Target terverifikasi: <strong class="text-light">{{ $target->url }}</strong></p>

    <div class="sec-card">
        <div class="sec-card-header">PILIH JENIS PENGUJIAN</div>
        <div class="sec-card-body">
            <form method="POST" action="{{ route('security.scans.store', $target) }}">
                @csrf
                <div class="row g-3">
                    @php
                        $types = [
                            ['full', 'Full Audit', 'Semua modul: recon, web, database, konfigurasi, dan Laravel.','bi-shield-check'],
                            ['recon', 'Reconnaissance', 'Identifikasi teknologi, response HTTP, halaman publik, konfigurasi server.','bi-binoculars'],
                            ['web', 'Web Application', 'Validasi input, authorization, authentication, session, API, upload.','bi-window'],
                            ['database', 'Database Security', 'Konfigurasi DB, deteksi error SQL non-destruktif, paparan dump.','bi-database'],
                            ['config', 'Security Configuration', 'HTTPS, security headers, cookie flags, CORS, debug, file terekspos.','bi-sliders'],
                            ['laravel', 'Laravel Specific', 'Middleware, CSRF, role, mass assignment, hashing, APP_DEBUG, storage.','bi-code-slash'],
                        ];
                    @endphp

                    @foreach ($types as [$code, $label, $desc, $icon])
                        <div class="col-12 col-md-6">
                            <label class="d-flex gap-3 p-3 h-100 align-items-start border rounded" style="border-color:#1b3a54;cursor:pointer;">
                                <input type="radio" name="type" value="{{ $code }}" class="mt-1" @checked(old('type', 'full') === $code)>
                                <span>
                                    <span class="d-block fw-semibold"><i class="bi {{ $icon }}" aria-hidden="true"></i> {{ $label }}</span>
                                    <span class="sec-muted small">{{ $desc }}</span>
                                </span>
                            </label>
                        </div>
                    @endforeach
                </div>

                <div class="mt-4 d-flex flex-wrap gap-2 align-items-center">
                    <button type="submit" class="sec-btn"><i class="bi bi-play-fill" aria-hidden="true"></i> Start Scan</button>
                    <span class="sec-muted small">Scan bersifat non-destruktif & dibatasi waktu.</span>
                </div>
            </form>
        </div>
    </div>
@endsection
