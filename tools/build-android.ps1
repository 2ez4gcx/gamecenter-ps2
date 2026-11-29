# Game Center PS2 core: build LRPS2 (libretro PCSX2) for Android with the patches in ../patches.
# Copyright (C) 2026 Khuong Doan (https://khuongdoan.com/) - GPL-3.0-or-later
#
# Dựng core PS2 cho Android: tải mã LRPS2 ở đúng commit đã thử, áp các bản vá trong patches/, dựng bằng NDK.
# Build the Android core: fetch LRPS2 at the tested commit, apply patches/, build with the NDK.
#
# Cần / needs: git, Android NDK (r28), CMake >= 3.21, Ninja. Chạy được bằng Windows PowerShell 5.1 và pwsh 7 (Linux, macOS).
#   ./tools/build-android.ps1 -Ndk $env:ANDROID_NDK_HOME                  # arm64-v8a (điện thoại / phones)
#   ./tools/build-android.ps1 -Ndk $env:ANDROID_NDK_HOME -Abi x86_64      # máy ảo / emulators
# Kết quả / output: out/<abi>/gamecenter_ps2_libretro_android.so
param(
    [Parameter(Mandatory = $true)][string]$Ndk,
    [ValidateSet('arm64-v8a', 'x86_64')][string]$Abi = 'arm64-v8a',
    # Commit LRPS2 đã thử với các bản vá / LRPS2 commit the patches were tested against
    [string]$Commit = '34e06fccbda3c601ee71dc131050807545855821',
    [string]$Repository = 'https://github.com/libretro/ps2',
    [string]$CMake = 'cmake',
    # Chỉ tải mã và áp bản vá, không dựng / only fetch and patch the source
    [switch]$SourceOnly
)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$source = Join-Path $root 'external/lrps2'
$build = Join-Path $root "external/build/$Abi"
$patches = Get-ChildItem (Join-Path $root 'patches') -Filter '*.patch' | Sort-Object Name

function Invoke-Native([string]$exe, [string[]]$arguments) {
    # git và cmake ghi tiến độ ra stderr; chỉ mã thoát mới quyết định / only the exit code counts
    $ErrorActionPreference = 'Continue'
    & $exe @arguments 2>&1 | ForEach-Object { Write-Host "$_" }
    if ($LASTEXITCODE -ne 0) { throw "$exe $($arguments -join ' ') failed (exit $LASTEXITCODE)" }
}

if (-not (Test-Path (Join-Path $source '.git'))) {
    New-Item -ItemType Directory -Force $source | Out-Null
    Invoke-Native 'git' @('-C', $source, 'init', '-q')
    Invoke-Native 'git' @('-C', $source, 'remote', 'add', 'origin', $Repository)
}
Invoke-Native 'git' @('-C', $source, 'fetch', '--depth', '1', 'origin', $Commit)
# Bỏ mọi sửa đổi cũ rồi áp lại bản vá từ đầu / drop old changes, re-apply patches from scratch
Invoke-Native 'git' @('-C', $source, 'checkout', '--force', '--detach', $Commit)
Invoke-Native 'git' @('-C', $source, 'clean', '-fdq')
foreach ($patch in $patches) {
    Write-Host "Apply $($patch.Name)"
    Invoke-Native 'git' @('-C', $source, 'apply', '--whitespace=nowarn', $patch.FullName)
}
if ($SourceOnly) { return }

$toolchain = Join-Path $Ndk 'build/cmake/android.toolchain.cmake'
if (-not (Test-Path $toolchain)) { throw "Không thấy NDK / NDK not found: $toolchain" }
Invoke-Native $CMake @('-S', $source, '-B', $build, '-G', 'Ninja', "-DCMAKE_TOOLCHAIN_FILE=$toolchain", "-DANDROID_ABI=$Abi",
    '-DANDROID_PLATFORM=android-24', '-DCMAKE_BUILD_TYPE=Release')
Invoke-Native $CMake @('--build', $build)

$strip = Get-ChildItem (Join-Path $Ndk 'toolchains/llvm/prebuilt') -Directory | Select-Object -First 1 |
    ForEach-Object { Join-Path $_.FullName 'bin/llvm-strip' }
if ($env:OS -eq 'Windows_NT') { $strip += '.exe' }
$target = Join-Path $root "out/$Abi"
New-Item -ItemType Directory -Force $target | Out-Null
$output = Join-Path $target 'gamecenter_ps2_libretro_android.so'
Invoke-Native $strip @('--strip-unneeded', '-o', $output, (Join-Path $build 'bin/pcsx2_libretro.so'))
'{0,8:N1} MB  {1}' -f ((Get-Item $output).Length / 1MB), $output
