<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <style>
        body { font-family: DejaVu Sans, sans-serif; font-size: 13px; }
        h1 { color: #059669; }
        table { width: 100%; border-collapse: collapse; }
        td { border: 1px solid #ccc; padding: 8px; }
    </style>
</head>
<body>
    <h1>SewaLapang</h1>
    <p>Bukti Reservasi</p>
    <table>
        <tr><td>Kode</td><td>{{ $booking->code }}</td></tr>
        <tr><td>Pemesan</td><td>{{ $booking->user->name }}</td></tr>
        <tr><td>Lapangan</td><td>{{ $booking->field->name }}</td></tr>
        <tr><td>Tanggal</td><td>{{ $booking->date->translatedFormat('l, d F Y') }}</td></tr>
        <tr><td>Jam</td><td>{{ $booking->timeRange() }}</td></tr>
        <tr><td>Total</td><td>Rp {{ number_format($booking->total, 0, ',', '.') }}</td></tr>
        <tr><td>Status</td><td>{{ $booking->status }}</td></tr>
    </table>
</body>
</html>
