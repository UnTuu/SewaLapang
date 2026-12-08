<?php

namespace App\Http\Controllers;

use App\Http\Requests\PaymentRequest;
use App\Models\Booking;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Gate;

class BookingController extends Controller
{
    public function index()
    {
        $bookings = auth()->user()->bookings()->with('field')->latest()->paginate(10);

        return view('bookings.index', compact('bookings'));
    }

    public function show(Booking $booking)
    {
        Gate::authorize('view', $booking);
        $booking->load('field', 'user', 'payment.media');

        return view('bookings.show', compact('booking'));
    }

    public function pay(PaymentRequest $request, Booking $booking)
    {
        DB::transaction(function () use ($booking) {
            $payment = $booking->payment()->firstOrCreate([]);
            $payment->addMediaFromRequest('proof')->toMediaCollection('proof');
            $booking->update(['status' => Booking::PAID]);
        });

        return back()->with('success', 'Bukti bayar terkirim, menunggu verifikasi admin.');
    }

    public function proof(Booking $booking)
    {
        Gate::authorize('view', $booking);
        $media = $booking->payment?->getFirstMedia('proof');
        abort_unless($media, 404);

        return response()->file($media->getPath());
    }

    public function pdf(Booking $booking)
    {
        Gate::authorize('download', $booking);
        $booking->load('field', 'user');

        return Pdf::loadView('pdf.booking', compact('booking'))->download("{$booking->code}.pdf");
    }
}
