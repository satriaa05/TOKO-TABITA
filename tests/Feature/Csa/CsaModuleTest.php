<?php

namespace Tests\Feature\Csa;

use App\Models\SystemErrorLog;
use App\Models\User;
use Database\Seeders\PermissionSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class CsaModuleTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();
        $this->seed(PermissionSeeder::class);
    }

    public function test_public_bisa_melihat_halaman_csa_secara_read_only(): void
    {
        config()->set('csa.student_name', 'Mahasiswa Uji');
        config()->set('csa.student_nim', '123456789');
        config()->set('csa.course_name', 'Keamanan Web');

        $response = $this->get(route('csa.public'))
            ->assertOk()
            ->assertSee('Mahasiswa Uji')
            ->assertSee('123456789')
            ->assertSee('Keamanan Web')
            ->assertSee('read only');

        $this->assertStringNotContainsString('method="POST"', $response->getContent());
    }

    public function test_public_bisa_mendownload_pdf_uas_dan_melihat_slide_video(): void
    {
        $this->get(route('csa.video'))->assertOk()->assertSee('Video Penjelasan Fitur Web');

        $this->get(route('csa.report'))
            ->assertOk()
            ->assertHeader('content-type', 'application/pdf');

        $this->get(route('csa.penetration-report'))
            ->assertOk()
            ->assertHeader('content-type', 'application/pdf');
    }

    public function test_tamu_tidak_bisa_export_database(): void
    {
        $this->get(route('csa.export'))->assertRedirect(route('login'));
    }

    public function test_owner_bisa_export_database_tanpa_data_sensitif(): void
    {
        $owner = User::factory()->owner()->create();

        $content = $this->actingAs($owner)->get(route('csa.export'))
            ->assertOk()
            ->assertHeader('content-type', 'application/sql')
            ->getContent();

        $this->assertStringContainsString('INSERT INTO `users`', $content);
        $this->assertStringNotContainsString('Tabita-Owner-123', $content);
        $this->assertStringContainsString("'[REDACTED]'", $content);
        $this->assertStringNotContainsString('base64:', $content);
    }

    public function test_error_log_database_tidak_menampilkan_data_pribadi_di_halaman_csa(): void
    {
        SystemErrorLog::query()->create([
            'level' => 'info',
            'source' => 'sales.payment_status',
            'message' => 'Invoice INV-TEST payment status changed',
            'context' => ['sale_id' => 1],
        ]);

        $this->get(route('csa.public'))
            ->assertOk()
            ->assertSee('sales.payment_status');
    }

    public function test_halaman_login_tidak_menampilkan_email_dan_password_default(): void
    {
        $response = $this->get(route('login'))->assertOk();

        $this->assertStringNotContainsString('Tabita-Admin-123', $response->getContent());
        $this->assertStringNotContainsString('Tabita-Owner-123', $response->getContent());
        $this->assertStringNotContainsString('Akun Uji Coba', $response->getContent());
    }

    public function test_pengaturan_owner_tidak_memiliki_field_identitas_uas(): void
    {
        $owner = User::factory()->owner()->create();
        $response = $this->actingAs($owner)->get(route('owner.settings.index'))->assertOk();

        $this->assertStringNotContainsString('csa_student_name', $response->getContent());
        $this->assertStringNotContainsString('Identitas Laporan UAS', $response->getContent());
    }

    public function test_file_hasil_uas_tersedia_langsung_di_folder_hasil_uas(): void
    {
        $root = base_path('HASIL-UAS');

        $this->assertFileExists($root.'/UAS-CSA.pdf');
        $this->assertFileExists($root.'/UAS-IP-Penetration-Test.pdf');
        $this->assertFileExists($root.'/database-export.sql');
    }
}
