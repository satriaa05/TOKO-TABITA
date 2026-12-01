<?php

namespace Tests\Feature\Security;

use App\Enums\SecurityFindingStatus;
use App\Enums\SecurityScanStatus;
use App\Models\SecurityScan;
use App\Models\SecurityScanFinding;
use App\Models\SecurityScanTarget;
use App\Models\User;
use Database\Seeders\PermissionSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Http;
use Tests\TestCase;

class SecurityAuditTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();
        $this->seed(PermissionSeeder::class);
        config()->set('app.url', 'http://tokotabita.test');
        config()->set('security.scan_sync', true);
        Http::preventStrayRequests();
    }

    public function test_admin_tanpa_permission_tidak_bisa_akses_dashboard(): void
    {
        \Illuminate\Support\Facades\DB::table('role_permissions')->delete();
        $admin = User::factory()->admin()->create();

        $this->actingAs($admin)->get(route('security.dashboard'))->assertForbidden();
    }

    public function test_admin_dan_owner_yang_berwenang_bisa_akses_dashboard(): void
    {
        $this->actingAs(User::factory()->admin()->create())
            ->get(route('security.dashboard'))->assertOk()
            ->assertSee('Security Dashboard');

        $this->actingAs(User::factory()->owner()->create())
            ->get(route('security.targets'))->assertOk();
    }

    public function test_target_milik_sendiri_otomatis_terverifikasi(): void
    {
        $owner = User::factory()->owner()->create();

        $this->actingAs($owner)->post(route('security.targets.store'), [
            'name' => 'Toko Sendiri',
            'url' => 'http://tokotabita.test',
        ])->assertRedirect(route('security.targets'));

        $target = SecurityScanTarget::query()->firstOrFail();
        $this->assertTrue($target->isVerified());
    }

    public function test_scan_sync_menghasilkan_temuan_nyata_dan_laporan_pdf(): void
    {
        Http::fake([
            'http://tokotabita.test/' => Http::response('<html><body>Selamat datang di Tabita</body></html>', 200, [
                'X-Powered-By' => 'PHP/8.5',
            ]),
            'http://tokotabita.test/api/user' => Http::response('{"id":1,"email":"dummy@test.local"}', 200),
            'http://tokotabita.test/*' => Http::response('<html><body>Halaman publik</body></html>', 200),
        ]);

        $owner = User::factory()->owner()->create();
        $target = SecurityScanTarget::query()->create([
            'user_id' => $owner->id,
            'name' => 'Toko Sendiri',
            'url' => 'http://tokotabita.test',
            'host' => 'tokotabita.test',
            'verification_token' => 'token-uji',
            'verified_at' => now(),
            'is_active' => true,
        ]);

        $this->actingAs($owner)->post(route('security.scans.store', $target), [
            'type' => 'full',
        ])->assertRedirect();

        $scan = SecurityScan::query()->firstOrFail();
        $this->assertSame(SecurityScanStatus::Completed, $scan->status);
        $this->assertNotNull($scan->score);
        $this->assertSame(1, $scan->findings()->where('code', 'UNAUTHENTICATED_API_EXPOSURE')->count());

        $this->actingAs($owner)->get(route('security.scans.logs', $scan))
            ->assertOk()
            ->assertJsonPath('status', 'completed');

        $this->actingAs($owner)->get(route('security.scans.report', $scan))
            ->assertOk()
            ->assertHeader('content-type', 'application/pdf');
    }

    public function test_retest_dan_status_temuan_bisa_diperbarui(): void
    {
        Http::fake([
            'http://tokotabita.test/*' => Http::response('<html><body>Aman</body></html>', 200),
        ]);

        $owner = User::factory()->owner()->create();
        $target = SecurityScanTarget::query()->create([
            'user_id' => $owner->id,
            'name' => 'Toko Sendiri',
            'url' => 'http://tokotabita.test',
            'host' => 'tokotabita.test',
            'verification_token' => 'token-uji-2',
            'verified_at' => now(),
            'is_active' => true,
        ]);
        $scan = SecurityScan::query()->create([
            'target_id' => $target->id,
            'user_id' => $owner->id,
            'type' => 'config',
            'status' => SecurityScanStatus::Completed,
            'score' => 100,
            'summary' => ['counts' => [], 'total' => 0, 'tests' => 1],
        ]);
        $finding = SecurityScanFinding::query()->create([
            'scan_id' => $scan->id,
            'code' => 'INFO_TECH_DISCLOSURE',
            'name' => 'Uji',
            'category' => 'Reconnaissance',
            'severity' => 'low',
            'endpoint' => $target->url,
            'description' => 'Uji',
            'impact' => 'Uji',
            'recommendation' => 'Uji',
        ]);

        $this->actingAs($owner)->post(route('security.findings.status', $finding), [
            'status' => SecurityFindingStatus::FalsePositive->value,
        ])->assertRedirect();

        $this->assertSame(SecurityFindingStatus::FalsePositive, $finding->fresh()->status);

        $this->actingAs($owner)->post(route('security.scans.retest', $scan))->assertRedirect();
        $this->assertSame(2, SecurityScan::query()->count());
    }

    public function test_target_eksternal_perlu_verifikasi_token(): void
    {
        Http::fake([
            'https://contoh-eksternal.test/.well-known/tabita-security-verify.txt' => Http::response('token-sah', 200),
        ]);

        $owner = User::factory()->owner()->create();
        $target = SecurityScanTarget::query()->create([
            'user_id' => $owner->id,
            'name' => 'Eksternal',
            'url' => 'https://contoh-eksternal.test',
            'host' => 'contoh-eksternal.test',
            'verification_token' => 'token-sah',
            'is_active' => true,
        ]);

        $this->actingAs($owner)->post(route('security.targets.verify', $target))->assertRedirect();

        $this->assertNotNull($target->fresh()->verified_at);
    }
}
