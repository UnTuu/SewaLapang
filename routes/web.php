<?php

use App\Http\Controllers\Admin;
use App\Http\Controllers\BookingController;
use App\Http\Controllers\FieldController;
use Illuminate\Support\Facades\Route;

Route::get('/', [FieldController::class, 'index'])->name('home');
Route::get('/lapangan/{field}', [FieldController::class, 'show'])->name('fields.show');

Route::middleware('auth')->group(function () {
    Route::get('/beranda', fn () => redirect()->route(auth()->user()->hasRole('admin') ? 'admin.dashboard' : 'home'));
    Route::get('/pesanan/{booking}', [BookingController::class, 'show'])->name('bookings.show');
    Route::get('/pesanan/{booking}/bukti', [BookingController::class, 'proof'])->name('bookings.proof');
    Route::get('/pesanan/{booking}/pdf', [BookingController::class, 'pdf'])->name('bookings.pdf');
});

Route::middleware(['auth', 'role:pelanggan'])->group(function () {
    Route::get('/pesanan', [BookingController::class, 'index'])->name('bookings.index');
    Route::post('/pesanan/{booking}/bayar', [BookingController::class, 'pay'])->name('bookings.pay');
});

Route::middleware(['auth', 'role:admin'])->prefix('admin')->name('admin.')->group(function () {
    Route::get('/dashboard', [Admin\DashboardController::class, 'index'])->name('dashboard');
    Route::get('/riwayat', [Admin\DashboardController::class, 'history'])->name('history');
    Route::resource('fields', Admin\FieldController::class)->except('show');
    Route::resource('facilities', Admin\FacilityController::class)->only('index', 'store', 'destroy');
    Route::resource('bookings', Admin\BookingController::class)->only('index', 'update');
});
