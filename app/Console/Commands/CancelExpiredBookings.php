<?php

namespace App\Console\Commands;

use App\Models\Booking;
use App\Notifications\BookingStatusChanged;
use Illuminate\Console\Command;

class CancelExpiredBookings extends Command
{
    protected $signature = 'booking:batalkan-kedaluwarsa';

    protected $description = 'Membatalkan pesanan yang belum dibayar lebih dari 1 jam';

    public function handle(): int
    {
        $expired = Booking::with('user', 'field')
            ->where('status', Booking::PENDING)
            ->where('created_at', '<=', now()->subHour())
            ->get();

        foreach ($expired as $booking) {
            $booking->update(['status' => Booking::CANCELLED]);
            $booking->user->notify(new BookingStatusChanged($booking));
        }

        $this->info("{$expired->count()} pesanan dibatalkan.");

        return self::SUCCESS;
    }
}
