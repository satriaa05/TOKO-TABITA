<?php

namespace App\Services\Security\Checks;

use App\Enums\SecuritySeverity;
use App\Models\SecurityScan;
use App\Models\SecurityScanTarget;
use App\Services\Security\Contracts\SecurityCheck;
use App\Services\Security\SecurityScanService;

class WebApplicationCheck implements SecurityCheck
{
    public function code(): string
    {
        return 'web';
    }

    public function name(): string
    {
        return 'Web Application Testing';
    }

    public function run(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner): void
    {
        $this->checkReflectedInput($scan, $target, $scanner);
        $this->checkAccessControl($scan, $target, $scanner);
        $this->checkSessionCookies($scan, $target, $scanner);
        $this->checkApiExposure($scan, $target, $scanner);
    }

    private function checkReflectedInput(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner): void
    {
        $marker = 'tabitasec<probe>';
        $response = $scanner->fetch($target, '/?sec_probe='.urlencode($marker));

        if ($response === null) {
            return;
        }

        $body = $response['body'];

        if (str_contains($body, $marker)) {
            $scanner->finding($scan, [
                'code' => 'POTENTIAL_REFLECTED_XSS',
                'name' => 'Potential Reflected XSS',
                'category' => 'Web Application',
                'severity' => SecuritySeverity::Medium,
                'endpoint' => $target->url.'/?sec_probe={marker}',
                'description' => 'Payload pengujian jinak terpantul apa adanya di halaman tanpa ter-encode. Ini dapat menjadi XSS jika nilai berasal dari input pengguna dan dieksekusi browser.',
                'impact' => 'Penyerang dapat menyisipkan skrip di browser pengunjung jika konfirmasi manual membuktikan eksekusi.',
                'recommendation' => 'Gunakan escaping kontekstual (Blade {{ }} / htmlspecialchars) dan validasi input di server.',
                'evidence' => ['probe' => 'non-destructive reflection marker', 'reflected' => true, 'status' => $response['status']],
                'owasp' => 'OWASP A03:2021 - Injection',
            ]);
        }

        foreach (['SQLSTATE', 'You have an error in your SQL syntax', 'SQLite3::', 'mysql_fetch'] as $signature) {
            if (stripos($body, $signature) !== false) {
                $scanner->finding($scan, [
                    'code' => 'SQL_ERROR_DISCLOSURE',
                    'name' => 'SQL Error Disclosure',
                    'category' => 'Web Application',
                    'severity' => SecuritySeverity::High,
                    'endpoint' => $target->url.'/?sec_probe={marker}',
                    'description' => 'Halaman menampilkan detail error database saat menerima input pengujian jinak.',
                    'impact' => 'Penyerang mendapat struktur query/table yang mempercepat SQL Injection.',
                    'recommendation' => 'Matikan APP_DEBUG di produksi, tangani exception, dan tampilkan pesan umum.',
                    'evidence' => ['signature_detected' => $signature, 'status' => $response['status']],
                    'owasp' => 'OWASP A05:2021 - Security Misconfiguration',
                ]);
                break;
            }
        }
    }

    private function checkAccessControl(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner): void
    {
        foreach (['/admin', '/owner', '/admin/produk'] as $path) {
            $response = $scanner->fetch($target, $path);

            if ($response === null || $response['status'] !== 200) {
                continue;
            }

            $lower = strtolower($response['body']);

            if (str_contains($lower, 'dashboard') || str_contains($lower, 'manajemen produk')) {
                $scanner->finding($scan, [
                    'code' => 'BROKEN_ACCESS_CONTROL',
                    'name' => 'Protected Route Accessible Without Authentication',
                    'category' => 'Authorization',
                    'severity' => SecuritySeverity::Critical,
                    'endpoint' => $target->url.$path,
                    'description' => 'Route yang terlihat seperti area admin/owner mengembalikan HTTP 200 untuk permintaan tanpa login.',
                    'impact' => 'Penyerang dapat mengakses fungsi administratif jika halaman tersebut benar-benar terproteksi.',
                    'recommendation' => 'Terapkan middleware authentication & authorization di sisi server (role/permission), bukan hanya menyembunyikan tombol.',
                    'evidence' => ['status' => $response['status'], 'indicator' => 'dashboard/admin keyword'],
                    'owasp' => 'OWASP A01:2021 - Broken Access Control',
                ]);
                break;
            }
        }
    }

    private function checkSessionCookies(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner): void
    {
        $response = $scanner->fetch($target, '/login');

        if ($response === null) {
            return;
        }

        $cookie = '';

        foreach ($response['headers'] as $key => $value) {
            if (strtolower($key) === 'set-cookie') {
                $cookie = (string) $value;
                break;
            }
        }

        if ($cookie === '') {
            return;
        }

        $missing = [];

        foreach (['secure' => 'Secure', 'httponly' => 'HttpOnly', 'samesite' => 'SameSite'] as $key => $label) {
            if (! str_contains(strtolower($cookie), $key)) {
                $missing[] = $label;
            }
        }

        if ($missing !== []) {
            $scanner->finding($scan, [
                'code' => 'WEAK_COOKIE_FLAGS',
                'name' => 'Session Cookie Missing Security Flags',
                'category' => 'Session Management',
                'severity' => SecuritySeverity::Medium,
                'endpoint' => $target->url.'/login',
                'description' => 'Cookie session tidak memiliki flag: '.implode(', ', $missing).'.',
                'impact' => 'Meningkatkan risiko pencurian session melalui XSS atau request lintas situs.',
                'recommendation' => 'Aktifkan Secure, HttpOnly, dan SameSite=Lax/Strict pada konfigurasi session.',
                'evidence' => ['missing_flags' => $missing],
                'owasp' => 'OWASP A05:2021 - Security Misconfiguration',
            ]);
        }
    }

    private function checkApiExposure(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner): void
    {
        $response = $scanner->fetch($target, '/api/user');

        if ($response === null || $response['status'] !== 200) {
            return;
        }

        $body = strtolower($response['body']);

        if (str_contains($body, '"email"') || str_contains($body, '"id"')) {
            $scanner->finding($scan, [
                'code' => 'UNAUTHENTICATED_API_EXPOSURE',
                'name' => 'API Endpoint Returns Data Without Authentication',
                'category' => 'API Security',
                'severity' => SecuritySeverity::Medium,
                'endpoint' => $target->url.'/api/user',
                'description' => 'Endpoint API mengembalikan data pengguna tanpa autentikasi yang terlihat.',
                'impact' => 'Data pengguna dapat diakses pihak tidak berwenang.',
                'recommendation' => 'Terapkan middleware auth:sanctum/token pada endpoint API dan batasi field yang dikembalikan.',
                'evidence' => ['status' => $response['status'], 'json_indicator' => true],
                'owasp' => 'OWASP A01:2021 - Broken Access Control',
            ]);
        }
    }
}
