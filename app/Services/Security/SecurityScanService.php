<?php

namespace App\Services\Security;

use App\Enums\SecurityFindingStatus;
use App\Enums\SecurityScanStatus;
use App\Enums\SecuritySeverity;
use App\Models\AuditLog;
use App\Models\SecurityScan;
use App\Models\SecurityScanFinding;
use App\Models\SecurityScanTarget;
use App\Models\User;
use App\Services\Security\Checks\DatabaseConfigCheck;
use App\Services\Security\Checks\LaravelCheck;
use App\Services\Security\Checks\ReconnaissanceCheck;
use App\Services\Security\Checks\SecurityConfigCheck;
use App\Services\Security\Checks\WebApplicationCheck;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Str;

/**
 * Orkestrator security scan. Semua pemeriksaan bersifat non-destruktif:
 * GET/HEAD, pembacaan konfigurasi lokal, dan payload refleksi jinak.
 */
class SecurityScanService
{
    private const CHECKS = [
        'recon' => [ReconnaissanceCheck::class],
        'web' => [WebApplicationCheck::class],
        'database' => [DatabaseConfigCheck::class],
        'config' => [SecurityConfigCheck::class],
        'laravel' => [LaravelCheck::class],
    ];

    public function createTarget(User $user, array $data): SecurityScanTarget
    {
        $host = (string) parse_url($data['url'], PHP_URL_HOST);

        $target = SecurityScanTarget::query()->create([
            'user_id' => $user->id,
            'name' => $data['name'],
            'url' => rtrim($data['url'], '/'),
            'host' => $host,
            'verification_token' => 'tabita-verify-'.Str::random(32),
            'verified_at' => $this->isOwnHost($host) ? now() : null,
            'is_active' => true,
        ]);

        if ($target->isVerified()) {
            $this->writeVerificationFile($target);
        }

        $this->audit($user, 'security.target.create', 'Target '.$target->host.' didaftarkan.');

        return $target;
    }

    public function verifyTarget(SecurityScanTarget $target): bool
    {
        if ($target->isVerified()) {
            return true;
        }

        // Untuk host milik sendiri (termasuk tunnel aktif), buat file bukti otomatis.
        if ($this->isOwnHost($target->host)) {
            $this->writeVerificationFile($target);
        }

        $response = $this->fetch($target, '/.well-known/tabita-security-verify.txt');

        if ($response === null || $response['status'] !== 200) {
            return false;
        }

        if (trim($response['body']) !== $target->verification_token) {
            return false;
        }

        $target->update(['verified_at' => now()]);
        $this->audit($target->user, 'security.target.verify', 'Target '.$target->host.' terverifikasi.');

        return true;
    }

    public function startScan(SecurityScan $scan): void
    {
        $scan->update([
            'status' => SecurityScanStatus::Running,
            'started_at' => now(),
            'progress' => 5,
        ]);
        $this->log($scan, 'info', 'Scan dimulai ['.$scan->type.'] '.$scan->target->url);

        try {
            $classes = $scan->type === 'full' || $scan->type === 'retest'
                ? collect(self::CHECKS)->flatten()->all()
                : (self::CHECKS[$scan->type] ?? []);

            $total = max(1, count($classes));

            foreach ($classes as $index => $class) {
                if ($this->isStopRequested($scan)) {
                    $scan->update(['status' => SecurityScanStatus::Stopped, 'finished_at' => now()]);
                    $this->log($scan, 'warning', 'Scan dihentikan pengguna.');
                    return;
                }

                /** @var \App\Services\Security\Contracts\SecurityCheck $check */
                $check = app($class);
                $this->log($scan, 'info', 'Menjalankan '.$check->name().'...');
                $check->run($scan, $scan->target, $this);
                $scan->update(['progress' => (int) round((($index + 1) / $total) * 90) + 5]);
            }

            $this->finalize($scan);
        } catch (\Throwable $e) {
            $scan->update([
                'status' => SecurityScanStatus::Failed,
                'finished_at' => now(),
                'error_message' => $this->redact($e->getMessage()),
            ]);
            $this->log($scan, 'error', 'Scan gagal: '.$this->redact($e->getMessage()));
        }
    }

