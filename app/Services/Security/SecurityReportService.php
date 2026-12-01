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
}
