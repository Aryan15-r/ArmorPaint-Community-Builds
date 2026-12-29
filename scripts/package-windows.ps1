param(
    [Parameter(Mandatory = $true)][string]$UpstreamDirectory,
    [Parameter(Mandatory = $true)][string]$OutputDirectory
)
$ErrorActionPreference = "Stop"

$upstream = (Resolve-Path -LiteralPath $UpstreamDirectory).Path
$build = Join-Path $upstream "build"
$out = Join-Path $build "out"
$data = Join-Path $out "data"

foreach ($required in @($out, $data)) {
    if (-not (Test-Path -LiteralPath $required)) { throw "Required upstream output missing: $required" }
}

$candidates = @(
    (Join-Path $build "x64\Release\ArmorPaint.exe"),
    (Join-Path $build "Release\ArmorPaint.exe"),
    (Join-Path $out "ArmorPaint.exe")
)
$exe = $candidates | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
if (-not $exe) {
    $found = Get-ChildItem $build -Filter ArmorPaint.exe -Recurse -ErrorAction SilentlyContinue |
        Select-Object -First 5 -ExpandProperty FullName
    throw "ArmorPaint.exe not found. Candidate search results: $($found -join '; ')"
}
if ((Get-Item $exe).Length -eq 0) { throw "ArmorPaint.exe is empty." }

if (Test-Path $OutputDirectory) { Remove-Item $OutputDirectory -Recurse -Force }
New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
$stage = Join-Path $OutputDirectory "ArmorPaint"
New-Item -ItemType Directory -Path $stage -Force | Out-Null

# The upstream build exports runtime assets to build/out/data.
Copy-Item (Join-Path $out "*") -Destination $stage -Recurse -Force
Copy-Item -LiteralPath $exe -Destination (Join-Path $stage "ArmorPaint.exe") -Force

# Include DLLs emitted beside the compiled executable, when present.
Get-ChildItem (Split-Path -Parent $exe) -Filter "*.dll" -File -ErrorAction SilentlyContinue |
    ForEach-Object { Copy-Item -LiteralPath $_.FullName -Destination $stage -Force }

$utc = [DateTime]::UtcNow.ToString("yyyy-MM-ddTHH:mm:ssZ")
$info = @"
ArmorPaint Community Build
==========================
Product: ArmorPaint
Platform: Windows x64
Configuration: Release
Upstream repository: https://github.com/armory3d/armorpaint
Upstream ref: $env:UPSTREAM_REF
Upstream commit: $env:UPSTREAM_SHA
Build timestamp (UTC): $utc
Workflow run: $env:GITHUB_SERVER_URL/$env:GITHUB_REPOSITORY/actions/runs/$env:GITHUB_RUN_ID

Unofficial community build. Not affiliated with or endorsed by the ArmorPaint developers.
Official website: https://armorpaint.org
"@
Set-Content -LiteralPath (Join-Path $stage "BUILD-INFO.txt") -Value $info -Encoding UTF8

& (Join-Path $PSScriptRoot "verify-build.ps1") -PackageDirectory $stage
if ($LASTEXITCODE -and $LASTEXITCODE -ne 0) { throw "Package validation failed." }

$zip = Join-Path $OutputDirectory "ArmorPaint-Windows-x64.zip"
Compress-Archive -Path (Join-Path $stage "*") -DestinationPath $zip -CompressionLevel Optimal -Force
if (-not (Test-Path $zip) -or (Get-Item $zip).Length -eq 0) { throw "ZIP archive is missing or empty." }

Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [System.IO.Compression.ZipFile]::OpenRead($zip)
try {
    $entries = @($archive.Entries | ForEach-Object { $_.FullName })
    if ($entries -notcontains "ArmorPaint.exe") { throw "ZIP does not contain ArmorPaint.exe at its root." }
    if (-not ($entries | Where-Object { $_ -like "data/*" })) { throw "ZIP does not contain data/ assets." }
    if ($entries -notcontains "BUILD-INFO.txt") { throw "ZIP does not contain BUILD-INFO.txt." }
} finally { $archive.Dispose() }

Write-Host "Validated portable package: $zip"
