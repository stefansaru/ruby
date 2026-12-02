# The commit gates, in order. Stops at the first failure.
# See docs/Testing.md for the reason behind each.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

function Invoke-Gate([string]$Name, [scriptblock]$Command) {
    Write-Host "== $Name"
    & $Command
    if ($LASTEXITCODE -ne 0) {
        Write-Host "FAILED: $Name"
        exit 1
    }
}

Invoke-Gate '1/5 flutter analyze' { flutter analyze }
# The tests run once, with coverage: gate 5 reads what they write.
Invoke-Gate '2/5 flutter test (with coverage)' { flutter test --coverage --reporter=failures-only }
Invoke-Gate '3/5 packs are what the generator makes' { dart run tool/generate_cases.dart --dry-run }
Invoke-Gate '4/5 every case: one answer, no guessing' { dart run tool/check_cases.dart }
# Line coverage of lib/engine + lib/gen, generated packs left out, against
# the floor in test/support/coverage_floor.dart (docs/testing/Coverage.md).
Invoke-Gate '5/5 core coverage at or above the floor' { dart run test/support/coverage_floor.dart }

Write-Host 'All gates green.'
