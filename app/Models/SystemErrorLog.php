<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class SystemErrorLog extends Model
{
    use HasFactory;

    protected $fillable = ['level', 'source', 'message', 'context'];

    protected function casts(): array
    {
        return ['context' => 'array'];
    }
}
