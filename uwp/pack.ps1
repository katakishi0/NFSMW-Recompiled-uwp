param(
  [string]$BuildDir = "build-uwp",
  [string]$Configuration = "Release",
  [string]$OutputDir = "artifacts",
  [string]$Certificate = ""
)
$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
function Resolve-RepoPath([string]$Path) {
  if ([System.IO.Path]::IsPathRooted($Path)) { return [System.IO.Path]::GetFullPath($Path) }
  return [System.IO.Path]::GetFullPath((Join-Path $RepoRoot $Path))
}

$AppDir = Join-Path $RepoRoot "app"
$SdkDir = Join-Path $RepoRoot "sdk"
$Manifest = Join-Path $RepoRoot "uwp/Package.appxmanifest"
$Assets = Join-Path $RepoRoot "uwp/assets"
$BuildDir = Resolve-RepoPath $BuildDir
$OutputDir = Resolve-RepoPath $OutputDir
$ConfigurationDir = Join-Path $BuildDir $Configuration
$stage = Join-Path $OutputDir "stage"
$package = Join-Path $OutputDir "NFSMW-Recompiled-uwp.appx"

# Keep the CRT mode that already produced a complete UWP module. Forcing /MT
# made the generated nfsmw target abort with 0xc0000409 before packaging.
cmake --preset uwp-x64 -S $AppDir -B $BuildDir "-DREXSDK_DIR=$SdkDir" "-DCMAKE_BUILD_TYPE=$Configuration" "-DNFSMW_EDICION=usa"
cmake --build $BuildDir --config $Configuration --target nfsmw_anfitrion
cmake --build $BuildDir --config $Configuration --target nfsmw

if (-not (Test-Path -LiteralPath (Join-Path $ConfigurationDir "nfsmw.exe") -PathType Leaf)) {
  throw "Executável UWP ausente no staging esperado: $ConfigurationDir/nfsmw.exe"
}
if (-not (Test-Path -LiteralPath $Manifest -PathType Leaf)) {
  throw "Manifesto ausente: $Manifest"
}
foreach ($asset in @("logo-mw.png", "logo-mw-small.png")) {
  $assetPath = Join-Path $Assets $asset
  if (-not (Test-Path -LiteralPath $assetPath -PathType Leaf)) {
    throw "Asset obrigatório ausente: $assetPath"
  }
}
$runtimeDlls = @(Get-ChildItem -LiteralPath $ConfigurationDir -Filter "nfsmw_*.dll" -File)
if ($runtimeDlls.Count -eq 0) {
  throw "Nenhuma DLL nfsmw_*.dll foi produzida em $ConfigurationDir"
}
$rexruntime = Join-Path $ConfigurationDir "rexruntime.dll"
if (-not (Test-Path -LiteralPath $rexruntime -PathType Leaf)) {
  throw "rexruntime.dll ausente em $ConfigurationDir"
}
$crtNames = @("VCRUNTIME140.dll", "VCRUNTIME140_1.dll", "MSVCP140.dll", "MSVCP140_ATOMIC_WAIT.dll")
$crtRoots = @(Get-ChildItem -Path "${env:ProgramFiles}\Microsoft Visual Studio\2022" -Directory -Recurse -ErrorAction SilentlyContinue |
  Where-Object { $_.FullName -match "\\VC\\Redist\\MSVC\\[^\\]+\\x64\\Microsoft\.VC\d+\.CRT$" })
$crtRoot = $crtRoots | Where-Object {
  $root = $_.FullName
  ($crtNames | Where-Object { -not (Test-Path -LiteralPath (Join-Path $root $_) -PathType Leaf) }).Count -eq 0
} | Select-Object -First 1
if (-not $crtRoot) {
  throw "Runtime CRT x64 não encontrado no runner; esperados: $($crtNames -join ', ')"
}

New-Item -ItemType Directory -Force $OutputDir | Out-Null
Remove-Item -LiteralPath $stage -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force $stage | Out-Null
Copy-Item -LiteralPath (Join-Path $ConfigurationDir "nfsmw.exe") -Destination $stage
foreach ($dll in $runtimeDlls) { Copy-Item -LiteralPath $dll.FullName -Destination $stage }
Copy-Item -LiteralPath $rexruntime -Destination $stage
foreach ($crtName in $crtNames) {
  Copy-Item -LiteralPath (Join-Path $crtRoot.FullName $crtName) -Destination $stage
}
foreach ($plugin in @(Get-ChildItem -LiteralPath $ConfigurationDir -File -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -like "rexgpu-xenos*.dll" -or $_.Name -like "rexgpu-xenosd*.dll" })) {
  Copy-Item -LiteralPath $plugin.FullName -Destination $stage
}
Copy-Item -LiteralPath $Manifest -Destination (Join-Path $stage "AppxManifest.xml")
Copy-Item -LiteralPath $Assets -Destination $stage -Recurse

$makeappx = Get-Command makeappx -ErrorAction SilentlyContinue
if (-not $makeappx) { throw "makeappx não encontrado; o empacotamento exige o Windows SDK." }
if ($Certificate) {
  $Certificate = Resolve-RepoPath $Certificate
  if (-not (Test-Path -LiteralPath $Certificate -PathType Leaf)) {
    throw "Certificado não encontrado: $Certificate"
  }
  if (-not (Get-Command signtool -ErrorAction SilentlyContinue)) {
    throw "signtool não encontrado; a assinatura exige o Windows SDK."
  }
}
Remove-Item -LiteralPath $package -Force -ErrorAction SilentlyContinue
& $makeappx.Source pack /d $stage /p $package /o
if (-not (Test-Path -LiteralPath $package -PathType Leaf)) {
  throw "makeappx não produziu o pacote esperado: $package"
}
if ($Certificate) { signtool sign /fd SHA256 /a /f $Certificate $package }
Write-Host "Pacote: $package"
