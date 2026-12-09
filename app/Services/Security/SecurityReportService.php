<?php

namespace App\Services\Security;

use App\Models\SecurityScan;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Support\Facades\Storage;

class SecurityReportService
{
    public function render(SecurityScan $scan)
    {
        $scan->loadMissing(['target', 'findings', 'user']);

        return Pdf::loadView('security.report', [
            'scan' => $scan,
            'findings' => $scan->findings()->orderBy('severity')->get(),
        ])->setPaper('a4', 'portrait');
    }

    public function store(SecurityScan $scan): string
    {
        $disk = (string) config('security.report_disk', 'local');
        $folder = trim((string) config('security.report_path', 'security-reports'), '/');
        $filename = 'security-report-'.$scan->id.'-'.now()->format('Ymd-His').'.pdf';
        $path = $folder.'/'.$filename;

        Storage::disk($disk)->put($path, $this->render($scan)->output());

        return $path;
    }

    /**
     * Laporan penetration test + hasil perbaikan (untuk tugas IP/CSA).
     * Menggabungkan scan terakhir dengan scan sebelumnya/retest.
     *
     * @param  \Illuminate\Support\Collection<int, SecurityScan>  $history
     */
    public function remediation(
        ?SecurityScan $scan,
        $history,
        string $studentName,
        string $studentNim,
        string $courseName,
    ) {
        $previous = null;
        $previousFindings = collect();
        $findings = collect();

        if ($scan !== null) {
            $scan->loadMissing(['target', 'user', 'findings']);
            $findings = $scan->findings()->orderBy('severity')->get();

            if ($scan->parent_scan_id !== null) {
                $previous = SecurityScan::query()->with('findings')->find($scan->parent_scan_id);
                $previousFindings = $previous?->findings ?? collect();
            }
        }

        return Pdf::loadView('security.remediation-report', [
            'scan' => $scan,
            'previous' => $previous,
            'findings' => $findings,
            'previousFindings' => $previousFindings,
            'history' => $history,
            'studentName' => $studentName,
            'studentNim' => $studentNim,
            'courseName' => $courseName,
        ])->setPaper('a4', 'portrait');
    }
}
