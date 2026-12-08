@extends('layouts.app')
@section('title', 'Kelola Pesanan')
@section('content')
    <h1 class="mb-4 text-2xl font-bold">Pesanan</h1>
    <form method="GET" class="mb-4">
        <select name="status" class="select sm:w-56" onchange="this.form.submit()">
            <option value="">Semua status</option>
            @foreach (\App\Models\Booking::STATUSES as $status)
                <option value="{{ $status }}" @selected(request('status') === $status)>{{ $status }}</option>
            @endforeach
        </select>
    </form>
    <div class="card overflow-x-auto">
        <table class="table">
            <thead><tr><th>Kode</th><th>Pelanggan</th><th>Lapangan</th><th>Jadwal</th><th>Status</th><th>Aksi</th></tr></thead>
            <tbody>
                @foreach ($bookings as $booking)
                    <tr>
                        <td><a href="{{ route('bookings.show', $booking) }}" class="link">{{ $booking->code }}</a></td>
                        <td>{{ $booking->user->name }}</td>
                        <td>{{ $booking->field->name }}</td>
                        <td>{{ $booking->date->format('d/m/Y') }}, {{ $booking->timeRange() }}</td>
                        <td><span class="badge {{ $booking->badge() }}">{{ $booking->status }}</span></td>
                        <td class="flex gap-2">
                            @if ($booking->status === \App\Models\Booking::PAID)
                                @foreach ([\App\Models\Booking::CONFIRMED => ['Konfirmasi', 'btn-success'], \App\Models\Booking::CANCELLED => ['Tolak', 'btn-error']] as $status => [$label, $class])
                                    <form method="POST" action="{{ route('admin.bookings.update', $booking) }}">
                                        @csrf @method('PATCH')
                                        <input type="hidden" name="status" value="{{ $status }}">
                                        <button class="btn btn-sm {{ $class }}">{{ $label }}</button>
                                    </form>
                                @endforeach
                            @endif
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>
    <div class="mt-4">{{ $bookings->links() }}</div>
@endsection
