[CmdletBinding()]
param(
  [string]$RepoRoot = "",
  [string]$SeaPowerOriginal = "C:\Program Files (x86)\Steam\steamapps\common\Sea Power\Sea Power_Data\StreamingAssets\original"
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($RepoRoot)) { $RepoRoot = Split-Path -Parent $PSScriptRoot }
$errors = New-Object System.Collections.Generic.List[string]
$warnings = New-Object System.Collections.Generic.List[string]

$modDir = Join-Path $RepoRoot "mod"
$infoPath = Join-Path $modDir "_info.ini"
$modAircraftDir = Join-Path $modDir "aircraft"

$nonHistorical = @(
  "usn_v-19a.ini",
  "wp_mig-28.ini",
  "wp_p-42.ini",
  "wp_p-42_rldn.ini",
  "wp_taifun.ini",
  "wp_taifun_ew.ini",
  "wp_mig-23a.ini"
)

Write-Host "=== Validating Sea Power Mod Payload: $modDir ===" -ForegroundColor Cyan

# 1. Verify vanilla baseline path
if (-not (Test-Path $SeaPowerOriginal)) {
  $errors.Add("Sea Power original folder not found at: $SeaPowerOriginal")
}

# 2. Verify _info.ini
if (-not (Test-Path $infoPath)) {
  $errors.Add("Missing required file: mod\_info.ini")
} else {
  $infoRaw = Get-Content $infoPath -Raw
  if ($infoRaw -notmatch '(?m)^\[Language_en\]') { $errors.Add("mod\_info.ini missing [Language_en] section") }
  if ($infoRaw -notmatch '(?m)^Name=.+') { $errors.Add("mod\_info.ini missing Name=") }
  if ($infoRaw -notmatch '(?m)^Description=.+') { $errors.Add("mod\_info.ini missing Description=") }
  if ($infoRaw -notmatch '(?m)^\[Compatibility\]') { $errors.Add("mod\_info.ini missing [Compatibility] section") }
  if ($infoRaw -notmatch '(?m)^ApproximateVersion=\d+\.\d+\.\d+') { $errors.Add("mod\_info.ini missing ApproximateVersion=X.Y.Z") }
}

# 3. Verify mod\ payload cleanliness (no dev artifacts)
$disallowedExts = @(".md", ".ps1", ".txt", ".bak", ".tmp", ".bbcode", ".json", ".dll")
Get-ChildItem $modDir -Recurse -File | ForEach-Object {
  if ($_.Name -eq ".gitkeep") { return }
  if ($disallowedExts -contains $_.Extension.ToLower()) {
    $errors.Add("Disallowed file inside mod/ payload: $($_.FullName)")
  }
}

# Check optional preview.jpg size (< 1 MB Steam limit)
$previewJpg = Join-Path $modDir "preview.jpg"
if (Test-Path $previewJpg) {
  $sizeBytes = (Get-Item $previewJpg).Length
  if ($sizeBytes -ge 1048576) {
    $errors.Add("mod\preview.jpg is $sizeBytes bytes (must be < 1,048,576 bytes / 1 MB for Steam Workshop)")
  }
} else {
  $warnings.Add("mod\preview.jpg not present yet (required before Steam Workshop submission; < 1 MB square .jpg)")
}

# 4. Load vanilla catalogs for v1.0 vanilla-only validation
$origAircraftSet = @{}
$origAmmoSet = @{}
$origLoadoutKeys = @{}

if (Test-Path $SeaPowerOriginal) {
  Get-ChildItem (Join-Path $SeaPowerOriginal "aircraft") -Filter "*.ini" | Where-Object { $_.Name -notlike "*_squadrons.ini" -and $_.Name -ne "shared_settings.ini" } | ForEach-Object {
    $origAircraftSet[$_.Name.ToLower()] = $true
  }
  Get-ChildItem (Join-Path $SeaPowerOriginal "ammunition") -Filter "*.ini" | ForEach-Object {
    $origAmmoSet[$_.BaseName.ToLower()] = $true
  }
  $lnPath = Join-Path $SeaPowerOriginal "language_en\loadout_names.ini"
  if (Test-Path $lnPath) {
    foreach ($line in (Get-Content $lnPath)) {
      $clean = ($line -split '//|#')[0].Trim()
      if ($clean -match '^([A-Za-z0-9_\-]+)\s*=') {
        $origLoadoutKeys[$Matches[1].ToLower()] = $true
      }
    }
  }
}

# 5. Validate every aircraft .ini in mod\aircraft\
$modAcFiles = @()
if (Test-Path $modAircraftDir) {
  $modAcFiles = Get-ChildItem $modAircraftDir -Filter "*.ini" -File
}

