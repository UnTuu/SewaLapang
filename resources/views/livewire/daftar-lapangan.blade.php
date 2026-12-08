<div>
    <div class="mb-6 flex flex-col gap-3 sm:flex-row">
        <input type="search" wire:model.live.debounce.300ms="search" class="input grow" placeholder="Cari nama lapangan">
        <select wire:model.live="type" class="select sm:w-48">
            <option value="">Semua jenis</option>
            @foreach (\App\Models\Field::TYPES as $value => $label)
                <option value="{{ $value }}">{{ $label }}</option>
            @endforeach
        </select>
    </div>

    <div class="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
        @forelse ($fields as $field)
            <div class="card" wire:key="field-{{ $field->id }}">
                @if ($field->getFirstMediaUrl('photos'))
                    <img src="{{ $field->getFirstMediaUrl('photos') }}" alt="{{ $field->name }}" class="h-40 w-full object-cover">
                @else
                    <div class="bg-primary/10 text-primary flex h-40 items-center justify-center font-semibold">{{ \App\Models\Field::TYPES[$field->type] }}</div>
                @endif
                <div class="card-body">
                    <h2 class="card-title">{{ $field->name }}</h2>
                    <p class="font-semibold">Rp {{ number_format($field->price_per_hour, 0, ',', '.') }} / jam</p>
                    <div class="flex flex-wrap gap-1">
                        @foreach ($field->facilities as $facility)
                            <span class="badge badge-soft badge-primary">{{ $facility->name }}</span>
                        @endforeach
                    </div>
                    <a href="{{ route('fields.show', $field) }}" class="btn btn-primary mt-3">Lihat Jadwal</a>
                </div>
            </div>
        @empty
            <p>Lapangan tidak ditemukan.</p>
        @endforelse
    </div>

    <div class="mt-6">{{ $fields->links() }}</div>
</div>
