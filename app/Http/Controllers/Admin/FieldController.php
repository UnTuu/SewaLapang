<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Http\Requests\FieldRequest;
use App\Models\Facility;
use App\Models\Field;
use Illuminate\Support\Arr;

class FieldController extends Controller
{
    public function index()
    {
        $fields = Field::with('facilities')->latest()->paginate(10);

        return view('admin.fields.index', compact('fields'));
    }

    public function create()
    {
        return $this->form(new Field(['open_hour' => 8, 'close_hour' => 22]));
    }

    public function store(FieldRequest $request)
    {
        return $this->save($request, new Field);
    }

    public function edit(Field $field)
    {
        return $this->form($field);
    }

    public function update(FieldRequest $request, Field $field)
    {
        return $this->save($request, $field);
    }

    public function destroy(Field $field)
    {
        $field->delete();

        return back()->with('success', 'Lapangan dihapus.');
    }

    private function form(Field $field)
    {
        return view('admin.fields.form', ['field' => $field, 'facilities' => Facility::orderBy('name')->get()]);
    }

    private function save(FieldRequest $request, Field $field)
    {
        $data = $request->validated();
        $field->fill(Arr::except($data, ['facilities', 'photos']))->save();
        $field->facilities()->sync($data['facilities'] ?? []);

        foreach ($request->file('photos', []) as $photo) {
            $field->addMedia($photo)->toMediaCollection('photos');
        }

        return redirect()->route('admin.fields.index')->with('success', 'Lapangan disimpan.');
    }
}
