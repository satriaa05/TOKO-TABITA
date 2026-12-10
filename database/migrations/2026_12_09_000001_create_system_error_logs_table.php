<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Database-level error log + trigger untuk perubahan status pembayaran
 * dan webhook gagal. Tidak menyimpan data sensitif.
 */
return new class extends Migration
{
    public function up(): void
    {
        if (! Schema::hasTable('system_error_logs')) {
            Schema::create('system_error_logs', function (Blueprint $table) {
                $table->id();
                $table->string('level', 20)->index();
                $table->string('source', 100);
                $table->string('message', 500);
                $table->json('context')->nullable();
                $table->timestamps();
            });
        }

        if (DB::getDriverName() !== 'mysql') {
            return;
        }

        foreach ([
            'trg_sales_payment_status_log' => "
                CREATE TRIGGER IF NOT EXISTS trg_sales_payment_status_log
                AFTER UPDATE ON sales
                FOR EACH ROW
                INSERT INTO system_error_logs (level, source, message, context, created_at, updated_at)
                SELECT 'info', 'sales.payment_status',
                       CONCAT('Invoice ', NEW.invoice_number, ' payment status changed'),
                       JSON_OBJECT('sale_id', NEW.id, 'old', OLD.payment_status, 'new', NEW.payment_status),
                       NOW(), NOW()
                WHERE NEW.payment_status <> OLD.payment_status
            ",
            'trg_webhook_failed_log' => "
                CREATE TRIGGER IF NOT EXISTS trg_webhook_failed_log
                AFTER INSERT ON payment_webhook_logs
                FOR EACH ROW
                INSERT INTO system_error_logs (level, source, message, context, created_at, updated_at)
                SELECT 'error', 'payment_webhook_log',
                       COALESCE(NEW.error_message, 'Webhook failed'),
                       JSON_OBJECT('id', NEW.id, 'provider', NEW.provider, 'status', NEW.processing_status),
                       NOW(), NOW()
                WHERE NEW.processing_status = 'failed'
            ",
        ] as $trigger => $sql) {
            try {
                DB::unprepared($sql);
            } catch (\Throwable) {
                // Shared hosting sering melarang CREATE TRIGGER (no SUPER privilege).
                // Tabel log tetap ada; aplikasi bisa menulis log dari service.
            }
        }
    }

    public function down(): void
    {
        if (DB::getDriverName() === 'mysql') {
            foreach (['trg_sales_payment_status_log', 'trg_webhook_failed_log'] as $trigger) {
                try {
                    DB::unprepared('DROP TRIGGER IF EXISTS '.$trigger);
                } catch (\Throwable) {
                    // Abaikan bila trigger tidak pernah berhasil dibuat.
                }
            }
        }

        Schema::dropIfExists('system_error_logs');
    }
};
