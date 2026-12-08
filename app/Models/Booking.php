<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasOne;
use Spatie\Activitylog\LogOptions;
use Spatie\Activitylog\Traits\LogsActivity;

class Booking extends Model
{
    use LogsActivity;

    public const PENDING = 'menunggu';
    public const PAID = 'dibayar';
    public const CONFIRMED = 'dikonfirmasi';
    public const CANCELLED = 'dibatalkan';

    public const STATUSES = [self::PENDING, self::PAID, self::CONFIRMED, self::CANCELLED];

    protected $fillable = ['code', 'user_id', 'field_id', 'date', 'start_hour', 'end_hour', 'total', 'status'];

    protected function casts(): array
    {
        return ['date' => 'date', 'start_hour' => 'integer', 'end_hour' => 'integer', 'total' => 'integer'];
    }

    public function getActivitylogOptions(): LogOptions
    {
        return LogOptions::defaults()->logOnly(['status'])->logOnlyDirty()->dontSubmitEmptyLogs();
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function field(): BelongsTo
    {
        return $this->belongsTo(Field::class)->withTrashed();
    }

    public function payment(): HasOne
    {
        return $this->hasOne(Payment::class);
    }

    public function scopeActive(Builder $query): Builder
    {
        return $query->where('status', '!=', self::CANCELLED);
    }

    public function scopeOverlapping(Builder $query, int $start, int $end): Builder
    {
        return $query->where('start_hour', '<', $end)->where('end_hour', '>', $start);
    }

    public function timeRange(): string
    {
        return sprintf('%02d.00 - %02d.00', $this->start_hour, $this->end_hour);
    }

    public function badge(): string
    {
        return match ($this->status) {
            self::PENDING => 'badge-warning',
            self::PAID => 'badge-info',
            self::CONFIRMED => 'badge-success',
            default => 'badge-error',
        };
    }
}
