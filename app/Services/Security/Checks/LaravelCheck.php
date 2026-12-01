<?php

namespace App\Services\Security\Checks;

use App\Enums\SecuritySeverity;
use App\Models\SecurityScan;
use App\Models\SecurityScanTarget;
use App\Services\Security\Contracts\SecurityCheck;
use App\Services\Security\SecurityScanService;

class LaravelCheck implements SecurityCheck
{
    public function code(): string
    {
        return 'laravel';
    }

    public function name(): string
    {
        return 'Laravel-Specific Checks';
    }

    public function run(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner): void
    {
        if (! $scanner->isSelfTarget($target)) {
            $scanner->log($scan, 'info', 'Pemeriksaan internal Laravel hanya untuk target milik sendiri.');

            return;
        }

        $this->checkDebug($scan, $scanner);
        $this->checkSession($scan, $scanner);
        $this->checkCsrf($scan, $scanner);
        $this->checkAccessControl($scan, $scanner);
        $this->checkMassAssignment($scan, $scanner);
        $this->checkPasswordHashing($scan, $scanner);
        $this->checkValidation($scan, $scanner);
        $this->checkRawQueries($scan, $scanner);
        $this->checkUploads($scan, $scanner);
        $this->checkApiAuth($scan, $scanner);
        $this->checkStorage($scan, $scanner);
        $this->checkDemoCredentials($scan, $scanner);
    }

    private function checkDebug(SecurityScan $scan, SecurityScanService $scanner): void
    {
        if ((bool) config('app.debug')) {
            $scanner->finding($scan, [
                'code' => 'LARAVEL_DEBUG_ENABLED',
                'name' => 'APP_DEBUG Enabled',
                'category' => 'Laravel',
                'severity' => SecuritySeverity::Critical,
                'endpoint' => 'local:config/app.php',
                'description' => 'APP_DEBUG=true dapat menampilkan stack trace, query, dan environment.',
                'impact' => 'Kredensial dan struktur internal berpotensi bocor ke pengunjung.',
                'recommendation' => 'Set APP_DEBUG=false di .env produksi dan jalankan php artisan config:cache.',
                'evidence' => ['app_debug' => true],
                'owasp' => 'OWASP A05:2021 - Security Misconfiguration',
            ]);
        }

        if (strcasecmp((string) config('app.env'), 'production') !== 0) {
            $scanner->finding($scan, [
                'code' => 'LARAVEL_NON_PRODUCTION_ENV',
                'name' => 'Application Not in Production Mode',
                'category' => 'Laravel',
                'severity' => SecuritySeverity::Medium,
                'endpoint' => 'local:.env',
                'description' => 'APP_ENV='.config('app.env').' pada lingkungan yang sedang dipindai.',
                'impact' => 'Konfigurasi development dapat berbeda dari produksi.',
                'recommendation' => 'Gunakan APP_ENV=production di server produksi.',
                'evidence' => ['app_env' => (string) config('app.env')],
                'owasp' => 'OWASP A05:2021 - Security Misconfiguration',
            ]);
        }
    }

    private function checkSession(SecurityScan $scan, SecurityScanService $scanner): void
    {
        $checks = [
            ['secure', (bool) config('session.secure'), 'Cookie Secure tidak aktif.', SecuritySeverity::Medium],
            ['http_only', (bool) config('session.http_only'), 'Cookie HttpOnly tidak aktif.', SecuritySeverity::Medium],
            ['same_site', (string) config('session.same_site'), 'SameSite tidak dikonfigurasi.', SecuritySeverity::Low],
            ['encrypt', (bool) config('session.encrypt'), 'Session encryption tidak aktif.', SecuritySeverity::Low],
        ];

        foreach ($checks as [$key, $value, $message, $severity]) {
            $bad = $key === 'same_site' ? in_array($value, ['', 'none'], true) : $value === false;

            if (! $bad) {
                continue;
            }

            $scanner->finding($scan, [
                'code' => 'LARAVEL_SESSION_'.strtoupper($key),
                'name' => 'Session Configuration: '.$key,
                'category' => 'Session Management',
                'severity' => $severity,
                'endpoint' => 'local:config/session.php',
                'description' => $message,
                'impact' => 'Session lebih mudah dicuri atau disalahgunakan.',
                'recommendation' => 'Perbaiki konfigurasi session di config/session.php / .env produksi.',
                'evidence' => [$key => $key === 'same_site' ? $value : $value],
                'owasp' => 'OWASP A05:2021 - Security Misconfiguration',
            ]);
        }
    }

