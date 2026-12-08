@extends('layouts.app')
@section('title', 'Daftar')
@section('content')
<div class="card mx-auto max-w-md">
    <form method="POST" action="{{ route('register') }}" class="card-body gap-4">
        @csrf
        <h1 class="text-2xl font-bold">Daftar Pelanggan</h1>
        <input type="text" name="name" value="{{ old('name') }}" class="input w-full" placeholder="Nama" required>
        <input type="email" name="email" value="{{ old('email') }}" class="input w-full" placeholder="Email" required>
        <input type="password" name="password" class="input w-full" placeholder="Password (min. 8)" required>
        <input type="password" name="password_confirmation" class="input w-full" placeholder="Ulangi password" required>
        <button class="btn btn-primary">Daftar</button>
    </form>
</div>
@endsection
