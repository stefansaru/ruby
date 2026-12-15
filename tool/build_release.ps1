# The release APK, signed with the game's release key, and its install on the phone
# as an update (TODO 52, 2026-12-10). Twin of tool/build_internal.ps1.
#
#   powershell -NoProfile -File tool/build_release.ps1 [-NoInstall] [-Device <serial>] [-WhatIf]
#
# What it does, in order (docs/process/Building.md, "The build scripts"):
#   1. Refuses to build without android/key.properties: android/app/build.gradle.kts then
#      falls back to the debug key and the phone refuses the APK as an update
#      (docs/process/Building.md, "The release key"). The signing config itself is not
#      touched here.
#   2. `flutter build apk --release`, judged by its exit code (a line on stderr is not a
#      failure; see doctor.ps1).
#   3. Prints the APK's path, size and the version of pubspec.yaml.
#   4. When `adb devices` lists exactly one device (or -Device names one), installs with
#      `adb install -r`, which keeps the saved ticks and settings. Never `flutter install`:
#      it uninstalls first and wiped the owner's progress once (2026-11-30).
# -WhatIf prints every command and runs none. Nothing here is a gate: run the five gates
# (doctor.ps1) before a build that goes to the phone.
param(
    [switch]$NoInstall,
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

if (-not (Test-Path 'android/key.properties')) {
    Write-Host 'FAILED: no android/key.properties. The release build would be signed with the'
    Write-Host 'debug key and the phone refuses it as an update (docs/process/Building.md).'
    if (-not $WhatIf) { exit 1 }
}

$version = (Select-String -Path 'pubspec.yaml' -Pattern '^version:\s*(\S+)').Matches[0].Groups[1].Value
Write-Host "Ruby $version, release build"

# The build number is the number of commits (owner, 2026-12-15, "Auto build
# number"): it only grows, so the About screen tells builds apart and Play's
# versionCode grows with every upload; the version name stays in pubspec.yaml.
$build = (git rev-list --count HEAD).Trim()
Invoke-Step "flutter build apk --release --build-number=$build" { flutter build apk --release --build-number=$build }

$apk = 'build/app/outputs/flutter-apk/app-release.apk'
if (Test-Path $apk) {
    $mb = (Get-Item $apk).Length / 1MB
    Write-Host ('APK: {0} ({1:N1} MB)' -f (Resolve-Path $apk), $mb)
} elseif (-not $WhatIf) {
    Write-Host "FAILED: no APK at $apk"
    exit 1
} else {
    Write-Host "APK: $apk (not built: -WhatIf)"
}

if ($NoInstall) { Write-Host 'Not installed (-NoInstall).'; exit 0 }

$adb = Find-Adb
if (-not $adb) {
    Write-Host 'No adb found (not in the Android SDK, not on PATH): not installed.'
    exit 0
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
    exit 0
} elseif ($serials.Count -gt 1) {
    Write-Host "Several devices ($($serials -join ', ')): name one with -Device. Not installed."
    exit 1
} else {
    $target = $serials[0]
}

Invoke-Step "adb -s $target install -r (an update: the saved ticks stay)" {
    & $adb -s $target install -r $apk
}
Write-Host "Installed on $target."
