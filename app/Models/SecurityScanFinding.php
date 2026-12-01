<?php

namespace App\Models;

use App\Enums\SecurityFindingStatus;
use App\Enums\SecuritySeverity;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class SecurityScanFinding extends Model
{
    use HasFactory;

    protected $fillable = [
        'scan_id', 'first_seen_scan_id', 'code', 'name', 'category', 'severity', 'endpoint',
        'description', 'impact', 'recommendation', 'evidence', 'owasp', 'status', 'resolved_at',
    ];

    protected function casts(): array
    {
        return [
            'severity' => SecuritySeverity::class,
            'status' => SecurityFindingStatus::class,
            'evidence' => 'array',
            'resolved_at' => 'datetime',
        ];
    }

    public function scan(): BelongsTo
    {
        return $this->belongsTo(SecurityScan::class, 'scan_id');
    }
}
