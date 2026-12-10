# An internal build, debug by default or profile with -Profile, for a check on a phone
# or an emulator that does not hold the release-signed game (TODO 52, 2026-12-10). Twin
# of tool/build_release.ps1.
#
#   powershell -NoProfile -File tool/build_internal.ps1 [-Profile] [-Install] [-Device <serial>] [-WhatIf]
#
# What it does, in order (docs/process/Building.md, "The build scripts"):
#   1. `flutter build apk --debug` (or `--profile`), judged by its exit code (a line on
#      stderr is not a failure; see doctor.ps1). A debug build is how the launch screen
#      was checked (APP-UX-021, 2026-12-04); a profile build is for timing.
#   2. Prints the APK's path, size and the version of pubspec.yaml.
#   3. Installs only with -Install, with `adb install -r` on the one device `adb devices`
#      lists (or -Device). Why opt-in: android/app/build.gradle.kts signs debug and profile
#      builds with the debug key, and Android refuses an APK signed with another key as an
#      update of the installed game (INSTALL_FAILED_UPDATE_INCOMPATIBLE). This script never
#      uninstalls: that would wipe the saved ticks and settings. For the owner's phone,
#      which holds the release-signed game, use tool/build_release.ps1.
# -WhatIf prints every command and runs none.
param(
    [switch]$Profile,
    [switch]$Install,
    [string]$Device = '',
    [switch]$WhatIf
)

$ErrorActionPreference = 'Continue'
$PSNativeCommandUseErrorActionPreference = $false
Set-Location (Join-Path $PSScriptRoot '..')

function Invoke-Step([string]$Name, [scriptblock]$Command) {
    Write-Host "== $Name"
    if ($WhatIf) { Write-Host "   would run: $Command"; return }
    $global:LASTEXITCODE = 0
    & $Command 2>&1 | ForEach-Object {
        if ($_ -is [System.Management.Automation.ErrorRecord]) { $_.Exception.Message } else { $_ }
    }
    if ($LASTEXITCODE -ne 0) {
        Write-Host "FAILED: $Name"
        exit 1
    }
}

function Find-Adb {
    $sdk = Join-Path $env:LOCALAPPDATA 'Android\Sdk\platform-tools\adb.exe'
    if (Test-Path $sdk) { return $sdk }
    $onPath = Get-Command adb -ErrorAction SilentlyContinue
    if ($onPath) { return $onPath.Source }
    return $null
}

$mode = if ($Profile) { 'profile' } else { 'debug' }
$version = (Select-String -Path 'pubspec.yaml' -Pattern '^version:\s*(\S+)').Matches[0].Groups[1].Value
Write-Host "Ruby $version, $mode build (signed with the debug key)"

if ($Profile) {
    Invoke-Step 'flutter build apk --profile' { flutter build apk --profile }
} else {
    Invoke-Step 'flutter build apk --debug' { flutter build apk --debug }
}

$apk = "build/app/outputs/flutter-apk/app-$mode.apk"
if (Test-Path $apk) {
    $mb = (Get-Item $apk).Length / 1MB
    Write-Host ('APK: {0} ({1:N1} MB)' -f (Resolve-Path $apk), $mb)
} elseif (-not $WhatIf) {
    Write-Host "FAILED: no APK at $apk"
    exit 1
} else {
    Write-Host "APK: $apk (not built: -WhatIf)"
}

if (-not $Install) {
    Write-Host 'Not installed: add -Install for a device that does not hold the release-signed game.'
    exit 0
}

$adb = Find-Adb
if (-not $adb) {
    Write-Host 'No adb found (not in the Android SDK, not on PATH): not installed.'
    exit 1
}
$serials = @(& $adb devices 2>$null | Select-String -Pattern '^(\S+)\s+device$' |
    ForEach-Object { $_.Matches[0].Groups[1].Value })
if ($Device) {
    if ($serials -notcontains $Device) {
        Write-Host "No device $Device in 'adb devices' (seen: $($serials -join ', ')): not installed."
        exit 1
    }
    $target = $Device
} elseif ($serials.Count -eq 0) {
    Write-Host "No device in 'adb devices': not installed."
    exit 1
} elseif ($serials.Count -gt 1) {
    Write-Host "Several devices ($($serials -join ', ')): name one with -Device. Not installed."
    exit 1
} else {
    $target = $serials[0]
}

Invoke-Step "adb -s $target install -r (refused when the installed game has another key)" {
    & $adb -s $target install -r $apk
}
Write-Host "Installed on $target."
