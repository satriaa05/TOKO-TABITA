<?php

namespace App\Http\Controllers\Admin;

use App\Enums\SecurityFindingStatus;
use App\Enums\SecurityScanStatus;
use App\Enums\SecuritySeverity;
use App\Http\Controllers\Controller;
use App\Http\Requests\Admin\StoreSecurityTargetRequest;
use App\Jobs\RunSecurityScan;
use App\Models\SecurityScan;
use App\Models\SecurityScanFinding;
use App\Models\SecurityScanTarget;
use App\Services\Security\SecurityReportService;
use App\Services\Security\SecurityScanService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\RedirectResponse;
use Illuminate\Support\Facades\DB;
use Illuminate\View\View;

class SecurityScanController extends Controller
{
    public function __construct(
        private readonly SecurityScanService $scanner,
        private readonly SecurityReportService $reports,
    ) {}

    public function dashboard(): View
    {
        $scans = SecurityScan::query()
            ->with('target')
            ->where('user_id', auth()->id())
            ->latest()
            ->limit(12)
            ->get();

        $completed = $scans->first(fn ($scan) => $scan->status === SecurityScanStatus::Completed);
        $counts = [];

        foreach (SecuritySeverity::ordered() as $severity) {
            $counts[$severity->value] = (int) ($completed?->summary['counts'][$severity->value] ?? 0);
        }

        $history = SecurityScan::query()
            ->where('user_id', auth()->id())
            ->whereNotNull('score')
            ->latest()
            ->limit(10)
            ->get(['id', 'score', 'created_at', 'type']);

        $totalTests = (int) SecurityScan::query()
            ->where('user_id', auth()->id())
            ->whereNotNull('summary')
            ->get()
            ->sum(fn ($scan) => (int) ($scan->summary['tests'] ?? 0));

        return view('security.dashboard', compact('scans', 'counts', 'history', 'totalTests'))
            ->with('score', $completed?->score)
            ->with('totalVulnerabilities', array_sum($counts))
            ->with('latestScan', $completed);
    }

    public function targets(): View
    {
        $targets = SecurityScanTarget::query()
            ->where('user_id', auth()->id())
            ->latest()
            ->paginate(15);

        return view('security.targets', compact('targets'));
    }

    public function storeTarget(StoreSecurityTargetRequest $request): RedirectResponse
    {
        $target = $this->scanner->createTarget(auth()->user(), $request->validated());

        return redirect()->route('security.targets')
            ->with('success', $target->isVerified()
                ? 'Target milik sendiri otomatis terverifikasi.'
                : 'Target ditambahkan. Verifikasi kepemilikan terlebih dahulu.');
    }

    public function verifyTarget(SecurityScanTarget $target): RedirectResponse
    {
        abort_unless((int) $target->user_id === (int) auth()->id(), 403);

        if ($this->scanner->verifyTarget($target)) {
            return back()->with('success', 'Kepemilikan target terverifikasi.');
        }

        return back()->with('error', 'Verifikasi gagal. Pastikan file https://'.$target->host.'/.well-known/tabita-security-verify.txt berisi token: '.$target->verification_token);
    }

    public function createScan(SecurityScanTarget $target): View
    {
        abort_unless((int) $target->user_id === (int) auth()->id(), 403);
        abort_unless($target->isVerified(), 403, 'Target belum terverifikasi.');

        return view('security.scan-create', compact('target'));
    }

