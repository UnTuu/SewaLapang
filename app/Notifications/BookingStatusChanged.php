<?php

namespace App\Notifications;

use App\Models\Booking;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class BookingStatusChanged extends Notification implements ShouldQueue
{
    use Queueable;

    public function __construct(public Booking $booking)
    {
    }

    public function via(object $notifiable): array
    {
        return ['mail'];
    }

    public function toMail(object $notifiable): MailMessage
    {
        return (new MailMessage)
            ->subject("Pesanan {$this->booking->code}: {$this->booking->status}")
            ->greeting("Halo {$notifiable->name},")
            ->line("Status pesanan Anda sekarang: {$this->booking->status}.")
            ->line("Lapangan: {$this->booking->field->name}")
            ->line('Jadwal: '.$this->booking->date->translatedFormat('d F Y').', '.$this->booking->timeRange())
            ->action('Lihat Pesanan', route('bookings.show', $this->booking));
    }
}
