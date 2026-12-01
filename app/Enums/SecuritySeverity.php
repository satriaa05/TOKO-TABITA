<?php

namespace App\Enums;

enum SecuritySeverity: string
{
    case Critical = 'critical';
    case High = 'high';
    case Medium = 'medium';
    case Low = 'low';
    case Info = 'info';

    public function label(): string
    {
        return match ($this) {
            self::Critical => 'Critical',
            self::High => 'High',
            self::Medium => 'Medium',
            self::Low => 'Low',
            self::Info => 'Info',
        };
    }

    public function badgeClass(): string
    {
        return match ($this) {
            self::Critical => 'text-bg-dark border border-danger',
            self::High => 'text-bg-danger',
            self::Medium => 'text-bg-warning',
            self::Low => 'text-bg-primary',
            self::Info => 'text-bg-secondary',
        };
    }

    public static function ordered(): array
    {
        return [self::Critical, self::High, self::Medium, self::Low, self::Info];
    }
}
