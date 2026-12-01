<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>@yield('title', 'Security Audit') · Tabita Modiste</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    @stack('styles')
    <style>
        .sec-shell { min-height: 100vh; background: #050b12; color: #d7e4dd; font-family: "Segoe UI", system-ui, sans-serif; }
        .sec-sidebar { width: 240px; background: #07121c; border-right: 1px solid #143047; min-height: 100vh; position: fixed; top: 0; left: 0; padding: 20px 16px; z-index: 20; }
        .sec-main { margin-left: 240px; padding: 24px; }
        .sec-brand { color: #35e07f; font-weight: 800; letter-spacing: .12em; font-size: .95rem; }
        .sec-nav a { display: flex; align-items: center; gap: 9px; color: #9fb3c8; text-decoration: none; padding: 10px 12px; border-radius: 8px; font-size: .86rem; margin-bottom: 4px; }
        .sec-nav a:hover, .sec-nav a.active { background: #0d2233; color: #35e07f; }
        .sec-nav .sec-label { color: #48647d; font-size: .66rem; letter-spacing: .16em; text-transform: uppercase; margin: 18px 0 8px 12px; }
        .sec-card { background: #0a1825; border: 1px solid #143047; border-radius: 12px; }
        .sec-card-header { padding: 12px 16px; border-bottom: 1px solid #143047; font-size: .82rem; color: #8fd9b2; letter-spacing: .04em; }
        .sec-card-body { padding: 16px; }
        .sec-kpi { font-family: "SFMono-Regular", Consolas, monospace; font-size: 1.9rem; color: #35e07f; }
        .sec-muted { color: #7892a8; }
        .sec-terminal { background: #030a10; border: 1px solid #143047; color: #7ef2a8; font-family: Consolas, monospace; font-size: .76rem; line-height: 1.6; height: 280px; overflow: auto; padding: 12px; white-space: pre-wrap; }
        .sec-badge { border-radius: 999px; padding: 2px 9px; font-size: .69rem; font-weight: 700; }
        .sec-crit { background: #46121e; color: #ff8395; }
        .sec-high { background: #4a1c10; color: #ffab73; }
        .sec-med { background: #4a3a10; color: #f5d76e; }
        .sec-low { background: #12324a; color: #7fc8ff; }
        .sec-ok { background: #103c2a; color: #5ff0a0; }
        .sec-table { width: 100%; font-size: .82rem; }
        .sec-table th { color: #6e8aa3; font-weight: 600; border-bottom: 1px solid #143047; padding: 10px; text-align: left; }
        .sec-table td { border-bottom: 1px solid #10273a; padding: 10px; vertical-align: middle; }
        .sec-btn { border: 0; border-radius: 7px; padding: 7px 13px; font-size: .78rem; background: #35e07f; color: #04150d; font-weight: 700; text-decoration: none; }
        .sec-btn-outline { background: transparent; border: 1px solid #24506e; color: #9fd8bb; }
        .sec-input { background: #07131e; border: 1px solid #1b3a54; color: #d7e4dd; border-radius: 7px; padding: 8px 10px; font-size: .84rem; width: 100%; }
        .sec-alert { border-radius: 8px; padding: 10px 13px; font-size: .82rem; margin-bottom: 14px; background: #0d2c20; color: #8ff0b8; border: 1px solid #1d573e; }
        .sec-alert-error { background: #33131b; color: #ff9cad; border-color: #6d2333; }
        @media (max-width: 900px) {
            .sec-sidebar { position: static; width: 100%; min-height: auto; }
            .sec-main { margin-left: 0; padding: 16px; }
        }
    </style>
</head>
<body class="sec-shell">
    <aside class="sec-sidebar">
        <div class="sec-brand mb-4"><i class="bi bi-shield-lock" aria-hidden="true"></i> SECURITY OPS</div>
        <nav class="sec-nav">
            <div class="sec-label">Modul</div>
            <a href="{{ route('security.dashboard') }}" class="{{ request()->routeIs('security.dashboard') ? 'active' : '' }}">
                <i class="bi bi-speedometer2" aria-hidden="true"></i> Dashboard
            </a>
            <a href="{{ route('security.targets') }}" class="{{ request()->routeIs('security.targets*') ? 'active' : '' }}">
                <i class="bi bi-bullseye" aria-hidden="true"></i> Target & Scan
            </a>
            <div class="sec-label">Referensi</div>
            <a href="https://owasp.org/www-project-top-ten/" target="_blank" rel="noopener noreferrer">
                <i class="bi bi-book" aria-hidden="true"></i> OWASP Top 10
            </a>
            <div class="sec-label">Kembali</div>
            <a href="{{ route('dashboard') }}"><i class="bi bi-arrow-left" aria-hidden="true"></i> Dashboard Utama</a>
        </nav>
    </aside>

    <main class="sec-main">
        @if (session('success'))
            <div class="sec-alert">{{ session('success') }}</div>
        @endif
        @if (session('error'))
            <div class="sec-alert sec-alert-error">{{ session('error') }}</div>
        @endif

        @yield('content')
    </main>

    @stack('scripts')
</body>
</html>
