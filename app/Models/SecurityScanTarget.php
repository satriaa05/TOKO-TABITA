<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class SecurityScanTarget extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id', 'name', 'url', 'host', 'verification_token', 'verified_at', 'is_active',
    ];

    protected function casts(): array
    {
        return [
            'verified_at' => 'datetime',
            'is_active' => 'boolean',
        ];
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function scans(): HasMany
    {
        return $this->hasMany(SecurityScan::class, 'target_id')->latest();
    }

    public function isVerified(): bool
    {
        return $this->verified_at !== null;
    }
}
