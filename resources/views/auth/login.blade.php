@extends('layouts.app')
@section('title', 'Masuk')
@section('content')
<div class="card mx-auto max-w-md">
    <form method="POST" action="{{ route('login') }}" class="card-body gap-4">
        @csrf
        <h1 class="text-2xl font-bold">Masuk</h1>
        <input type="email" name="email" value="{{ old('email') }}" class="input w-full" placeholder="Email" required autofocus>
        <input type="password" name="password" class="input w-full" placeholder="Password" required>
        <button class="btn btn-primary">Masuk</button>
        <a href="{{ route('register') }}" class="link text-center">Belum punya akun? Daftar</a>
    </form>
</div>
@endsection
