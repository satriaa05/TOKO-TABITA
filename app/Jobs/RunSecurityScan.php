<?php

namespace App\Jobs;

use App\Enums\SecurityScanStatus;
use App\Models\SecurityScan;
use App\Services\Security\SecurityScanService;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Cache;

class RunSecurityScan implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    public $tries = 2;
    public $timeout = 600;

    public function __construct(public SecurityScan $scan) {}

    public function handle(SecurityScanService $scanner): void
    {
        $lock = Cache::lock('security-scan:'.$this->scan->id, $this->timeout);

        if (! $lock->get()) {
            return;
        }

        try {
            $scan = SecurityScan::query()->findOrFail($this->scan->id);

            if (! in_array($scan->status, [SecurityScanStatus::Queued, SecurityScanStatus::Running], true)) {
                return;
            }

            $scanner->startScan($scan);
        } finally {
            $lock->release();
        }
    }
}
