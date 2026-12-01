<?php

return [
    'allowed_schemes' => ['http', 'https'],

    'blocked_hosts' => [
        'localhost',
        '127.0.0.1',
        '::1',
        '0.0.0.0',
        'metadata.google.internal',
        '169.254.169.254',
    ],

    'timeout' => (int) env('SECURITY_SCAN_TIMEOUT', 12),
    'max_redirects' => 3,
    'max_pages' => 12,
    'user_agent' => 'TabitaSecurityAudit/1.0 (+authorized scanning)',

    // false = antre via queue worker; true = jalan di request (development).
    'scan_sync' => (bool) env('SECURITY_SCAN_SYNC', false),

    'max_scans_per_hour' => (int) env('SECURITY_SCAN_LIMIT', 10),
    'retest_limit' => 3,

    'severity_weights' => [
        'critical' => 25,
        'high' => 15,
        'medium' => 7,
        'low' => 2,
    ],

    'report_disk' => 'local',
    'report_path' => 'security-reports',
];
