@extends('layouts.app')
@section('title', 'Riwayat')
@section('content')
    <h1 class="mb-4 text-2xl font-bold">Riwayat Perubahan Status</h1>
    <div class="card overflow-x-auto">
        <table class="table">
            <thead><tr><th>Waktu</th><th>Pelaku</th><th>Pesanan</th><th>Aksi</th><th>Status</th></tr></thead>
            <tbody>
                @foreach ($activities as $activity)
                    <tr>
                        <td>{{ $activity->created_at->format('d/m/Y H:i') }}</td>
                        <td>{{ $activity->causer?->name ?? 'Sistem' }}</td>
                        <td>{{ $activity->subject?->code ?? '-' }}</td>
                        <td>{{ $activity->event }}</td>
                        <td>{{ data_get($activity->properties, 'old.status', '-') }} &rarr; {{ data_get($activity->properties, 'attributes.status', '-') }}</td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>
    <div class="mt-4">{{ $activities->links() }}</div>
@endsection
