<?php

return [
    // Identity untuk laporan UAS/CSA. Bisa diubah Owner lewat Pengaturan Bisnis.
    'student_name' => env('CSA_STUDENT_NAME', 'Nama Mahasiswa'),
    'student_nim' => env('CSA_STUDENT_NIM', '000000000'),
    'course_name' => env('CSA_COURSE_NAME', 'Mata Kuliah'),

    'app_name' => 'Tabita Modiste',
    'architecture' => 'Multi-tier (Presentation → Application/Service → Domain/Model → Database)',
];
