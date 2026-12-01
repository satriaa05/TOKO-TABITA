<?php

namespace App\Services\Security\Contracts;

use App\Models\SecurityScan;
use App\Models\SecurityScanTarget;
use App\Services\Security\SecurityScanService;

interface SecurityCheck
{
    public function code(): string;

    public function name(): string;

    public function run(SecurityScan $scan, SecurityScanTarget $target, SecurityScanService $scanner): void;
}
