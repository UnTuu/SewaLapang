<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Booking;
use App\Notifications\BookingStatusChanged;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class BookingController extends Controller
{
    public function index(Request $request)
    {
        $bookings = Booking::with('user', 'field')
            ->when($request->status, fn ($q, $status) => $q->where('status', $status))
            ->latest()
            ->paginate(10)
            ->withQueryString();

        return view('admin.bookings.index', compact('bookings'));
    }

    public function update(Request $request, Booking $booking)
    {
        $data = $request->validate([
            'status' => ['required', Rule::in([Booking::CONFIRMED, Booking::CANCELLED])],
        ]);

        abort_unless($booking->status === Booking::PAID, 422, 'Pesanan ini tidak menunggu verifikasi.');

        $booking->update($data);
        $booking->payment?->update(['verified_by' => $request->user()->id, 'verified_at' => now()]);
        $booking->user->notify(new BookingStatusChanged($booking));

        return back()->with('success', "Pesanan {$booking->code} {$booking->status}.");
    }
}
