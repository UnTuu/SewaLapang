<!DOCTYPE html>
<html lang="id" data-theme="light">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>@yield('title', 'SewaLapang') - SewaLapang</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    @livewireStyles
</head>
<body class="min-h-screen bg-base-200">
    @php
        $menu = [];
        if (auth()->user()?->hasRole('admin')) {
            $menu = ['admin.dashboard' => 'Dashboard', 'admin.fields.index' => 'Lapangan', 'admin.facilities.index' => 'Fasilitas', 'admin.bookings.index' => 'Pesanan', 'admin.history' => 'Riwayat'];
        } else {
            $menu = ['home' => 'Beranda'];
            if (auth()->check()) {
                $menu['bookings.index'] = 'Pesanan Saya';
            }
        }
    @endphp

    <header x-data="{ open: false }" class="bg-base-100 shadow-sm">
        <div class="mx-auto flex max-w-6xl flex-wrap items-center gap-3 px-4 py-3">
            <a href="{{ route('home') }}" class="text-primary mr-auto text-xl font-bold">SewaLapang</a>
            <button type="button" class="btn btn-text md:hidden" @click="open = !open">Menu</button>
            <nav class="w-full flex-col gap-2 md:flex md:w-auto md:flex-row md:items-center" :class="open ? 'flex' : 'hidden'">
                @foreach ($menu as $route => $label)
                    <a href="{{ route($route) }}" class="btn btn-sm {{ request()->routeIs($route) ? 'btn-primary' : 'btn-text' }}">{{ $label }}</a>
                @endforeach
                @auth
                    <form method="POST" action="{{ route('logout') }}">
                        @csrf
                        <button class="btn btn-sm btn-outline btn-error w-full">Keluar</button>
                    </form>
                @else
                    <a href="{{ route('login') }}" class="btn btn-sm btn-text">Masuk</a>
                    <a href="{{ route('register') }}" class="btn btn-sm btn-primary">Daftar</a>
                @endauth
            </nav>
        </div>
    </header>

    <main class="mx-auto max-w-6xl px-4 py-8">
        @if (session('success'))
            <div class="alert alert-soft alert-success mb-6" x-data="{ show: true }" x-show="show" x-init="setTimeout(() => show = false, 5000)">{{ session('success') }}</div>
        @endif
        @if ($errors->any())
            <div class="alert alert-soft alert-error mb-6">{{ $errors->first() }}</div>
        @endif
        @yield('content')
    </main>

    @livewireScriptConfig
</body>
</html>