    private function checkCsrf(SecurityScan $scan, SecurityScanService $scanner): void
    {
        $bootstrap = (string) file_get_contents(base_path('bootstrap/app.php'));

        if (! str_contains($bootstrap, 'validateCsrfTokens')) {
            $scanner->finding($scan, [
                'code' => 'LARAVEL_CSRF_MISSING',
                'name' => 'CSRF Protection Not Configured',
                'category' => 'CSRF',
                'severity' => SecuritySeverity::High,
                'endpoint' => 'local:bootstrap/app.php',
                'description' => 'Tidak ditemukan konfigurasi validateCsrfTokens.',
                'impact' => 'Request state-changing dapat dipalsukan dari situs lain.',
                'recommendation' => 'Aktifkan CSRF middleware untuk semua route web kecuali webhook terverifikasi.',
                'evidence' => ['middleware_found' => false],
                'owasp' => 'OWASP A01:2021 - Broken Access Control',
            ]);

            return;
        }

        preg_match('/validateCsrfTokens\(except:\s*\[(.*?)\]\)/s', $bootstrap, $match);
        $exceptions = isset($match[1]) ? substr_count($match[1], "')") : 0;

        if ($exceptions > 3) {
            $scanner->finding($scan, [
                'code' => 'LARAVEL_CSRF_EXCEPTIONS',
                'name' => 'Too Many CSRF Exceptions',
                'category' => 'CSRF',
                'severity' => SecuritySeverity::Medium,
                'endpoint' => 'local:bootstrap/app.php',
                'description' => 'Ditemukan '.$exceptions.' pengecualian CSRF. Pastikan hanya webhook yang memang perlu.',
                'impact' => 'Endpoint yang tidak sengaja dikecualikan menjadi rentan CSRF.',
                'recommendation' => 'Audit setiap pengecualian dan verifikasi signature webhook.',
                'evidence' => ['exception_count' => $exceptions],
                'owasp' => 'OWASP A01:2021 - Broken Access Control',
            ]);
        }
    }

    private function checkAccessControl(SecurityScan $scan, SecurityScanService $scanner): void
    {
        $routes = (string) file_get_contents(base_path('routes/web.php'));
        $bootstrap = (string) file_get_contents(base_path('bootstrap/app.php'));

        if (! str_contains($routes, "role:admin") || ! str_contains($routes, "role:owner")) {
            $scanner->finding($scan, [
                'code' => 'LARAVEL_ROLE_SEPARATION',
                'name' => 'Admin/Owner Role Separation Not Found',
                'category' => 'Authorization',
                'severity' => SecuritySeverity::High,
                'endpoint' => 'local:routes/web.php',
                'description' => 'Tidak ditemukan pembagian middleware role admin & owner.',
                'impact' => 'Admin dapat memperoleh hak Owner jika tidak ada pemisahan sisi server.',
                'recommendation' => 'Terapkan middleware role:admin / role:owner pada grup route.',
                'evidence' => ['admin_group' => str_contains($routes, 'role:admin'), 'owner_group' => str_contains($routes, 'role:owner')],
                'owasp' => 'OWASP A01:2021 - Broken Access Control',
            ]);
        }

        $store = (string) file_get_contents(app_path('Http/Controllers/StoreController.php'));
        $hasIsolation = str_contains($store, "auth()->id()") && str_contains($store, "abort_unless");

        if (! $hasIsolation) {
            $scanner->finding($scan, [
                'code' => 'LARAVEL_BUYER_ISOLATION',
                'name' => 'Buyer Data Isolation Not Found',
                'category' => 'Authorization',
                'severity' => SecuritySeverity::Critical,
                'endpoint' => 'local:app/Http/Controllers/StoreController.php',
                'description' => 'Tidak ditemukan pemeriksaan kepemilikan data pembeli.',
                'impact' => 'Pembeli dapat melihat pesanan pembeli lain (IDOR).',
                'recommendation' => 'Selalu filter query dengan user_id dan abort_unless kepemilikan.',
                'evidence' => ['ownership_check' => false],
                'owasp' => 'OWASP A01:2021 - Broken Access Control',
            ]);
        }

        if (! str_contains($bootstrap, "'permission'")) {
            $scanner->finding($scan, [
                'code' => 'LARAVEL_PERMISSION_MIDDLEWARE',
                'name' => 'Permission Middleware Not Registered',
                'category' => 'Authorization',
                'severity' => SecuritySeverity::Medium,
                'endpoint' => 'local:bootstrap/app.php',
                'description' => 'Alias middleware permission tidak ditemukan.',
                'impact' => 'Hak akses hanya bergantung pada role, bukan permission.',
                'recommendation' => 'Daftarkan alias permission dan terapkan pada route sensitif.',
                'evidence' => ['permission_alias' => false],
                'owasp' => 'OWASP A01:2021 - Broken Access Control',
            ]);
        }
    }

