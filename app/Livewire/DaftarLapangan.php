<?php

namespace App\Livewire;

use App\Models\Field;
use Livewire\Attributes\Url;
use Livewire\Component;
use Livewire\WithPagination;

class DaftarLapangan extends Component
{
    use WithPagination;

    #[Url]
    public string $search = '';

    #[Url]
    public string $type = '';

    public function updated(): void
    {
        $this->resetPage();
    }

    public function render()
    {
        $fields = Field::with('facilities', 'media')
            ->when($this->search, fn ($q) => $q->where('name', 'like', "%{$this->search}%"))
            ->when($this->type, fn ($q) => $q->where('type', $this->type))
            ->orderBy('name')
            ->paginate(9);

        return view('livewire.daftar-lapangan', compact('fields'));
    }
}
