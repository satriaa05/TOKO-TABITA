<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('security_scan_logs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('scan_id')->constrained('security_scans')->cascadeOnDelete();
            $table->string('level', 20)->default('info');
            $table->string('message', 500);
            $table->json('context')->nullable();
            $table->timestamps();

            $table->index(['scan_id', 'id']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('security_scan_logs');
    }
};
