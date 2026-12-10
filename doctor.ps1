# The commit gates, in order. Stops at the first failure.
# See docs/Testing.md for the reason behind each.
#
# A gate is judged by its exit code only, as doctor.sh does (2026-12-10, TODO 276):
# `dart run` writes "Running build hooks" on stderr, and with $ErrorActionPreference
# 'Stop' PowerShell took that line for a failure while every pack was unchanged.
# Stderr is merged into the output as plain text, so nothing is lost and nothing stops.
$ErrorActionPreference = 'Continue'
$PSNativeCommandUseErrorActionPreference = $false
Set-Location $PSScriptRoot

# A tool that is not on PATH leaves no exit code behind, so it is checked once here.
foreach ($tool in 'flutter', 'dart') {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
        Write-Host "FAILED: $tool is not on PATH"
        exit 1
    }
}

function Invoke-Gate([string]$Name, [scriptblock]$Command) {
    Write-Host "== $Name"
    $global:LASTEXITCODE = 0
    & $Command 2>&1 | ForEach-Object {
        if ($_ -is [System.Management.Automation.ErrorRecord]) { $_.Exception.Message } else { $_ }
    }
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
