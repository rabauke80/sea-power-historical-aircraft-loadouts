[CmdletBinding()]
param(
  [string]$RepoRoot = "",
  [string]$StreamingAssetsDir = "C:\Program Files (x86)\Steam\steamapps\common\Sea Power\Sea Power_Data\StreamingAssets",
  [string]$ModSlug = "rubbeldiekatz_historical_aircraft_loadouts",
  [switch]$SkipValidate,
  [switch]$Clean
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($RepoRoot)) { $RepoRoot = Split-Path -Parent $PSScriptRoot }

if ($ModSlug -in @("original", "user", "")) {
  throw "Refusing to target protected StreamingAssets folder '$ModSlug'."
}
if (-not (Test-Path $StreamingAssetsDir)) {
  throw "Sea Power StreamingAssets folder not found at: $StreamingAssetsDir"
}

$destDir = Join-Path $StreamingAssetsDir $ModSlug

if ($Clean) {
  if (Test-Path $destDir) {
    Remove-Item -Recurse -Force $destDir
    Write-Host "Removed local mod folder: $destDir" -ForegroundColor Yellow
  } else {
    Write-Host "Local mod folder already absent: $destDir" -ForegroundColor Gray
  }
  exit 0
}

if (-not $SkipValidate) {
  & (Join-Path $PSScriptRoot "validate_mod.ps1") -RepoRoot $RepoRoot -SeaPowerOriginal (Join-Path $StreamingAssetsDir "original")
  if ($LASTEXITCODE -ne 0) {
    throw "Validation failed; aborting sync to game."
  }
}

$srcDir = Join-Path $RepoRoot "mod"
if (-not (Test-Path $srcDir)) {
  throw "Source mod folder not found at: $srcDir"
}

if (-not (Test-Path $destDir)) {
  New-Item -ItemType Directory -Path $destDir -Force | Out-Null
}

# Mirror ONLY clean mod payload, excluding .gitkeep
& robocopy $srcDir $destDir /MIR /XF ".gitkeep" /NFL /NDL /NJH /NJS /NP | Out-Null
$rc = $LASTEXITCODE
if ($rc -ge 8) {
  throw "robocopy failed with exit code $rc"
}

Write-Host "Synced clean mod payload to: $destDir" -ForegroundColor Green
Get-ChildItem $destDir -Recurse | Select-Object FullName, PSIsContainer, Length | Format-Table -AutoSize
exit 0