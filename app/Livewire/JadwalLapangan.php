<?php

namespace App\Livewire;

use App\Models\Booking;
use App\Models\Field;
use App\Services\BookingService;
use Livewire\Attributes\Locked;
use Livewire\Component;

class JadwalLapangan extends Component
{
    #[Locked]
    public int $fieldId;

    public string $date = '';

    public ?int $start = null;

    public int $duration = 1;

    public function mount(Field $field): void
    {
        $this->fieldId = $field->id;
        $this->date = now()->toDateString();
    }

    public function updatedDate(): void
    {
        $this->reset('start');
        $this->resetValidation();
    }

    public function pilih(int $hour): void
    {
        $this->start = $hour;
        $this->resetValidation();
    }

    public function pesan(BookingService $service)
    {
        if (! auth()->check()) {
            return redirect()->route('login');
        }

        abort_unless(auth()->user()->hasRole('pelanggan'), 403);

        $this->validate([
            'date' => ['required', 'date_format:Y-m-d'],
            'start' => ['required', 'integer'],
            'duration' => ['required', 'integer', 'between:1,3'],
        ]);

        $booking = $service->create(
            auth()->user(),
            Field::findOrFail($this->fieldId),
            $this->date,
            $this->start,
            $this->duration,
        );

        session()->flash('success', 'Pesanan dibuat. Unggah bukti bayar dalam 1 jam.');

        return redirect()->route('bookings.show', $booking);
    }

    public function render()
    {
        $field = Field::findOrFail($this->fieldId);
        $valid = (bool) strtotime($this->date);

        $booked = $valid
            ? Booking::active()->where('field_id', $field->id)->whereDate('date', $this->date)->get()
            : collect();

        $slots = [];

        for ($hour = $field->open_hour; $valid && $hour < $field->close_hour; $hour++) {
            $taken = $booked->contains(fn ($b) => $hour >= $b->start_hour && $hour < $b->end_hour);
            $past = now()->parse($this->date)->startOfDay()->addHours($hour)->isPast();
            $slots[$hour] = ! $taken && ! $past;
        }

        return view('livewire.jadwal-lapangan', compact('field', 'slots'));
    }
}
