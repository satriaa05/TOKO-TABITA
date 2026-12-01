<?php

namespace App\Services\Security\Checks;

use App\Enums\SecuritySeverity;
use App\Models\SecurityScan;
use App\Models\SecurityScanTarget;
use App\Services\Security\Contracts\SecurityCheck;
use App\Services\Security\SecurityScanService;

class SecurityConfigCheck implements SecurityCheck
{
    public function code(): string
    {
        return 'config';
    }

    public function name(): string
    {
        return 'Security Configuration';
    }

    public function run(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner): void
    {
        $response = $scanner->fetch($target);

        if ($response === null) {
            return;
        }

        $this->checkHttps($scan, $target, $scanner, $response);
        $this->checkHeaders($scan, $target, $scanner, $response);
        $this->checkCors($scan, $target, $scanner, $response);
        $this->checkDebug($scan, $target, $scanner, $response);
        $this->checkExposedFiles($scan, $target, $scanner);
        $this->checkDirectoryListing($scan, $target, $scanner);
    }

    /** @param array{status: int, headers: array<string, string>, body: string} $response */
    private function checkHttps(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner, array $response): void
    {
        if (strtolower((string) parse_url($target->url, PHP_URL_SCHEME)) === 'https') {
            $scanner->log($scan, 'info', 'HTTPS terdeteksi pada URL target.');

            return;
        }

        $scanner->finding($scan, [
            'code' => 'HTTPS_NOT_ENFORCED',
            'name' => 'HTTPS Not Enforced',
            'category' => 'Security Configuration',
            'severity' => SecuritySeverity::Medium,
            'endpoint' => $target->url,
            'description' => 'Target diakses melalui HTTP, sehingga data dapat disadap di jaringan.',
            'impact' => 'Kredensial, session cookie, dan data transaksi berisiko terlihat oleh pihak ketiga.',
            'recommendation' => 'Aktifkan SSL/HTTPS dan redirect semua HTTP ke HTTPS.',
            'evidence' => ['scheme' => 'http', 'status' => $response['status']],
            'owasp' => 'OWASP A02:2021 - Cryptographic Failures',
        ]);
    }

    /** @param array{status: int, headers: array<string, string>, body: string} $response */
    private function checkHeaders(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner, array $response): void
    {
        $headers = [];

        foreach ($response['headers'] as $key => $value) {
            $headers[strtolower($key)] = (string) $value;
        }

        $expected = [
            'strict-transport-security' => 'HSTS',
            'content-security-policy' => 'CSP',
            'x-frame-options' => 'X-Frame-Options',
            'x-content-type-options' => 'X-Content-Type-Options',
            'referrer-policy' => 'Referrer-Policy',
        ];

        $missing = [];

        foreach ($expected as $key => $label) {
            if (! isset($headers[$key]) || trim($headers[$key]) === '') {
                $missing[] = $label;
            }
        }

        if ($missing !== []) {
            $scanner->finding($scan, [
                'code' => 'MISSING_SECURITY_HEADERS',
                'name' => 'Missing Security Headers',
                'category' => 'Security Configuration',
                'severity' => SecuritySeverity::Low,
                'endpoint' => $target->url,
                'description' => 'Header keamanan berikut tidak ditemukan: '.implode(', ', $missing).'.',
                'impact' => 'Meningkatkan risiko clickjacking, MIME sniffing, dan kebocoran referrer.',
                'recommendation' => 'Tambahkan header keamanan di web server atau middleware Laravel.',
                'evidence' => ['missing' => $missing],
                'owasp' => 'OWASP A05:2021 - Security Misconfiguration',
            ]);
        } else {
            $scanner->log($scan, 'success', 'Security headers lengkap.');
        }
    }

