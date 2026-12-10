@extends('layouts.store')

@section('title', 'Laporan CSA / UAS')

@section('content')
    <section class="container py-4 py-lg-5">
        <nav class="st-breadcrumb mb-3" aria-label="Jejak navigasi">
            <a href="{{ route('home') }}">Home</a>
            <span aria-hidden="true">&nbsp;/&nbsp;</span>
            <span aria-current="page">CSA / UAS</span>
        </nav>

        <div class="d-flex flex-wrap justify-content-between align-items-end gap-2 mb-4">
            <div>
                <p class="st-eyebrow mb-1">Tugas Akhir Semester</p>
                <h1 class="store-section-title mb-1">Laporan CSA — Tabita Modiste</h1>
                <p class="small text-muted-2 mb-0">Akses publik bersifat <strong>read only</strong>. Tidak ada form atau aksi tulis di halaman ini.</p>
            </div>
            <div class="d-flex flex-wrap gap-2">
                <a href="{{ route('csa.report') }}" class="st-btn">
                    <i class="bi bi-file-earmark-pdf" aria-hidden="true"></i> Download PDF UAS
                </a>
                <a href="{{ route('csa.penetration-report') }}" class="st-btn st-btn-outline">
                    <i class="bi bi-shield-check" aria-hidden="true"></i> PDF Penetration Test
                </a>
                <a href="{{ route('csa.video') }}" class="st-btn st-btn-outline">
                    <i class="bi bi-play-btn" aria-hidden="true"></i> Slide Video IP
                </a>
            </div>
        </div>

        <div class="card st-card mb-4">
            <div class="card-body">
                <div class="row g-3">
                    <div class="col-12 col-md-4"><span class="small text-muted-2 d-block">Nama</span><strong>{{ $studentName }}</strong></div>
                    <div class="col-12 col-md-4"><span class="small text-muted-2 d-block">NIM</span><strong class="font-money">{{ $studentNim }}</strong></div>
                    <div class="col-12 col-md-4"><span class="small text-muted-2 d-block">Mata Kuliah</span><strong>{{ $courseName }}</strong></div>
                </div>
            </div>
        </div>

        <div class="row g-4">
            <div class="col-12 col-lg-7">
                <h2 class="h5 mb-3">Cakupan UAS (1 File PDF)</h2>
                <div class="list-group">
                    @foreach ([
                        ['1', 'Arsitektur MVC (Multi Tier)', 'Presentation → Application/Service → Domain/Model → Database.'],
                        ['2', 'Error Log & Reporting Service', 'AuditLog, PaymentWebhookLog, dan notifikasi ke Owner/Admin.'],
                        ['3', 'Database Level Error Log (Trigger)', 'Trigger MySQL mencatat perubahan status & webhook gagal ke system_error_logs.'],
                        ['4', 'System Documentation', 'App Flow, App Feature, Use Case, Class Diagram, User Role, Authorization.'],
                        ['5', 'Skalabilitas Aplikasi', 'Queue, cache, lock transaksi, seeder idempoten, deploy shared hosting.'],
                    ] as [$no, $title, $desc])
                        <div class="list-group-item">
                            <div class="fw-semibold">{{ $no }}. {{ $title }}</div>
                            <div class="small text-muted-2">{{ $desc }}</div>
                        </div>
                    @endforeach
                </div>

                <h2 class="h5 mt-4 mb-3">Fitur Utama Web</h2>
                <ul class="list-unstyled d-flex flex-column gap-2 mb-0">
                    @foreach ($features as $feature)
                        <li><i class="bi bi-check-circle st-feature-icon" aria-hidden="true"></i> {{ $feature }}</li>
                    @endforeach
                </ul>
            </div>

            <div class="col-12 col-lg-5">
                <div class="st-card p-3 mb-3">
                    <h2 class="h6 mb-3">Contoh Error Log Database</h2>
                    @forelse ($errorLogs as $log)
                        <div class="small border-bottom py-2">
                            <span class="badge text-bg-secondary">{{ $log->level }}</span>
                            <strong>{{ $log->source }}</strong><br>
                            <span class="text-muted-2">{{ $log->message }}</span>
                        </div>
                    @empty
                        <p class="small text-muted-2 mb-0">Belum ada error log tercatat.</p>
                    @endforelse>
                </div>

                <div class="st-card p-3">
                    <h2 class="h6 mb-2">Kumpulan Tugas</h2>
                    <ol class="small mb-0">
                        <li>Code: upload folder project / repository ke Drive.</li>
                        <li>Database export: <code>tabita-modiste-csa-db.sql</code> (Owner → Pengaturan).</li>
                        <li>UAS CSA (5 poin): <code>HASIL-UAS/UAS-CSA.pdf</code>.</li>
                        <li>UAS IP (point 3): <code>HASIL-UAS/UAS-IP-Penetration-Test.pdf</code>.</li>
                        <li>Database: <code>HASIL-UAS/database-export.sql</code>.</li>
                        <li>Video IP: gunakan slide di halaman ini lalu screen-record.</li>
                        <li>Kumpulkan link Drive di Cyber.</li>
                    </ol>
                </div>
            </div>
        </div>
    </section>
@endsection
