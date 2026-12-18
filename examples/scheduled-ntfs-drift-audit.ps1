<#
.SYNOPSIS
    Example Windows Task Scheduler weekly NTFS permission drift audit using AccessLens CLI.
#>
param(
    [string]$SharePath = "\\FS01\Shares",
    [string]$OutDir = "C:\Audits\AccessLens",
    [int]$MaxDepth = 8
)

$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$baseline = Join-Path $OutDir "baseline.accesslens.json"
$current  = Join-Path $OutDir "current.accesslens.json"
$auditHtml = Join-Path $OutDir "audit-latest.html"
$driftHtml = Join-Path $OutDir "drift-latest.html"

& .\accesslens.exe scan --path $SharePath --depth $MaxDepth --out-json $current --out-html $auditHtml --fail-on-risk high
$scanExit = $LASTEXITCODE
Write-Output "AccessLens scan exit code: $scanExit"

if (-not (Test-Path $baseline)) {
    Copy-Item $current $baseline
    Write-Output "Initialized baseline snapshot at $baseline"
    exit $scanExit
}

& .\accesslens.exe diff --baseline $baseline --current $current --out-html $driftHtml --fail-on-drift
$diffExit = $LASTEXITCODE
Write-Output "AccessLens diff exit code: $diffExit"

if ($diffExit -eq 2 -or $scanExit -eq 2) {
    exit 2
}
exit ([Math]::Max($scanExit, $diffExit))
