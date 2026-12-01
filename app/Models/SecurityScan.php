<?php

namespace App\Models;

use App\Enums\SecurityScanStatus;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class SecurityScan extends Model
{
    use HasFactory;

    protected $fillable = [
        'target_id', 'user_id', 'parent_scan_id', 'type', 'status', 'progress', 'score',
        'summary', 'started_at', 'finished_at', 'stop_requested_at', 'error_message',
    ];

    protected function casts(): array
    {
        return [
            'status' => SecurityScanStatus::class,
            'summary' => 'array',
            'started_at' => 'datetime',
            'finished_at' => 'datetime',
            'stop_requested_at' => 'datetime',
        ];
    }

    public function target(): BelongsTo
    {
        return $this->belongsTo(SecurityScanTarget::class, 'target_id');
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function parent(): BelongsTo
    {
        return $this->belongsTo(self::class, 'parent_scan_id');
    }

    public function findings(): HasMany
    {
        return $this->hasMany(SecurityScanFinding::class, 'scan_id');
    }

    public function logs(): HasMany
    {
        return $this->hasMany(SecurityScanLog::class, 'scan_id')->orderBy('id');
    }

    public function isStopRequested(): bool
    {
        return $this->fresh()?->stop_requested_at !== null;
    }
}
