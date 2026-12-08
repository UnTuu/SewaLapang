<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Facility;
use Illuminate\Http\Request;

class FacilityController extends Controller
{
    public function index()
    {
        $facilities = Facility::withCount('fields')->orderBy('name')->get();

        return view('admin.facilities.index', compact('facilities'));
    }

    public function store(Request $request)
    {
        Facility::create($request->validate(['name' => ['required', 'string', 'max:50', 'unique:facilities,name']]));

        return back()->with('success', 'Fasilitas ditambahkan.');
    }

    public function destroy(Facility $facility)
    {
        $facility->delete();

        return back()->with('success', 'Fasilitas dihapus.');
    }
}