    private function checkMassAssignment(SecurityScan $scan, SecurityScanService $scanner): void
    {
        foreach (glob(app_path('Models/*.php')) ?: [] as $file) {
            $content = (string) file_get_contents($file);

            if (str_contains($content, '$guarded = []')) {
                $scanner->finding($scan, [
                    'code' => 'LARAVEL_MASS_ASSIGNMENT',
                    'name' => 'Model Allows Unguarded Mass Assignment',
                    'category' => 'Mass Assignment',
                    'severity' => SecuritySeverity::High,
                    'endpoint' => 'local:'.basename($file),
                    'description' => 'Model menggunakan $guarded = [] sehingga semua field bisa diisi dari request.',
                    'impact' => 'Penyerang dapat mengubah field sensitif seperti role atau status.',
                    'recommendation' => 'Gunakan $fillable eksplisit atau $guarded = [\'*\'].',
                    'evidence' => ['model' => basename($file)],
                    'owasp' => 'OWASP A04:2021 - Insecure Design',
                ]);
            }
        }
    }

    private function checkPasswordHashing(SecurityScan $scan, SecurityScanService $scanner): void
    {
        foreach ($this->phpFiles() as $file) {
            $content = (string) file_get_contents($file);

            if (preg_match('/\b(md5|sha1)\s*\(/i', $content)) {
                $scanner->finding($scan, [
                    'code' => 'WEAK_PASSWORD_HASH',
                    'name' => 'Weak Hash Function Usage',
                    'category' => 'Authentication',
                    'severity' => SecuritySeverity::High,
                    'endpoint' => 'local:'.basename($file),
                    'description' => 'Ditemukan penggunaan md5/sha1 di kode aplikasi.',
                    'impact' => 'Password dapat dipecah lebih mudah.',
                    'recommendation' => 'Gunakan Hash::make (bcrypt/argon2) dan Hash::check.',
                    'evidence' => ['file' => basename($file)],
                    'owasp' => 'OWASP A07:2021 - Identification and Authentication Failures',
                ]);

                return;
            }
        }
    }

    private function checkValidation(SecurityScan $scan, SecurityScanService $scanner): void
    {
        $controllers = 0;
        $rawAll = 0;

        foreach (glob(app_path('Http/Controllers/*.php')) ?: [] as $file) {
            $controllers++;
            $content = (string) file_get_contents($file);

            if (str_contains($content, '$request->all()')) {
                $rawAll++;
            }
        }

        if ($controllers > 0 && $rawAll > 0) {
            $scanner->finding($scan, [
                'code' => 'LARAVEL_RAW_REQUEST_INPUT',
                'name' => 'Raw Request Input Used in Controller',
                'category' => 'Input Validation',
                'severity' => SecuritySeverity::Medium,
                'endpoint' => 'local:app/Http/Controllers',
                'description' => 'Ditemukan '.$rawAll.' controller yang memakai $request->all() tanpa validasi eksplisit di baris tersebut.',
                'impact' => 'Input tidak tervalidasi dapat masuk ke database atau proses sensitif.',
                'recommendation' => 'Gunakan FormRequest atau $request->validate() sebelum memakai input.',
                'evidence' => ['controllers_scanned' => $controllers, 'raw_input_files' => $rawAll],
                'owasp' => 'OWASP A03:2021 - Injection',
            ]);
        }
    }

    private function checkRawQueries(SecurityScan $scan, SecurityScanService $scanner): void
    {
        $hits = [];

        foreach ($this->phpFiles() as $file) {
            $content = (string) file_get_contents($file);

            if (preg_match('/(DB::raw|whereRaw|selectRaw|havingRaw)/', $content)) {
                $hits[] = basename($file);
            }
        }

        if ($hits !== []) {
            $scanner->finding($scan, [
                'code' => 'LARAVEL_RAW_SQL_REVIEW',
                'name' => 'Raw SQL Usage Requires Review',
                'category' => 'Database Security',
                'severity' => SecuritySeverity::Low,
                'endpoint' => 'local:app',
                'description' => 'Ditemukan raw SQL di '.count($hits).' file. Pengujian non-destruktif tidak dapat membuktikan eksploitasi.',
                'impact' => 'Jika menggabungkan input pengguna, raw SQL dapat menjadi SQL Injection.',
                'recommendation' => 'Gunakan query builder/Eloquent binding dan hindari konkatenasi input.',
                'evidence' => ['files' => array_slice($hits, 0, 10)],
                'owasp' => 'OWASP A03:2021 - Injection',
            ]);
        }
    }

