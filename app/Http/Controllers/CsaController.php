<?php

namespace App\Http\Controllers;

use App\Services\Csa\CsaDatabaseExportService;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Http\Response;
use Illuminate\View\View;

/**
 * Modul pendukung mata kuliah: halaman CSA read-only publik, laporan UAS PDF,
 * slide video IP, dan export database ter-redact untuk Owner/Admin.
 */
class CsaController extends Controller
{
    public function __construct(private readonly CsaDatabaseExportService $exporter) {}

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
