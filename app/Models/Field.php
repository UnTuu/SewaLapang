<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;
use Spatie\MediaLibrary\HasMedia;
use Spatie\MediaLibrary\InteractsWithMedia;

class Field extends Model implements HasMedia
{
    use InteractsWithMedia, SoftDeletes;

    public const TYPES = ['futsal' => 'Futsal', 'badminton' => 'Badminton'];

    protected $fillable = ['name', 'type', 'price_per_hour', 'description', 'open_hour', 'close_hour'];

    protected function casts(): array
    {
        return ['price_per_hour' => 'integer', 'open_hour' => 'integer', 'close_hour' => 'integer'];
    }

    public function facilities(): BelongsToMany
    {
        return $this->belongsToMany(Facility::class);
    }

    public function bookings(): HasMany
    {
        return $this->hasMany(Booking::class);
    }

    public function registerMediaCollections(): void
    {
        $this->addMediaCollection('photos')->useDisk('public');
    }
}
