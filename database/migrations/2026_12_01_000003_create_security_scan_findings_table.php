<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('security_scan_findings', function (Blueprint $table) {
            $table->id();
            $table->foreignId('scan_id')->constrained('security_scans')->cascadeOnDelete();
            $table->foreignId('first_seen_scan_id')->nullable()->constrained('security_scans')->nullOnDelete();
            $table->string('code', 80);
            $table->string('name', 180);
            $table->string('category', 60);
            $table->string('severity', 20)->index();
            $table->string('endpoint', 500);
            $table->text('description');
            $table->text('impact');
            $table->text('recommendation');
            $table->json('evidence')->nullable();
            $table->string('owasp', 80)->nullable();
            $table->string('status', 20)->default('open')->index();
            $table->timestamp('resolved_at')->nullable();
            $table->timestamps();

            $table->index(['scan_id', 'severity']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('security_scan_findings');
    }
};
