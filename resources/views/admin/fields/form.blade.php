@extends('layouts.app')
@section('title', 'Form Lapangan')
@section('content')
<div class="card mx-auto max-w-xl">
    <form method="POST" action="{{ $field->exists ? route('admin.fields.update', $field) : route('admin.fields.store') }}" enctype="multipart/form-data" class="card-body gap-4">
        @csrf
        @if ($field->exists) @method('PUT') @endif
        <label>Nama<input name="name" value="{{ old('name', $field->name) }}" class="input w-full" required></label>
        <label>Jenis
            <select name="type" class="select w-full">
                @foreach (\App\Models\Field::TYPES as $value => $label)
                    <option value="{{ $value }}" @selected(old('type', $field->type) === $value)>{{ $label }}</option>
                @endforeach
            </select>
        </label>
        <label>Harga per jam<input type="number" name="price_per_hour" value="{{ old('price_per_hour', $field->price_per_hour) }}" class="input w-full" required></label>
        <label>Jam buka<input type="number" name="open_hour" min="0" max="23" value="{{ old('open_hour', $field->open_hour) }}" class="input w-full" required></label>
        <label>Jam tutup<input type="number" name="close_hour" min="1" max="24" value="{{ old('close_hour', $field->close_hour) }}" class="input w-full" required></label>
        <label>Deskripsi<textarea name="description" class="textarea w-full">{{ old('description', $field->description) }}</textarea></label>
        <div class="flex flex-wrap gap-3">
            @foreach ($facilities as $facility)
                <label class="flex items-center gap-2">
                    <input type="checkbox" name="facilities[]" value="{{ $facility->id }}" class="checkbox checkbox-primary"
                        @checked(in_array($facility->id, old('facilities', $field->facilities->pluck('id')->all())))>
                    {{ $facility->name }}
                </label>
            @endforeach
        </div>
        <label>Foto (maks. 5, 2 MB)<input type="file" name="photos[]" multiple accept="image/*" class="input w-full"></label>
        <button class="btn btn-primary">Simpan</button>
    </form>
</div>
@endsection
