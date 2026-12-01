<?php

namespace App\Enums;

enum SecurityScanStatus: string
{
    case Queued = 'queued';
    case Running = 'running';
    case Completed = 'completed';
    case Stopped = 'stopped';
    case Failed = 'failed';

    public function label(): string
    {
        return match ($this) {
            self::Queued => 'Menunggu',
            self::Running => 'Berjalan',
            self::Completed => 'Selesai',
            self::Stopped => 'Dihentikan',
            self::Failed => 'Gagal',
        };
    }

    public function badgeClass(): string
    {
        return match ($this) {
            self::Queued => 'text-bg-secondary',
            self::Running => 'text-bg-info',
            self::Completed => 'text-bg-success',
            self::Stopped => 'text-bg-warning',
            self::Failed => 'text-bg-danger',
        };
    }
}
