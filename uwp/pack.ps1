param(
  [string]$BuildDir = "build-uwp",
  [string]$Configuration = "Release",
  [string]$OutputDir = "artifacts",
  [string]$Certificate = ""
)
$ErrorActionPreference = "Stop"
cmake --preset uwp-x64 -S app -B $BuildDir
cmake --build $BuildDir --config $Configuration
New-Item -ItemType Directory -Force $OutputDir | Out-Null
$stage = Join-Path $OutputDir "stage"
Remove-Item $stage -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force $stage | Out-Null
Copy-Item (Join-Path $BuildDir "$Configuration/nfsmw.exe") $stage
Get-ChildItem (Join-Path $BuildDir "$Configuration") -Filter "nfsmw_*.dll" | Copy-Item -Destination $stage
Copy-Item "uwp/Package.appxmanifest" $stage
Copy-Item "uwp/assets" $stage -Recurse
$package = Join-Path $OutputDir "NFSMW-Recompiled-uwp.appx"
makeappx pack /d $stage /p $package /o
if ($Certificate) { signtool sign /fd SHA256 /a /f $Certificate $package }
Write-Host "Pacote: $package"
