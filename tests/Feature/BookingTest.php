<?php

namespace Tests\Feature;

use App\Models\Booking;
use App\Models\Field;
use App\Models\User;
use App\Services\BookingService;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Validation\ValidationException;
use Spatie\Permission\Models\Role;
use Tests\TestCase;

class BookingTest extends TestCase
{
    use RefreshDatabase;

    private User $user;

    private Field $field;

    private string $date;

    protected function setUp(): void
    {
        parent::setUp();

        $this->user = User::factory()->create();
        $this->user->assignRole(Role::findOrCreate('pelanggan'));
        $this->field = Field::create(['name' => 'Futsal Test', 'type' => 'futsal', 'price_per_hour' => 100000, 'open_hour' => 8, 'close_hour' => 22]);
        $this->date = now()->addDay()->toDateString();
    }

    private function book(int $start, int $duration): Booking
    {
        return app(BookingService::class)->create($this->user, $this->field, $this->date, $start, $duration);
    }

    public function test_pesanan_berhasil_dan_total_dihitung(): void
    {
        $this->assertSame(200000, $this->book(10, 2)->total);
    }

    public function test_pesanan_bentrok_ditolak(): void
    {
        $this->book(10, 2);
        $this->expectException(ValidationException::class);
        $this->book(11, 1);
    }

    public function test_pesanan_berurutan_diperbolehkan(): void
    {
        $this->book(10, 2);
        $this->book(12, 1);
        $this->assertDatabaseCount('bookings', 2);
    }

    public function test_pelanggan_tidak_bisa_membuka_halaman_admin(): void
    {
        $this->actingAs($this->user)->get('/admin/dashboard')->assertForbidden();
    }

    public function test_pesanan_belum_dibayar_dibatalkan_setelah_satu_jam(): void
    {
        $booking = $this->book(10, 1);
        $this->travel(61)->minutes();
        $this->artisan('booking:batalkan-kedaluwarsa')->assertSuccessful();
        $this->assertSame(Booking::CANCELLED, $booking->fresh()->status);
    }
}
