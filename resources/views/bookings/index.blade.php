@extends('layouts.app')
@section('title', 'Pesanan Saya')
@section('content')
    <h1 class="mb-4 text-2xl font-bold">Pesanan Saya</h1>
    <div class="card overflow-x-auto">
        <table class="table">
            <thead><tr><th>Kode</th><th>Lapangan</th><th>Jadwal</th><th>Status</th><th></th></tr></thead>
            <tbody>
                @forelse ($bookings as $booking)
                    <tr>
                        <td>{{ $booking->code }}</td>
                        <td>{{ $booking->field->name }}</td>
                        <td>{{ $booking->date->format('d/m/Y') }}, {{ $booking->timeRange() }}</td>
                        <td><span class="badge {{ $booking->badge() }}">{{ $booking->status }}</span></td>
                        <td><a href="{{ route('bookings.show', $booking) }}" class="link">Detail</a></td>
                    </tr>
                @empty
                    <tr><td colspan="5">Belum ada pesanan.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
    <div class="mt-4">{{ $bookings->links() }}</div>
@endsection
