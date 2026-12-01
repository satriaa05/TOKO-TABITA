<?php

namespace App\Services\Security\Checks;

use App\Enums\SecuritySeverity;
use App\Models\SecurityScan;
use App\Models\SecurityScanTarget;
use App\Services\Security\Contracts\SecurityCheck;
use App\Services\Security\SecurityScanService;

class DatabaseConfigCheck implements SecurityCheck
{
    public function code(): string
    {
        return 'database';
    }

    public function name(): string
    {
        return 'Database Security';
    }

    public function run(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner): void
    {
        if ($scanner->isSelfTarget($target)) {
            $this->checkLocalConfig($scan, $target, $scanner);
        } else {
            $scanner->log($scan, 'info', 'Konfigurasi database lokal tidak dapat dinilai untuk target eksternal.');
        }

        $this->checkExposedDumps($scan, $target, $scanner);
    }

    private function checkLocalConfig(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner): void
    {
        $envPath = base_path('.env');

        if (! is_file($envPath)) {
            $scanner->log($scan, 'warning', 'File .env lokal tidak ditemukan; pemeriksaan konfigurasi dilewati.');

            return;
        }

        $env = (string) file_get_contents($envPath);

        preg_match('/^DB_CONNECTION=(.*)$/m', $env, $connection);
        preg_match('/^DB_PASSWORD=(.*)$/m', $env, $password);
        preg_match('/^APP_ENV=(.*)$/m', $env, $environment);

        $connection = trim($connection[1] ?? '');
        $password = trim($password[1] ?? '');
        $environment = trim($environment[1] ?? '');

        if ($connection === 'sqlite' && strcasecmp($environment, 'production') === 0) {
            $scanner->finding($scan, [
                'code' => 'SQLITE_IN_PRODUCTION',
                'name' => 'SQLite Used in Production',
                'category' => 'Database Security',
                'severity' => SecuritySeverity::Medium,
                'endpoint' => 'local:.env',
                'description' => 'Produksi masih menggunakan SQLite, yang kurang cocok untuk konkurensi & backup transaksi.',
                'impact' => 'Risiko database locked dan kehilangan data saat banyak transaksi bersamaan.',
                'recommendation' => 'Gunakan MySQL/PostgreSQL di produksi dan jadwalkan backup.',
                'evidence' => ['db_connection' => 'sqlite', 'app_env' => $environment],
                'owasp' => 'OWASP A05:2021 - Security Misconfiguration',
            ]);
        }

        if ($password === '') {
            $scanner->finding($scan, [
                'code' => 'EMPTY_DB_PASSWORD',
                'name' => 'Database Password Empty',
                'category' => 'Database Security',
                'severity' => SecuritySeverity::High,
                'endpoint' => 'local:.env',
                'description' => 'Konfigurasi database tidak memiliki password.',
                'impact' => 'Akses database tidak terlindungi jika port database terekspos.',
                'recommendation' => 'Gunakan password kuat dan batasi akses database hanya dari host aplikasi.',
                'evidence' => ['db_password' => '[REDACTED_EMPTY]'],
                'owasp' => 'OWASP A07:2021 - Identification and Authentication Failures',
            ]);
        }

        $scanner->log($scan, 'info', 'Konfigurasi database lokal diperiksa tanpa mengambil nilai rahasia.');
    }

    private function checkExposedDumps(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner): void
    {
        foreach (['/database.sqlite', '/database/database.sqlite', '/dump.sql', '/backup.sql'] as $path) {
            $probe = $scanner->fetch($target, $path);

            if ($probe === null || $probe['status'] !== 200) {
                continue;
            }

            $scanner->finding($scan, [
                'code' => 'DATABASE_DUMP_EXPOSED',
                'name' => 'Database File Exposed',
                'category' => 'Database Security',
                'severity' => SecuritySeverity::Critical,
                'endpoint' => $target->url.$path,
                'description' => 'File database/backup dapat diunduh publik.',
                'impact' => 'Seluruh data pengguna dan transaksi dapat dicuri.',
                'recommendation' => 'Pindahkan file keluar dari document root dan blok akses melalui web server.',
                'evidence' => ['path' => $path, 'status' => $probe['status'], 'content' => '[NOT_STORED]'],
                'owasp' => 'OWASP A01:2021 - Broken Access Control',
            ]);
        }
    }
}
