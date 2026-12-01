<?php

namespace App\Enums;

enum SecurityFindingStatus: string
{
    case Open = 'open';
    case Fixed = 'fixed';
    case Retest = 'retest';
    case FalsePositive = 'false_positive';

    public function label(): string
    {
        return match ($this) {
            self::Open => 'Open',
            self::Fixed => 'Fixed',
            self::Retest => 'Retest',
            self::FalsePositive => 'False Positive',
        };
    }
}
