<?php

namespace Database\Seeders;

use App\Models\Facility;
use App\Models\Field;
use App\Models\User;
use Illuminate\Database\Seeder;
use Spatie\Permission\Models\Role;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        Role::findOrCreate('admin');
        Role::findOrCreate('pelanggan');

        foreach (['admin' => 'Administrator', 'pelanggan' => 'Pelanggan Demo'] as $role => $name) {
            $user = User::firstOrCreate(['email' => "{$role}@sewalapang.test"], ['name' => $name, 'password' => 'password']);
            $user->syncRoles($role);
        }

        $facilities = collect(['Parkir', 'Kamar Mandi', 'Kantin', 'Ruang Ganti', 'Wi-Fi'])
            ->map(fn ($name) => Facility::firstOrCreate(['name' => $name]));

        $fields = [
            ['Futsal A', 'futsal', 120000],
            ['Futsal B', 'futsal', 100000],
            ['Badminton 1', 'badminton', 50000],
            ['Badminton 2', 'badminton', 45000],
        ];

        foreach ($fields as [$name, $type, $price]) {
            $field = Field::firstOrCreate(['name' => $name], [
                'type' => $type,
                'price_per_hour' => $price,
                'description' => "Lapangan {$type} indoor dengan penerangan yang baik.",
                'open_hour' => 8,
                'close_hour' => 22,
            ]);
            $field->facilities()->sync($facilities->random(3)->pluck('id'));
        }
    }
}
