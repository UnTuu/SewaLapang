<?php

namespace App\Http\Controllers;

use App\Models\Field;

class FieldController extends Controller
{
    public function index()
    {
        return view('fields.index');
    }

    public function show(Field $field)
    {
        $field->load('facilities', 'media');

        return view('fields.show', compact('field'));
    }
}
