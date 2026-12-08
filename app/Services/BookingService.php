<?php

namespace App\Services;

use App\Models\Booking;
use App\Models\Field;
use App\Models\User;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class BookingService
{
    public const MAX_DAYS_AHEAD = 30;

    public function create(User $user, Field $field, string $date, int $start, int $duration): Booking
    {
        $end = $start + $duration;
        $startsAt = Carbon::createFromFormat('Y-m-d', $date)->startOfDay()->addHours($start);

        if ($duration < 1 || $start < $field->open_hour || $end > $field->close_hour) {
            $this->fail('Jam yang dipilih di luar jam operasional.');
        }

        if ($startsAt->isPast() || $startsAt->gt(now()->addDays(self::MAX_DAYS_AHEAD)->endOfDay())) {
            $this->fail('Tanggal atau jam tidak bisa dipesan.');
        }

        return DB::transaction(function () use ($user, $field, $date, $start, $end, $duration) {
            Field::whereKey($field->id)->lockForUpdate()->firstOrFail();

            $taken = Booking::active()
                ->where('field_id', $field->id)
                ->whereDate('date', $date)
                ->overlapping($start, $end)
                ->exists();

            if ($taken) {
                $this->fail('Jadwal bentrok dengan pesanan lain.');
            }

            return Booking::create([
                'code' => 'SL-'.Str::upper(Str::random(8)),
                'user_id' => $user->id,
                'field_id' => $field->id,
                'date' => $date,
                'start_hour' => $start,
                'end_hour' => $end,
                'total' => $field->price_per_hour * $duration,
                'status' => Booking::PENDING,
            ]);
        });
    }

    private function fail(string $message): never
    {
        throw ValidationException::withMessages(['slot' => $message]);
    }
}
