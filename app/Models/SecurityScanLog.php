<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class SecurityScanLog extends Model
{
    use HasFactory;

    protected $fillable = ['scan_id', 'level', 'message', 'context'];

    protected function casts(): array
    {
        return ['context' => 'array'];
    }

    public function scan(): BelongsTo
    {
        return $this->belongsTo(SecurityScan::class, 'scan_id');
    }
}
