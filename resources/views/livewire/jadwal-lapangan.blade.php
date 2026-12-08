<div class="card" wire:poll.10s>
    <div class="card-body gap-4">
        <label class="flex flex-col gap-1 sm:w-64">
            <span class="font-semibold">Tanggal</span>
            <input type="date" wire:model.live="date" class="input" min="{{ now()->toDateString() }}" max="{{ now()->addDays(30)->toDateString() }}">
        </label>

        <div class="grid grid-cols-3 gap-2 sm:grid-cols-5 lg:grid-cols-7">
            @foreach ($slots as $hour => $free)
                <button type="button" wire:key="slot-{{ $hour }}" wire:click="pilih({{ $hour }})" @disabled(! $free)
                    class="btn {{ $start === $hour ? 'btn-primary' : 'btn-outline' }}">
                    {{ sprintf('%02d.00', $hour) }}
                </button>
            @endforeach
        </div>

        <label class="flex flex-col gap-1 sm:w-64">
            <span class="font-semibold">Durasi</span>
            <select wire:model.live="duration" class="select">
                <option value="1">1 jam</option>
                <option value="2">2 jam</option>
                <option value="3">3 jam</option>
            </select>
        </label>

        @error('slot') <div class="alert alert-soft alert-error">{{ $message }}</div> @enderror
        @error('start') <div class="alert alert-soft alert-error">Pilih jam mulai.</div> @enderror

        @if ($start !== null)
            <p>Mulai {{ sprintf('%02d.00', $start) }}, total <b>Rp {{ number_format($field->price_per_hour * $duration, 0, ',', '.') }}</b></p>
        @endif

        <button type="button" wire:click="pesan" wire:loading.attr="disabled" class="btn btn-primary sm:w-64">Pesan Sekarang</button>
    </div>
</div>
