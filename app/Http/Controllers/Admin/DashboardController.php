<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Booking;
use App\Models\Field;
use Spatie\Activitylog\Models\Activity;

class DashboardController extends Controller
{
    public function index()
    {
        $stats = [
            'Lapangan' => Field::count(),
            'Total pesanan' => Booking::count(),
            'Perlu verifikasi' => Booking::where('status', Booking::PAID)->count(),
            'Pendapatan' => 'Rp '.number_format(Booking::where('status', Booking::CONFIRMED)->sum('total'), 0, ',', '.'),
        ];

        $chart = Booking::query()
            ->selectRaw('status, count(*) as total')
            ->groupBy('status')
            ->pluck('total', 'status');

        return view('admin.dashboard', compact('stats', 'chart'));
    }

    public function history()
    {
        $activities = Activity::with('causer', 'subject')->latest('id')->paginate(15);

        return view('admin.history', compact('activities'));
    }
}