    public function stopScan(SecurityScan $scan): void
    {
        $scan->update(['stop_requested_at' => now()]);
        $this->log($scan, 'warning', 'Permintaan stop diterima.');
        $this->audit($scan->user, 'security.scan.stop', 'Scan #'.$scan->id.' dihentikan.');
    }

    public function retest(SecurityScan $scan): SecurityScan
    {
        $new = SecurityScan::query()->create([
            'target_id' => $scan->target_id,
            'user_id' => $scan->user_id,
            'parent_scan_id' => $scan->id,
            'type' => 'retest',
            'status' => SecurityScanStatus::Queued,
        ]);

        $this->audit($scan->user, 'security.scan.retest', 'Retest #'.$new->id.' dari scan #'.$scan->id);

        return $new;
    }

    /** @return array{status: int, headers: array<string, string>, body: string}|null */
    public function fetch(SecurityScanTarget $target, string $path = '', string $method = 'GET', array $headers = []): ?array
    {
        $url = $target->url.$path;

        try {
            $request = Http::withHeaders(array_merge([
                'User-Agent' => (string) config('security.user_agent'),
                'Accept' => 'text/html,application/xhtml+xml,application/json;q=0.9,*/*;q=0.8',
            ], $headers))
                ->timeout((int) config('security.timeout', 12))
                ->maxRedirects((int) config('security.max_redirects', 3));

            $response = $method === 'HEAD' ? $request->head($url) : $request->get($url);

            return [
                'status' => $response->status(),
                'headers' => array_map(
                    static fn ($value) => is_array($value) ? implode(', ', $value) : (string) $value,
                    $response->headers()
                ),
                'body' => $this->redact(mb_substr($response->body(), 0, 20000)),
            ];
        } catch (\Throwable $e) {
            if ($this->currentScan !== null) {
                $this->log($this->currentScan, 'warning', 'Request gagal '.$path.': '.$this->redact($e->getMessage()));
            }

            return null;
        }
    }

    public ?SecurityScan $currentScan = null;

    public function log(SecurityScan $scan, string $level, string $message, array $context = []): void
    {
        $this->currentScan = $scan;

        $scan->logs()->create([
            'level' => $level,
            'message' => mb_substr($this->redact($message), 0, 500),
            'context' => $context === [] ? null : $this->redactArray($context),
        ]);
    }

    /** @param array<string, mixed> $finding */
    public function finding(SecurityScan $scan, array $finding): SecurityScanFinding
    {
        return $scan->findings()->create([
            'first_seen_scan_id' => $scan->parent_scan_id ?? $scan->id,
            'code' => $finding['code'],
            'name' => $finding['name'],
            'category' => $finding['category'],
            'severity' => $finding['severity'] instanceof SecuritySeverity
                ? $finding['severity']
                : SecuritySeverity::from((string) $finding['severity']),
            'endpoint' => $finding['endpoint'] ?? $scan->target->url,
            'description' => $finding['description'],
            'impact' => $finding['impact'],
            'recommendation' => $finding['recommendation'],
            'evidence' => $this->redactArray($finding['evidence'] ?? []),
            'owasp' => $finding['owasp'] ?? 'OWASP Top 10',
            'status' => SecurityFindingStatus::Open,
        ]);
    }

    public function isSelfTarget(SecurityScanTarget $target): bool
    {
        return $this->isSelfHost($target->host);
    }

    /**
     * Host yang masih dianggap "milik sendiri":
     - APP_URL,
     - host request saat ini,
     - host tunnel aktif dari state file scripts/tunnel-lokal.ps1.
     */
    public function isOwnHost(string $host): bool
    {
        if ($this->isSelfHost($host)) {
            return true;
        }

        $requestHost = strtolower((string) request()?->getHost());

        if ($requestHost !== '' && strcasecmp($host, $requestHost) === 0) {
            return true;
        }

        $state = sys_get_temp_dir().'/tabita-tunnel-url.txt';

        if (is_file($state)) {
            $tunnelHost = strtolower((string) parse_url(trim((string) file_get_contents($state)), PHP_URL_HOST));

            if ($tunnelHost !== '' && strcasecmp($host, $tunnelHost) === 0) {
                return true;
            }
        }

        return false;
    }

