<?php

namespace App\Console\Commands;

use App\Models\SecurityScan;
use App\Models\SystemErrorLog;
use App\Services\Csa\CsaDatabaseExportService;
use App\Services\Security\SecurityReportService;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\File;

class GenerateCsaReports extends Command
{
    protected $signature = 'csa:generate-reports';

    protected $description = 'Buat file UAS/IP/CSA langsung di folder HASIL-UAS/';

    public function handle(SecurityReportService $reports, CsaDatabaseExportService $exporter): int
    {
        $directory = base_path('HASIL-UAS');
        File::ensureDirectoryExists($directory, 0755, true);

        $name = (string) config('csa.student_name');
        $nim = (string) config('csa.student_nim');
        $course = (string) config('csa.course_name');

        $errorLogs = collect();

        try {
            $errorLogs = SystemErrorLog::query()->latest()->limit(10)->get();
        } catch (\Throwable) {
            // Database belum aktif; laporan tetap dibuat.
        }

        $csaPath = $directory.'/UAS-CSA.pdf';
        file_put_contents($csaPath, Pdf::loadView('csa.uas-report', [
            'studentName' => $name,
            'studentNim' => $nim,
            'courseName' => $course,
            'errorLogs' => $errorLogs,
        ])->setPaper('a4', 'portrait')->output());
        $this->info('Dibuat: HASIL-UAS/UAS-CSA.pdf');

        $scan = null;
        $history = collect();

        try {
            $scan = SecurityScan::query()->with(['target', 'user'])->whereNotNull('score')->latest()->first();
            $history = SecurityScan::query()
                ->whereNotNull('score')
                ->latest()
                ->limit(8)
                ->get(['id', 'score', 'type', 'created_at', 'parent_scan_id']);
        } catch (\Throwable) {
            // Database belum aktif; laporan tetap dibuat.
        }

        $ipPath = $directory.'/UAS-IP-Penetration-Test.pdf';
        file_put_contents($ipPath, $reports->remediation(
            $scan,
            $history,
            $name,
            $nim,
            $course
        )->output());
        $this->info('Dibuat: HASIL-UAS/UAS-IP-Penetration-Test.pdf');

        try {
            file_put_contents($directory.'/database-export.sql', $exporter->generate());
            $this->info('Dibuat: HASIL-UAS/database-export.sql');
        } catch (\Throwable $e) {
            $this->warn('Export database gagal: '.$e->getMessage());
        }

        return self::SUCCESS;
    }
}
