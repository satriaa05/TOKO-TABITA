<?php

namespace App\Http\Controllers;

use App\Services\Csa\CsaDatabaseExportService;
use App\Services\Security\SecurityReportService;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Http\Response;
use Illuminate\View\View;

/**
 * Modul pendukung mata kuliah: halaman CSA read-only publik, laporan UAS PDF,
 * slide video IP, dan export database ter-redact untuk Owner/Admin.
 */
class CsaController extends Controller
{
    public function __construct(
        private readonly CsaDatabaseExportService $exporter,
        private readonly SecurityReportService $reports,
    ) {}

    public function index(): View
    {
        $profile = store_profile();

        return view('csa.index', [
            'studentName' => $profile->csaStudentName(),
            'studentNim' => $profile->csaStudentNim(),
            'courseName' => $profile->csaCourseName(),
            'errorLogs' => \App\Models\SystemErrorLog::query()->latest()->limit(5)->get(),
            'features' => [
                'Multi-user cart & checkout dengan stok varian terkunci',
                'Pembayaran terverifikasi + QRIS/e-wallet siap API',
                'Pengiriman Grab/JNE/SiCepat dengan tracking scan & peta gratis',
                'Promo otomatis dengan harga coret di seluruh katalog',
                'Web Security Audit & Bug Hunter non-destruktif',
                'Role Admin/Owner + permission sisi server',
            ],
        ]);
    }

    public function report()
    {
        $profile = store_profile();

        return Pdf::loadView('csa.uas-report', [
            'studentName' => $profile->csaStudentName(),
            'studentNim' => $profile->csaStudentNim(),
            'courseName' => $profile->csaCourseName(),
            'errorLogs' => \App\Models\SystemErrorLog::query()->latest()->limit(10)->get(),
        ])->setPaper('a4', 'portrait')->download('UAS-Tabita-Modiste.pdf');
    }

    public function video(): View
    {
        return view('csa.video', [
            'studentName' => store_profile()->csaStudentName(),
            'studentNim' => store_profile()->csaStudentNim(),
        ]);
    }

    public function penetrationReport()
    {
        $profile = store_profile();
        $scan = \App\Models\SecurityScan::query()
            ->with(['target', 'user'])
            ->whereNotNull('score')
            ->latest()
            ->first();
        $history = \App\Models\SecurityScan::query()
            ->whereNotNull('score')
            ->latest()
            ->limit(8)
            ->get(['id', 'score', 'type', 'created_at', 'parent_scan_id']);

        return $this->reports->remediation(
            $scan,
            $history,
            $profile->csaStudentName(),
            $profile->csaStudentNim(),
            $profile->csaCourseName(),
        )->download('Penetration-Testing-Hasil-Perbaikan-Tabita-Modiste.pdf');
    }

    public function export(): Response
    {
        $content = $this->exporter->generate();

        return response($content, 200, [
            'Content-Type' => 'application/sql',
            'Content-Disposition' => 'attachment; filename="tabita-modiste-csa-db.sql"',
            'Cache-Control' => 'no-store',
        ]);
    }
}
