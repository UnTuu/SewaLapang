# SewaLapang

Aplikasi reservasi lapangan futsal dan badminton. Tugas UAS Framework Programming.

## Teknologi
Laravel 12, Blade, Tailwind CSS 4, FlyonUI, Alpine.js (bawaan Livewire), MySQL.

## Daftar Paket

| Paket / fitur | Fungsi | Halaman | File utama |
|---|---|---|---|
| Laravel Fortify | Login dan registrasi | /login, /register | app/Providers/FortifyServiceProvider.php |
| Spatie Permission | Role admin dan pelanggan | /admin/* | routes/web.php |
| Livewire | Pencarian dan jadwal tanpa muat ulang | /, /lapangan/{id} | app/Livewire |
| Spatie Media Library | Foto lapangan dan bukti bayar | /admin/fields, /pesanan/{id} | app/Models/Field.php, Payment.php |
| Spatie Activitylog | Riwayat perubahan status | /admin/riwayat | app/Models/Booking.php |
| DomPDF | Bukti reservasi PDF | /pesanan/{id}/pdf | app/Http/Controllers/BookingController.php |
| Notification + Queue | Email status pesanan | latar belakang | app/Notifications |
| Scheduler | Batalkan pesanan belum dibayar | latar belakang | routes/console.php |
| Debugbar | Memantau query saat pengembangan | semua halaman | composer.json |

## Alur Status
menunggu → dibayar → dikonfirmasi atau dibatalkan. Pesanan `menunggu` lebih dari 1 jam dibatalkan otomatis.