    public function writeVerificationFile(SecurityScanTarget $target): bool
    {
        if (! $this->isOwnHost($target->host)) {
            return false;
        }

        $directory = public_path('.well-known');
        $path = $directory.'/tabita-security-verify.txt';

        try {
            File::ensureDirectoryExists($directory, 0755, true);
            File::put($path, $target->verification_token);

            return true;
        } catch (\Throwable) {
            return false;
        }
    }

    public function isSelfHost(string $host): bool
    {
        $appHost = (string) parse_url((string) config('app.url'), PHP_URL_HOST);

        return $appHost !== '' && strcasecmp($host, $appHost) === 0;
    }

    public function redact(string $text): string
    {
        $patterns = [
            '/(api[_-]?key|token|secret|password|authorization|bearer)\s*[:=]\s*["\']?([^\s"\',<]+)/i' => '$1=[REDACTED]',
            '/base64:[A-Za-z0-9+\/=]+/i' => 'base64:[REDACTED]',
            '/[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}/' => '[EMAIL_REDACTED]',
            '/\b(0|62)8\d{8,12}\b/' => '[PHONE_REDACTED]',
        ];

        foreach ($patterns as $pattern => $replacement) {
            $text = preg_replace($pattern, $replacement, $text) ?? $text;
        }

        return $text;
    }

    /** @param array<string, mixed> $data */
    private function redactArray(array $data): array
    {
        return array_map(function ($value) {
            if (is_string($value)) {
                return $this->redact($value);
            }

            if (is_array($value)) {
                return $this->redactArray($value);
            }

            return $value;
        }, $data);
    }

    private function isStopRequested(SecurityScan $scan): bool
    {
        return $scan->fresh()?->stop_requested_at !== null;
    }

    private function finalize(SecurityScan $scan): void
    {
        $counts = [];

        foreach (SecuritySeverity::ordered() as $severity) {
            $counts[$severity->value] = $scan->findings()->where('severity', $severity->value)->count();
        }

        $score = 100;

        foreach ($counts as $severity => $count) {
            $score -= $count * (int) config('security.severity_weights.'.$severity, 0);
        }

        $score = max(0, min(100, $score));

        $summary = [
            'counts' => $counts,
            'total' => array_sum($counts),
            'tests' => $scan->logs()->where('level', 'info')->count(),
            'finished_at' => now()->toIso8601String(),
        ];

        if ($scan->parent_scan_id !== null) {
            $this->reconcileRetest($scan);
        }

        $scan->update([
            'status' => SecurityScanStatus::Completed,
            'score' => $score,
            'summary' => $summary,
            'progress' => 100,
            'finished_at' => now(),
        ]);

        $this->log($scan, 'success', 'Scan selesai. Score '.$score.'/100, temuan '.$summary['total'].'.');
        $this->audit($scan->user, 'security.scan.complete', 'Scan #'.$scan->id.' selesai dengan score '.$score.'.');
    }

    private function reconcileRetest(SecurityScan $scan): void
    {
        $codes = $scan->findings()->pluck('code', 'code')->all();

        SecurityScanFinding::query()
            ->where('scan_id', $scan->parent_scan_id)
            ->where('status', SecurityFindingStatus::Open)
            ->get()
            ->each(function (SecurityScanFinding $finding) use ($codes) {
                if (isset($codes[$finding->code])) {
                    $finding->update(['status' => SecurityFindingStatus::Retest]);
                } else {
                    $finding->update([
                        'status' => SecurityFindingStatus::Fixed,
                        'resolved_at' => now(),
                    ]);
                }
            });
    }

    private function audit(User $user, string $action, string $description, array $newValues = []): void
    {
        AuditLog::create([
            'user_id' => $user->id,
            'action' => $action,
            'model_type' => SecurityScan::class,
            'description' => mb_substr($description, 0, 255),
            'new_values' => $newValues === [] ? null : $newValues,
            'ip_address' => request()?->ip(),
            'user_agent' => mb_substr((string) request()?->userAgent(), 0, 255),
        ]);
    }
}
