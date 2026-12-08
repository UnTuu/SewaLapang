@extends('layouts.app')
@section('title', $booking->code)
@section('content')
<div class="card mx-auto max-w-xl">
    <div class="card-body gap-3">
        <h1 class="text-2xl font-bold">{{ $booking->code }}</h1>
        <span class="badge {{ $booking->badge() }}">{{ $booking->status }}</span>
        <p>Pemesan: {{ $booking->user->name }}</p>
        <p>Lapangan: {{ $booking->field->name }}</p>
        <p>Jadwal: {{ $booking->date->translatedFormat('l, d F Y') }}, {{ $booking->timeRange() }}</p>
        <p class="font-bold">Total: Rp {{ number_format($booking->total, 0, ',', '.') }}</p>

        @can('pay', $booking)
            <form method="POST" action="{{ route('bookings.pay', $booking) }}" enctype="multipart/form-data" class="flex flex-col gap-3">
                @csrf
                <p class="text-sm">Unggah bukti bayar sebelum {{ $booking->created_at->addHour()->format('H.i') }}.</p>
                <input type="file" name="proof" accept="image/jpeg,image/png" class="input" required>
                <button class="btn btn-primary">Kirim Bukti</button>
            </form>
        @endcan

        @if ($booking->payment?->getFirstMedia('proof'))
            <a href="{{ route('bookings.proof', $booking) }}" target="_blank" class="link">Lihat bukti bayar</a>
        @endif

        @can('download', $booking)
            <a href="{{ route('bookings.pdf', $booking) }}" class="btn btn-primary">Unduh Bukti Reservasi (PDF)</a>
        @endcan
    </div>
</div>
@endsection
