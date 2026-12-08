@extends('layouts.app')
@section('title', 'Kelola Lapangan')
@section('content')
    <div class="mb-4 flex justify-between">
        <h1 class="text-2xl font-bold">Lapangan</h1>
        <a href="{{ route('admin.fields.create') }}" class="btn btn-primary">Tambah</a>
    </div>
    <div class="card overflow-x-auto">
        <table class="table">
            <thead><tr><th>Nama</th><th>Jenis</th><th>Harga</th><th>Fasilitas</th><th>Aksi</th></tr></thead>
            <tbody>
                @foreach ($fields as $field)
                    <tr>
                        <td>{{ $field->name }}</td>
                        <td>{{ \App\Models\Field::TYPES[$field->type] }}</td>
                        <td>Rp {{ number_format($field->price_per_hour, 0, ',', '.') }}</td>
                        <td>{{ $field->facilities->pluck('name')->join(', ') }}</td>
                        <td class="flex gap-2">
                            <a href="{{ route('admin.fields.edit', $field) }}" class="btn btn-sm btn-outline">Edit</a>
                            <form method="POST" action="{{ route('admin.fields.destroy', $field) }}" onsubmit="return confirm('Hapus lapangan ini?')">
                                @csrf @method('DELETE')
                                <button class="btn btn-sm btn-error">Hapus</button>
                            </form>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>
    <div class="mt-4">{{ $fields->links() }}</div>
@endsection
