@extends('layouts.app')
@section('title', 'Dashboard')
@section('content')
    <h1 class="mb-4 text-2xl font-bold">Dashboard Admin</h1>
    <div class="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        @foreach ($stats as $label => $value)
            <div class="card"><div class="card-body"><p class="text-sm">{{ $label }}</p><p class="text-2xl font-bold">{{ $value }}</p></div></div>
        @endforeach
    </div>
    <div class="card mt-6">
        <div class="card-body gap-3">
            <h2 class="card-title">Pesanan per status</h2>
            @foreach (\App\Models\Booking::STATUSES as $status)
                <div class="flex items-center gap-3">
                    <span class="w-28 text-sm">{{ $status }}</span>
                    <div class="bg-base-200 h-4 grow rounded">
                        <div class="bg-primary h-4 rounded" style="width: {{ $chart->sum() ? round(($chart[$status] ?? 0) / $chart->sum() * 100) : 0 }}%"></div>
                    </div>
                    <span class="w-8 text-right">{{ $chart[$status] ?? 0 }}</span>
                </div>
            @endforeach
        </div>
    </div>
@endsection
