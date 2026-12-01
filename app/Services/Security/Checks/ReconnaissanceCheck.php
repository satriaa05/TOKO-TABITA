<?php

namespace App\Services\Security\Checks;

use App\Enums\SecuritySeverity;
use App\Models\SecurityScan;
use App\Models\SecurityScanTarget;
use App\Services\Security\Contracts\SecurityCheck;
use App\Services\Security\SecurityScanService;

class ReconnaissanceCheck implements SecurityCheck
{
    public function code(): string
    {
        return 'recon';
    }

    public function name(): string
    {
        return 'Reconnaissance';
    }

    public function run(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner): void
    {
        $response = $scanner->fetch($target);

        if ($response === null) {
            $scanner->log($scan, 'warning', 'Reconnaissance tidak dapat menghubungi target.');

            return;
        }

        $headers = $response['headers'];
        $server = $headers['server'] ?? $headers['Server'] ?? '-';
        $powered = $headers['x-powered-by'] ?? $headers['X-Powered-By'] ?? '-';

        $scanner->log($scan, 'info', 'HTTP '.$response['status'].' · Server='.$server.' · X-Powered-By='.$powered);

        if ($powered !== '-') {
            $scanner->finding($scan, [
                'code' => 'INFO_TECH_DISCLOSURE',
                'name' => 'Technology Disclosure via X-Powered-By',
                'category' => 'Reconnaissance',
                'severity' => SecuritySeverity::Low,
                'endpoint' => $target->url,
                'description' => 'Header X-Powered-By mengungkap teknologi server yang dapat dipakai penyerang untuk mencari kerentanan spesifik.',
                'impact' => 'Mempermudah fingerprinting teknologi dan eksploitasi kerentanan yang diketahui.',
                'recommendation' => 'Hapus X-Powered-By di konfigurasi web server atau application server.',
                'evidence' => ['x_powered_by' => $powered],
                'owasp' => 'OWASP A05:2021 - Security Misconfiguration',
            ]);
        }

        $public = [];

        foreach (['/', '/login', '/katalog', '/tentang', '/up'] as $path) {
            $probe = $scanner->fetch($target, $path, 'HEAD');

            if ($probe !== null) {
                $public[] = ['path' => $path, 'status' => $probe['status']];
            }
        }

        $scanner->log($scan, 'info', 'Halaman publik teridentifikasi: '.count($public));
    }
}
