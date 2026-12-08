<?php

namespace App\Policies;

use App\Models\Booking;
use App\Models\User;

class BookingPolicy
{
    public function view(User $user, Booking $booking): bool
    {
        return $user->id === $booking->user_id || $user->hasRole('admin');
    }

    public function pay(User $user, Booking $booking): bool
    {
        return $user->id === $booking->user_id && $booking->status === Booking::PENDING;
    }

    public function download(User $user, Booking $booking): bool
    {
        return $this->view($user, $booking) && $booking->status === Booking::CONFIRMED;
    }
}
