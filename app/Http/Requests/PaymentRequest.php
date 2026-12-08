<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class PaymentRequest extends FormRequest
{
    public function authorize(): bool
    {
        return $this->user()->can('pay', $this->route('booking'));
    }

    public function rules(): array
    {
        return ['proof' => ['required', 'image', 'mimes:jpg,jpeg,png', 'max:2048']];
    }
}
