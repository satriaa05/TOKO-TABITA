<?php

namespace App\Services\Csa;

use Illuminate\Support\Facades\DB;

/**
 * Export database untuk keperluan tugas: struktur + data contoh yang sudah
 * di-redact. Tidak pernah menghasilkan file yang mengandung password, token,
 * API key, email asli, atau nomor telepon asli.
 */
class CsaDatabaseExportService
{
    private const SKIP_DATA = [
        'sessions', 'cache', 'cache_locks', 'jobs', 'job_batches', 'failed_jobs',
        'password_reset_tokens', 'personal_access_tokens', 'payment_webhook_logs',
        'security_scan_logs', 'security_scan_findings',
    ];

    public function generate(): string
    {
        $driver = DB::getDriverName();
        $tables = $this->tables($driver);
        $sql = [
            '-- Tabita Modiste database export (CSA/UAS)',
            '-- Generated '.now()->toIso8601String(),
            '-- Data sensitif di-redact. Tidak untuk restore produksi.',
            'SET FOREIGN_KEY_CHECKS=0;',
            '',
        ];

        foreach ($tables as $table) {
            $sql[] = '-- TABLE: '.$table;
            $sql[] = $this->schema($driver, $table);
            $sql[] = '';

            if (in_array($table, self::SKIP_DATA, true)) {
                $sql[] = '-- Data dilewati (sensitif/sementara).';
                $sql[] = '';
                continue;
            }

            $rows = DB::table($table)->limit(200)->get();

            foreach ($rows as $record) {
                $row = (array) $record;
                $columns = array_keys($row);
                $values = array_map(
                    fn ($column) => $this->escape($this->redact((string) $column, $row[$column])),
                    $columns
                );
                $sql[] = 'INSERT INTO `'.$table.'` (`'.implode('`, `', $columns).'`) VALUES ('.implode(', ', $values).');';
            }

            $sql[] = '';
        }

        $sql[] = 'SET FOREIGN_KEY_CHECKS=1;';

        return implode("\n", $sql);
    }

    /** @return array<int, string> */
    private function tables(string $driver): array
    {
        if ($driver === 'sqlite') {
            $rows = DB::select("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'");

            return array_map(fn ($row) => (string) $row->name, $rows);
        }

        $rows = DB::select('SHOW TABLES');

        return array_map(static fn ($row) => (string) array_values((array) $row)[0], $rows);
    }

    private function schema(string $driver, string $table): string
    {
        if ($driver === 'sqlite') {
            $row = DB::selectOne("SELECT sql FROM sqlite_master WHERE type='table' AND name=?", [$table]);

            return ($row->sql ?? '-- skema tidak tersedia').';';
        }

        $row = DB::selectOne('SHOW CREATE TABLE `'.$table.'`');

        return (string) (array_values((array) $row)[1] ?? '-- skema tidak tersedia').';';
    }

    /** @param array<string, mixed> $row */
    private function redact(string $column, mixed $value): string
    {
        $text = is_scalar($value) ? (string) $value : json_encode($value);
        $lower = strtolower($column);

        if (preg_match('/(password|token|secret|api_key|app_key|remember)/', $lower)) {
            return '[REDACTED]';
        }

        if (str_contains($lower, 'email') && str_contains($text, '@')) {
            [$user, $domain] = explode('@', $text, 2);

            return substr($user, 0, 1).'***@'.$domain;
        }

        if (preg_match('/(phone|whatsapp|no_hp|telepon)/', $lower) && preg_match('/\d{8,}/', $text)) {
            return substr($text, 0, 4).'***'.substr($text, -3);
        }

        return $text;
    }

    private function escape(?string $value): string
    {
        if ($value === null) {
            return 'NULL';
        }

        return "'".str_replace(["\\", "'", "\n", "\r"], ["\\\\", "\\'", '\\n', '\\r'], $value)."'";
    }
}
