param([Parameter(Mandatory = $true)][string]$PackageDirectory)
$ErrorActionPreference = "Stop"
$root = (Resolve-Path -LiteralPath $PackageDirectory).Path

foreach ($item in @("ArmorPaint.exe", "BUILD-INFO.txt", "data")) {
    if (-not (Test-Path -LiteralPath (Join-Path $root $item))) { throw "Required package item missing: $item" }
}
$exe = Get-Item (Join-Path $root "ArmorPaint.exe")
if ($exe.Length -lt 100KB) { throw "ArmorPaint.exe is unexpectedly small ($($exe.Length) bytes)." }

$dataFiles = @(Get-ChildItem (Join-Path $root "data") -File -Recurse -ErrorAction SilentlyContinue)
if ($dataFiles.Count -eq 0) { throw "The data directory is empty." }

$info = Get-Content (Join-Path $root "BUILD-INFO.txt") -Raw
if ($info -notmatch "Upstream commit:\s*[0-9a-f]{40}") { throw "BUILD-INFO.txt has no full upstream commit SHA." }

Write-Host "Package validation passed: executable $($exe.Length) bytes; $($dataFiles.Count) data files."
