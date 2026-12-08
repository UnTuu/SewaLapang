@extends('layouts.app')
@section('title', $field->name)
@section('content')
    <h1 class="text-2xl font-bold">{{ $field->name }}</h1>
    <p class="mb-4">{{ $field->description }}</p>
    <p class="mb-4 text-sm">Fasilitas: {{ $field->facilities->pluck('name')->join(', ') ?: '-' }}</p>
    <div class="mb-6 flex gap-3 overflow-x-auto">
        @foreach ($field->getMedia('photos') as $photo)
            <img src="{{ $photo->getUrl() }}" alt="{{ $field->name }}" class="h-48 rounded-lg">
        @endforeach
    </div>
    <livewire:jadwal-lapangan :field="$field" />
@endsection