    private function checkUploads(SecurityScan $scan, SecurityScanService $scanner): void
    {
        $found = false;
        $safe = false;

        foreach ($this->phpFiles() as $file) {
            $content = (string) file_get_contents($file);

            if (! str_contains($content, "file(") && ! str_contains($content, "'image'")) {
                continue;
            }

            $found = true;

            if (str_contains($content, "mimes:") && str_contains($content, "max:")) {
                $safe = true;
            }
        }

        if ($found && ! $safe) {
            $scanner->finding($scan, [
                'code' => 'LARAVEL_UPLOAD_VALIDATION',
                'name' => 'File Upload Validation Not Detected',
                'category' => 'File Upload',
                'severity' => SecuritySeverity::Medium,
                'endpoint' => 'local:app',
                'description' => 'Kode upload tidak menunjukkan validasi MIME/ukuran yang jelas.',
                'impact' => 'File berbahaya dapat diunggah jika tidak ada validasi lain.',
                'recommendation' => 'Validasi image/mimes/max dan verifikasi MIME dari isi file.',
                'evidence' => ['mime_rule_found' => $safe],
                'owasp' => 'OWASP A04:2021 - Insecure Design',
            ]);
        }
    }

    private function checkApiAuth(SecurityScan $scan, SecurityScanService $scanner): void
    {
        $routes = (string) file_get_contents(base_path('routes/web.php'));
        $apiAuth = str_contains($routes, 'sanctum') || is_file(base_path('routes/api.php'));

        if (! $apiAuth) {
            $scanner->log($scan, 'info', 'Tidak ada API route terpisah; pemeriksaan API auth dilewati.');
        }
    }

    private function checkStorage(SecurityScan $scan, SecurityScanService $scanner): void
    {
        if (is_file(public_path('.env'))) {
            $scanner->finding($scan, [
                'code' => 'ENV_IN_PUBLIC',
                'name' => '.env File Inside Public Directory',
                'category' => 'Sensitive Data Exposure',
                'severity' => SecuritySeverity::Critical,
                'endpoint' => 'local:public/.env',
                'description' => 'File .env berada di dalam folder public.',
                'impact' => 'Kredensial dapat diunduh publik.',
                'recommendation' => 'Pindahkan .env ke root project dan blok akses langsung.',
                'evidence' => ['public_env' => true, 'content' => '[NOT_STORED]'],
                'owasp' => 'OWASP A05:2021 - Security Misconfiguration',
            ]);
        }

        foreach ([storage_path(), base_path('bootstrap/cache')] as $dir) {
            if (! is_writable($dir)) {
                $scanner->finding($scan, [
                    'code' => 'STORAGE_NOT_WRITABLE',
                    'name' => 'Laravel Directory Not Writable',
                    'category' => 'Security Configuration',
                    'severity' => SecuritySeverity::Low,
                    'endpoint' => 'local:'.basename($dir),
                    'description' => 'Direktori '.$dir.' tidak dapat ditulis.',
                    'impact' => 'Aplikasi gagal menulis log/cache/session.',
                    'recommendation' => 'Berikan izin tulis hanya pada user web server.',
                    'evidence' => ['writable' => false],
                    'owasp' => 'OWASP A05:2021 - Security Misconfiguration',
                ]);
            }
        }
    }

    private function checkDemoCredentials(SecurityScan $scan, SecurityScanService $scanner): void
    {
        $seeder = (string) file_get_contents(base_path('database/seeders/DatabaseSeeder.php'));

        if (str_contains($seeder, 'Tabita-Admin-123') || str_contains($seeder, 'Tabita-Owner-123')) {
            $scanner->finding($scan, [
                'code' => 'DEMO_CREDENTIALS_IN_SOURCE',
                'name' => 'Demo Credentials Hardcoded in Seeder',
                'category' => 'Authentication',
                'severity' => SecuritySeverity::Medium,
                'endpoint' => 'local:database/seeders/DatabaseSeeder.php',
                'description' => 'Kredensial demo dengan password tetap tertanam di source. Nilai tidak disertakan dalam bukti.',
                'impact' => 'Jika seeder dijalankan di produksi, akun dengan password diketahui aktif.',
                'recommendation' => 'Jangan jalankan DatabaseSeeder di produksi; gunakan seeder esensial dan ganti password.',
                'evidence' => ['hardcoded_password' => '[REDACTED]'],
                'owasp' => 'OWASP A07:2021 - Identification and Authentication Failures',
            ]);
        }
    }

    /** @return array<int, string> */
    private function phpFiles(): array
    {
        $files = array_merge(
            glob(app_path('*.php')) ?: [],
            glob(app_path('*/*.php')) ?: [],
            glob(app_path('*/*/*.php')) ?: []
        );

        return array_values(array_unique($files));
    }
}