foreach ($f in $modAcFiles) {
  $nameLower = $f.Name.ToLower()

  if ($nonHistorical -contains $nameLower) {
    $errors.Add("Policy violation: non-historical airframe $($f.Name) must remain untouched at vanilla defaults")
  }
  if ($origAircraftSet.Count -gt 0 -and -not $origAircraftSet.ContainsKey($nameLower)) {
    $errors.Add("Filename mismatch: $($f.Name) does not exist in StreamingAssets\original\aircraft\")
  }

  # Verify matching research dossier and required Hardpoint Mapping table
  $acId = $f.BaseName.ToLower()
  $prefix = ($acId -split '_')[0]
  $dossierPath = Join-Path $RepoRoot ("docs\research\{0}\{1}.md" -f $prefix, $acId)
  if (-not (Test-Path $dossierPath)) {
    $errors.Add("Missing research dossier for $($f.Name): expected $dossierPath")
  } else {
    $dossierRaw = Get-Content $dossierPath -Raw
    if ($dossierRaw -notmatch '(?m)^##\s+Hardpoint Mapping\b') {
      $errors.Add("Dossier $dossierPath missing required '## Hardpoint Mapping' section")
    }
    if ($dossierRaw -notmatch '(?m)^\|\s*Sea Power Station\s*\|') {
      $errors.Add("Dossier $dossierPath missing required '| Sea Power Station |' Hardpoint Mapping table")
    }
  }

  $lines = Get-Content $f.FullName
  $dateBasedKeys = @{}
  foreach ($l in $lines) {
    $clean = ($l -split '//|#')[0].Trim()
    if ($clean -match '^(DateBased_[A-Za-z0-9_\-]+)\s*=') {
      $dateBasedKeys[$Matches[1].ToLower()] = $true
    }
  }

  $lineNo = 0
  foreach ($l in $lines) {
    $lineNo++
    $clean = ($l -split '//|#')[0].Trim()
    if ($clean -eq "") { continue }

    # Validate AvailableLoadouts keys (vanilla loadout keys only)
    if ($clean -match '^AvailableLoadouts\s*=\s*(.+)$') {
      $vals = $Matches[1] -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" }
      foreach ($v in $vals) {
        if ($origLoadoutKeys.Count -gt 0 -and -not $origLoadoutKeys.ContainsKey($v.ToLower())) {
          $errors.Add("$($f.Name):$lineNo unknown loadout key '$v' (not in vanilla loadout_names.ini)")
        }
      }
    }

    # Validate StationN= loadout assignments (skipping numeric coordinate definitions like Station1=-0.0545,...)
    if ($clean -match '^Station\d+\s*=\s*(.+)$') {
      $rhs = $Matches[1].Trim()
      if ($rhs -notmatch '^-?\d+(\.\d+)?\s*,') {
        $store = ($rhs -split '\|')[0].Trim()
        if ($store -ne "" -and $store -notmatch '^(none|empty|null)$') {
          $sLower = $store.ToLower()
          if (-not $dateBasedKeys.ContainsKey($sLower) -and $origAmmoSet.Count -gt 0 -and -not $origAmmoSet.ContainsKey($sLower)) {
            $errors.Add("$($f.Name):$lineNo unknown station store '$store' (not in vanilla 471 ammunition/*.ini or DateBased_*)")
          }
        }
      }
    }

    # Validate Ammunition= and DateBased_* references (vanilla munitions only)
    if ($clean -match '^(Ammunition|Ammo|DateBased_[A-Za-z0-9_\-]+)\s*=\s*(.+)$') {
      $key = $Matches[1]
      $rhs = $Matches[2]
      $tokens = $rhs -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" }
      foreach ($tok in $tokens) {
        $parts = $tok -split '[:|]'
        foreach ($part in $parts) {
          $p = $part.Trim()
          if ($p -eq "" -or $p -match '^\d{1,4}(-\d{2}(-\d{2})?)?$' -or $p -match '^(none|empty|null|true|false)$') { continue }
          $pLower = $p.ToLower()
          if ($dateBasedKeys.ContainsKey($pLower)) { continue }
          if ($origAmmoSet.Count -gt 0 -and -not $origAmmoSet.ContainsKey($pLower)) {
            $errors.Add("$($f.Name):$lineNo unknown ammunition '$p' in $key (not in vanilla 471 ammunition/*.ini)")
          }
        }
      }
    }
  }
}

Write-Host ("Checked aircraft overrides : {0}" -f $modAcFiles.Count)
Write-Host ("Vanilla aircraft catalog   : {0}" -f $origAircraftSet.Count)
Write-Host ("Vanilla ammunition catalog : {0}" -f $origAmmoSet.Count)
Write-Host ("Vanilla loadout keys       : {0}" -f $origLoadoutKeys.Count)

foreach ($w in $warnings) {
  Write-Host ("WARN : " + $w) -ForegroundColor Yellow
}
foreach ($e in $errors) {
  Write-Host ("ERROR: " + $e) -ForegroundColor Red
}

if ($errors.Count -gt 0) {
  Write-Host ("VALIDATION FAILED ({0} error(s))" -f $errors.Count) -ForegroundColor Red
  exit 1
}

Write-Host "VALIDATION PASSED (0 errors)" -ForegroundColor Green
exit 0