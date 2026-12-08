@extends('layouts.app')
@section('title', 'Fasilitas')
@section('content')
    <h1 class="mb-4 text-2xl font-bold">Fasilitas</h1>
    <form method="POST" action="{{ route('admin.facilities.store') }}" class="mb-4 flex gap-2">
        @csrf
        <input name="name" class="input grow" placeholder="Nama fasilitas" required>
        <button class="btn btn-primary">Tambah</button>
    </form>
    <div class="card">
        <table class="table">
            <thead><tr><th>Nama</th><th>Dipakai</th><th></th></tr></thead>
            <tbody>
                @foreach ($facilities as $facility)
                    <tr>
                        <td>{{ $facility->name }}</td>
                        <td>{{ $facility->fields_count }} lapangan</td>
                        <td>
                            <form method="POST" action="{{ route('admin.facilities.destroy', $facility) }}" onsubmit="return confirm('Hapus fasilitas ini?')">
                                @csrf @method('DELETE')
                                <button class="btn btn-sm btn-error">Hapus</button>
                            </form>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>
@endsection