    public function startScan(SecurityScanTarget $target): RedirectResponse
    {
        abort_unless((int) $target->user_id === (int) auth()->id(), 403);
        abort_unless($target->isVerified(), 403, 'Target belum terverifikasi.');

        $recent = SecurityScan::query()
            ->where('user_id', auth()->id())
            ->where('created_at', '>=', now()->subHour())
            ->count();

        if ($recent >= (int) config('security.max_scans_per_hour', 10)) {
            return back()->with('error', 'Batas scan per jam tercapai. Coba lagi nanti.');
        }

        $type = (string) request()->input('type', 'full');
        $allowed = ['full', 'recon', 'web', 'database', 'config', 'laravel'];

        if (! in_array($type, $allowed, true)) {
            return back()->with('error', 'Jenis pengujian tidak dikenal.');
        }

        $scan = SecurityScan::query()->create([
            'target_id' => $target->id,
            'user_id' => auth()->id(),
            'type' => $type,
            'status' => SecurityScanStatus::Queued,
        ]);

        $this->scanner->log($scan, 'info', 'Scan antre dibuat: '.$type);

        if ((bool) config('security.scan_sync', false)) {
            $this->scanner->startScan($scan);
        } else {
            dispatch(new RunSecurityScan($scan));
        }

        return redirect()->route('security.scans.show', $scan)
            ->with('success', 'Scan dimulai. Progres dapat dilihat di halaman ini.');
    }

    public function show(SecurityScan $scan): View
    {
        abort_unless((int) $scan->user_id === (int) auth()->id(), 403);

        $scan->loadMissing(['target', 'logs']);
        $findings = $scan->findings()->orderBy('severity')->get();

        return view('security.scan-show', compact('scan', 'findings'));
    }

    public function logs(SecurityScan $scan): JsonResponse
    {
        abort_unless((int) $scan->user_id === (int) auth()->id(), 403);

        return response()->json([
            'status' => $scan->status->value,
            'progress' => (int) $scan->progress,
            'score' => $scan->score,
            'logs' => $scan->logs()->latest('id')->limit(80)->get()
                ->reverse()
                ->map(fn ($log) => [
                    'time' => $log->created_at->format('H:i:s'),
                    'level' => $log->level,
                    'message' => $log->message,
                ])->values(),
        ])->header('Cache-Control', 'no-store');
    }

    public function stop(SecurityScan $scan): RedirectResponse
    {
        abort_unless((int) $scan->user_id === (int) auth()->id(), 403);

        if (! in_array($scan->status, [SecurityScanStatus::Queued, SecurityScanStatus::Running], true)) {
            return back()->with('error', 'Scan sudah selesai.');
        }

        $this->scanner->stopScan($scan);

        return back()->with('success', 'Permintaan penghentian scan dikirim.');
    }

    public function retest(SecurityScan $scan): RedirectResponse
    {
        abort_unless((int) $scan->user_id === (int) auth()->id(), 403);
        abort_unless($scan->status === SecurityScanStatus::Completed, 400, 'Hanya scan selesai yang bisa di-retest.');

        $previous = SecurityScan::query()
            ->where('parent_scan_id', $scan->id)
            ->count();

        if ($previous >= (int) config('security.retest_limit', 3)) {
            return back()->with('error', 'Batas retest tercapai.');
        }

        $new = $this->scanner->retest($scan);

        if ((bool) config('security.scan_sync', false)) {
            $this->scanner->startScan($new);
        } else {
            dispatch(new RunSecurityScan($new));
        }

        return redirect()->route('security.scans.show', $new)
            ->with('success', 'Retest dimulai.');
    }

    public function report(SecurityScan $scan)
    {
        abort_unless((int) $scan->user_id === (int) auth()->id(), 403);
        abort_unless($scan->status === SecurityScanStatus::Completed, 400, 'Laporan hanya tersedia untuk scan selesai.');

        return $this->reports->render($scan)
            ->download('security-report-'.$scan->id.'.pdf');
    }

    public function updateFinding(SecurityScanFinding $finding): RedirectResponse
    {
        abort_unless((int) $finding->scan->user_id === (int) auth()->id(), 403);

        $status = SecurityFindingStatus::tryFrom((string) request()->input('status')) ?: SecurityFindingStatus::Open;

        $finding->update([
            'status' => $status,
            'resolved_at' => $status === SecurityFindingStatus::Fixed ? now() : null,
        ]);

        return back()->with('success', 'Status temuan diperbarui menjadi '.$status->label().'.');
    }
}
