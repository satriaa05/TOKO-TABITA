<?php

namespace App\Console\Commands;

use App\Models\SecurityScan;
use App\Models\SystemErrorLog;
use App\Services\Security\SecurityReportService;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Console\Command;

class GenerateCsaReports extends Command
{
    protected $signature = 'csa:generate-reports';

    protected $description = 'Buat file PDF UAS & Penetration Test di folder docs/';

    public function handle(SecurityReportService $reports): int
    {
        $profile = store_profile();
        $name = $profile->csaStudentName();
        $nim = $profile->csaStudentNim();
        $course = $profile->csaCourseName();

        $errorLogs = collect();

        try {
            $errorLogs = SystemErrorLog::query()->latest()->limit(10)->get();
        } catch (\Throwable) {
            // Database belum aktif; laporan tetap dibuat dengan data kosong.
        }

        $uasPath = base_path('docs/UAS-Tabita-Modiste.pdf');
        file_put_contents($uasPath, Pdf::loadView('csa.uas-report', [
            'studentName' => $name,
            'studentNim' => $nim,
            'courseName' => $course,
            'errorLogs' => $errorLogs,
        ])->setPaper('a4', 'portrait')->output());

        $this->info('Dibuat: docs/UAS-Tabita-Modiste.pdf');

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

        $ptPath = base_path('docs/Penetration-Testing-Hasil-Perbaikan-Tabita-Modiste.pdf');
        file_put_contents($ptPath, $reports->remediation(
            $scan,
            $history,
            $name,
            $nim,
            $course
        )->output());

        $this->info('Dibuat: docs/Penetration-Testing-Hasil-Perbaikan-Tabita-Modiste.pdf');

        return self::SUCCESS;
    }
}
