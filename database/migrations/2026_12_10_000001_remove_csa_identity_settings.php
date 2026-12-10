<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

/**
 * Identitas UAS tidak lagi disimpan di tabel settings / diubah Owner.
 * File PDF dihasilkan langsung dari config dengan placeholder statis.
 */
return new class extends Migration
{
    public function up(): void
    {
        DB::table('settings')
            ->whereIn('key', ['csa_student_name', 'csa_student_nim', 'csa_course_name'])
            ->delete();
    }

    public function down(): void
    {
        // Tidak dipulihkan: field sengaja dihapus.
    }
};