    /** @param array{status: int, headers: array<string, string>, body: string} $response */
    private function checkCors(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner, array $response): void
    {
        $acao = null;

        foreach ($response['headers'] as $key => $value) {
            if (strtolower($key) === 'access-control-allow-origin') {
                $acao = (string) $value;
                break;
            }
        }

        if ($acao === '*') {
            $scanner->finding($scan, [
                'code' => 'CORS_WILDCARD',
                'name' => 'CORS Allows Any Origin',
                'category' => 'Security Configuration',
                'severity' => SecuritySeverity::Medium,
                'endpoint' => $target->url,
                'description' => 'Header Access-Control-Allow-Origin bernilai * sehingga origin mana pun dapat membaca respons.',
                'impact' => 'Data sensitif dapat diakses dari situs jahat bila cookie/token tidak dilindungi.',
                'recommendation' => 'Batasi CORS pada domain yang diketahui dan hindari wildcard untuk endpoint terautentikasi.',
                'evidence' => ['access_control_allow_origin' => '*'],
                'owasp' => 'OWASP A05:2021 - Security Misconfiguration',
            ]);
        }
    }

    /** @param array{status: int, headers: array<string, string>, body: string} $response */
    private function checkDebug(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner, array $response): void
    {
        foreach (['Whoops', 'stack trace', 'SQLSTATE', 'Laravel log', 'APP_DEBUG'] as $signature) {
            if (stripos($response['body'], $signature) !== false) {
                $scanner->finding($scan, [
                    'code' => 'DEBUG_MODE_EXPOSURE',
                    'name' => 'Debug Information Exposure',
                    'category' => 'Information Disclosure',
                    'severity' => SecuritySeverity::High,
                    'endpoint' => $target->url,
                    'description' => 'Respons mengandung jejak debug: '.$signature.'.',
                    'impact' => 'Penyerang melihat path, query, dan konfigurasi internal.',
                    'recommendation' => 'Set APP_DEBUG=false di produksi dan matikan tampilan error detail.',
                    'evidence' => ['signature' => $signature, 'status' => $response['status']],
                    'owasp' => 'OWASP A05:2021 - Security Misconfiguration',
                ]);
                break;
            }
        }
    }

    private function checkExposedFiles(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner): void
    {
        foreach (['/.env', '/config/app.php', '/vendor/composer/installed.json', '/storage/logs/laravel.log'] as $path) {
            $probe = $scanner->fetch($target, $path);

            if ($probe === null || $probe['status'] !== 200) {
                continue;
            }

            $scanner->finding($scan, [
                'code' => 'EXPOSED_SENSITIVE_FILE',
                'name' => 'Sensitive Configuration File Exposed',
                'category' => 'Information Disclosure',
                'severity' => SecuritySeverity::Critical,
                'endpoint' => $target->url.$path,
                'description' => 'File konfigurasi sensitif dapat diakses publik melalui HTTP.',
                'impact' => 'Kredensial database, API key, dan struktur aplikasi dapat bocor.',
                'recommendation' => 'Pastikan document root hanya public/ dan blok akses ke file sensitif di web server.',
                'evidence' => ['path' => $path, 'status' => $probe['status'], 'content' => '[NOT_STORED]'],
                'owasp' => 'OWASP A05:2021 - Security Misconfiguration',
            ]);
        }
    }

    private function checkDirectoryListing(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner): void
    {
        foreach (['/storage/', '/uploads/', '/public/'] as $path) {
            $probe = $scanner->fetch($target, $path);

            if ($probe === null || $probe['status'] !== 200) {
                continue;
            }

            if (stripos($probe['body'], 'Index of') !== false || stripos($probe['body'], '<title>directory') !== false) {
                $scanner->finding($scan, [
                    'code' => 'DIRECTORY_LISTING',
                    'name' => 'Directory Listing Enabled',
                    'category' => 'Information Disclosure',
                    'severity' => SecuritySeverity::Low,
                    'endpoint' => $target->url.$path,
                    'description' => 'Server menampilkan daftar isi direktori.',
                    'impact' => 'Penyerang dapat menemukan file yang tidak sengaja dipublikasikan.',
                    'recommendation' => 'Nonaktifkan directory listing (Options -Indexes / deny directory index).',
                    'evidence' => ['path' => $path, 'status' => $probe['status']],
                    'owasp' => 'OWASP A05:2021 - Security Misconfiguration',
                ]);
            }
        }
    }
}
