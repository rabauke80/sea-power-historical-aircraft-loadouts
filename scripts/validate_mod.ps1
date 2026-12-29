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
$matrixPath = Join-Path $RepoRoot "docs\VERIFICATION_MATRIX.md"

$nonHistorical = @(
  "usn_v-19a.ini",
  "wp_mig-28.ini",
  "wp_p-42.ini",
  "wp_p-42_rldn.ini",
  "wp_taifun.ini",
  "wp_taifun_ew.ini",
  "wp_mig-23a.ini"
)

Write-Host "=== Validating Sea Power Mod Payload & Deterministic Docs: $modDir ===" -ForegroundColor Cyan

# 1. Verify vanilla baseline path
if (-not (Test-Path $SeaPowerOriginal)) {
  $errors.Add("Sea Power original folder not found at: $SeaPowerOriginal")
}

# 2. Verify _info.ini
if (-not (Test-Path $infoPath)) {
  $errors.Add("Missing required file: mod/_info.ini")
} else {
  $infoRaw = Get-Content $infoPath -Raw -Encoding UTF8
  if ($infoRaw -notmatch '(?m)^\[Language_en\]') { $errors.Add("mod/_info.ini missing [Language_en] section") }
  if ($infoRaw -notmatch '(?m)^Name=.+') { $errors.Add("mod/_info.ini missing Name=") }
  if ($infoRaw -notmatch '(?m)^Description=.+') { $errors.Add("mod/_info.ini missing Description=") }
  if ($infoRaw -notmatch '(?m)^\[Compatibility\]') { $errors.Add("mod/_info.ini missing [Compatibility] section") }
  if ($infoRaw -notmatch '(?m)^ApproximateVersion=\d+\.\d+\.\d+') { $errors.Add("mod/_info.ini missing ApproximateVersion=X.Y.Z") }
}

# 3. Verify mod/ payload cleanliness (no dev artifacts)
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
    $errors.Add("mod/preview.jpg is $sizeBytes bytes (must be < 1,048,576 bytes / 1 MB for Steam Workshop)")
  }
} else {
  $warnings.Add("mod/preview.jpg not present yet (required before Steam Workshop submission; < 1 MB square .jpg)")
}

# 4. Load vanilla catalogs for vanilla-only validation
$origAircraftSet = @{}
$origAmmoSet = @{}
$origLoadoutKeys = @{}

if (Test-Path $SeaPowerOriginal) {
  Get-ChildItem (Join-Path $SeaPowerOriginal "aircraft") -Filter "*.ini" |
    Where-Object { $_.Name -notlike "*_squadrons.ini" -and $_.Name -ne "shared_settings.ini" } |
    ForEach-Object {
      $origAircraftSet[$_.Name.ToLower()] = $true
    }
  Get-ChildItem (Join-Path $SeaPowerOriginal "ammunition") -Filter "*.ini" | ForEach-Object {
    $origAmmoSet[$_.BaseName.ToLower()] = $true
  }
  $lnPath = Join-Path $SeaPowerOriginal "language_en\loadout_names.ini"
  if (Test-Path $lnPath) {
    foreach ($line in (Get-Content $lnPath -Encoding UTF8)) {
      $clean = ($line -split '//|#')[0].Trim()
      if ($clean -match '^([A-Za-z0-9_\-]+)\s*=') {
        $origLoadoutKeys[$Matches[1].ToLower()] = $true
      }
    }
  }
}

# Load verification matrix rows for deterministic sync verification
$matrixRows = @{}
if (-not (Test-Path $matrixPath)) {
  $errors.Add("Missing docs/VERIFICATION_MATRIX.md (run scripts/update_verification_matrix.ps1)")
} else {
  foreach ($mLine in (Get-Content $matrixPath -Encoding UTF8)) {
    if ($mLine -match '^\|\s*`([a-z0-9_\-]+)`\s*\|\s*([^|]+?)\s*\|\s*`([a-z0-9]+)`\s*\|\s*(\d+)\s*\|\s*([0-9\-]+)\s*\|\s*(Yes|No)\s*\|\s*(\d+)\s*\|\s*`([A-Z_]+)`\s*\|\s*([^|]+?)\s*\|$') {
      $matrixRows[$Matches[1].ToLower()] = [PSCustomObject]@{
        VanillaLoadouts = [int]$Matches[4]
        ModdedLoadouts  = $Matches[5].Trim()
        DateGated       = $Matches[6].Trim()
        Status          = $Matches[8].Trim()
        Dossier         = $Matches[9].Trim()
      }
    }
  }
}

# 5. Validate every aircraft .ini in mod/aircraft/ and its matching dossier
$modAcFiles = @()
if (Test-Path $modAircraftDir) {
  $modAcFiles = Get-ChildItem $modAircraftDir -Filter "*.ini" -File | Sort-Object Name
}

$requiredHeadings = @(
  '## Weapon IOC / FOC Reconciliation',
  '## Hardpoint Mapping',
  '## Loadout Audit',
  '## Primary & Accredited Sources',
  '## In-Game Verification'
)

$dossierStatuses = @{}

foreach ($f in $modAcFiles) {
  $nameLower = $f.Name.ToLower()
  $acId = $f.BaseName.ToLower()
  $prefix = ($acId -split '_')[0]

  if ($nonHistorical -contains $nameLower) {
    $errors.Add("Policy violation: non-historical airframe $($f.Name) must remain untouched at vanilla defaults")
  }
  if ($origAircraftSet.Count -gt 0 -and -not $origAircraftSet.ContainsKey($nameLower)) {
    $errors.Add("Filename mismatch: $($f.Name) does not exist in StreamingAssets/original/aircraft/")
  }

  # 5a. Validate INI structure, rack tags, loadout keys, and munitions
  $lines = Get-Content $f.FullName -Encoding UTF8
  $dateBasedKeys = @{}
  $rackTags = @{}
  $sectionNames = @{}
  $modLoadoutList = New-Object System.Collections.Generic.List[string]
  $modDateGated = $false

  foreach ($l in $lines) {
    $clean = ($l -split '//|#')[0].Trim()
    if ($clean -match '^\[([^\]]+)\]$') {
      $sectionNames[$Matches[1].Trim().ToLower()] = $true
    }
    if ($clean -match '^(DateBased_[A-Za-z0-9_\-]+)\s*=') {
      $dateBasedKeys[$Matches[1].ToLower()] = $true
      $modDateGated = $true
    }
    if ($clean -match '^LoadoutDate_[A-Za-z0-9_\-]+\s*=') {
      $modDateGated = $true
    }
    if ($clean -match '^([A-Za-z0-9_\-]+)Positions\s*=') {
      $rackTags[$Matches[1].ToLower()] = $true
    }
  }

  $lineNo = 0
  foreach ($l in $lines) {
    $lineNo++
    $clean = ($l -split '//|#')[0].Trim()
    if ($clean -eq "") { continue }

    # Validate AvailableLoadouts keys (vanilla loadout keys + matching [WeaponSystemN<Key>] section)
    if ($clean -match '^AvailableLoadouts\s*=\s*(.+)$') {
      $vals = $Matches[1] -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" }
      foreach ($v in $vals) {
        $modLoadoutList.Add($v)
        if ($origLoadoutKeys.Count -gt 0 -and -not $origLoadoutKeys.ContainsKey($v.ToLower())) {
          $errors.Add("$($f.Name):$lineNo unknown loadout key '$v' (not in vanilla loadout_names.ini)")
        }
        $expectedSec = ("weaponsystem1" + $v).ToLower()
        $hasMatchingSec = $false
        foreach ($sn in $sectionNames.Keys) {
          if ($sn -match ('^weaponsystem\d+' + [regex]::Escape($v.ToLower()) + '$')) {
            $hasMatchingSec = $true
            break
          }
        }
        if (-not $hasMatchingSec) {
          $errors.Add("$($f.Name):$lineNo AvailableLoadouts key '$v' has no matching [WeaponSystemN$v] section")
        }
      }
    }

    # Validate StationN= loadout assignments and |<RackTag> references
    if ($clean -match '^Station\d+\s*=\s*(.+)$') {
      $rhs = $Matches[1].Trim()
      if ($rhs -notmatch '^-?\d+(\.\d+)?\s*,') {
        $parts = $rhs -split '\|'
        $store = $parts[0].Trim()
        if ($store -ne "" -and $store -notmatch '^(none|empty|null)$') {
          $sLower = $store.ToLower()
          if (-not $dateBasedKeys.ContainsKey($sLower) -and $origAmmoSet.Count -gt 0 -and -not $origAmmoSet.ContainsKey($sLower)) {
            $errors.Add("$($f.Name):$lineNo unknown station store '$store' (not in vanilla 471 ammunition/*.ini or DateBased_*)")
          }
        }
        if ($parts.Count -gt 1) {
          $tag = $parts[1].Trim()
          if ($tag -ne "" -and -not $rackTags.ContainsKey($tag.ToLower())) {
            $errors.Add("$($f.Name):$lineNo unknown rack tag '|$tag' (no '${tag}Positions=' defined in $($f.Name))")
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

  # 5b. Validate deterministic dossier format
  $dossierPath = Join-Path $RepoRoot ("docs\research\{0}\{1}.md" -f $prefix, $acId)
  $dossierStatus = ""
  if (-not (Test-Path $dossierPath)) {
    $errors.Add("Missing research dossier for $($f.Name): expected docs/research/$prefix/$acId.md")
  } else {
    $dossierRaw = Get-Content $dossierPath -Raw -Encoding UTF8

    # Authoritative Shields.io Verification Status badge on line 3 (no redundant text bullet)
    $badgeVerified = '![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)'
    $badgeFlagged  = '![Verification Status: AUTHENTIC_FLAGGED](https://img.shields.io/badge/Verification%20Status-AUTHENTIC__FLAGGED-d29922)'
    $dLines = Get-Content $dossierPath -Encoding UTF8
    $line3 = if ($dLines.Count -ge 3) { $dLines[2].Trim() } else { "" }

    if ($line3 -eq $badgeVerified) {
      $dossierStatus = "HISTORICAL_VERIFIED"
      $dossierStatuses[$acId] = $dossierStatus
    } elseif ($line3 -eq $badgeFlagged) {
      $dossierStatus = "AUTHENTIC_FLAGGED"
      $dossierStatuses[$acId] = $dossierStatus
      if ($dossierRaw -notmatch '(?m)^-\s+\*\*Status Notes:\*\*\s+.+') {
        $errors.Add("Dossier docs/research/$prefix/$acId.md is AUTHENTIC_FLAGGED and must include '- **Status Notes:**' explaining the flag")
      }
    } else {
      $errors.Add("Dossier docs/research/$prefix/$acId.md line 3 must be a valid Shields.io Verification Status badge (HISTORICAL_VERIFIED or AUTHENTIC_FLAGGED)")
    }

    if ($dossierRaw -match '(?m)^-\s+\*\*Verification Status:\*\*') {
      $errors.Add("Dossier docs/research/$prefix/$acId.md has redundant '- **Verification Status:**' text bullet (use the line 3 badge and optional '- **Status Notes:**' instead)")
    }

    # Required metadata bullets
    if ($dossierRaw -notmatch ('(?m)^-\s+\*\*Sea Power Aircraft ID:\*\*\s+`' + [regex]::Escape($acId) + '`')) {
      $errors.Add("Dossier docs/research/$prefix/$acId.md missing required metadata '- **Sea Power Aircraft ID:** ``$acId``'")
    }
    if ($dossierRaw -notmatch '(?m)^-\s+\*\*Squadron Service Window:\*\*\s+.+') {
      $errors.Add("Dossier docs/research/$prefix/$acId.md missing required metadata '- **Squadron Service Window:**'")
    }
    if ($dossierRaw -notmatch '(?m)^-\s+\*\*Modeled Variant:\*\*\s+.+') {
      $errors.Add("Dossier docs/research/$prefix/$acId.md missing required metadata '- **Modeled Variant:**'")
    }
    if ($dossierRaw -notmatch ('(?m)^-\s+\*\*Mod Override File:\*\*\s+`mod/aircraft/' + [regex]::Escape($acId) + '\.ini`')) {
      $errors.Add("Dossier docs/research/$prefix/$acId.md missing required metadata '- **Mod Override File:** ``mod/aircraft/$acId.ini``'")
    }

    # Required canonical section headings in order
    $lastPos = -1
    foreach ($hdr in $requiredHeadings) {
      $m = [regex]::Match($dossierRaw, '(?m)^' + [regex]::Escape($hdr) + '\b')
      if (-not $m.Success) {
        $errors.Add("Dossier docs/research/$prefix/$acId.md missing required heading '$hdr'")
      } else {
        if ($m.Index -lt $lastPos) {
          $errors.Add("Dossier docs/research/$prefix/$acId.md heading '$hdr' is out of canonical section order")
        }
        $lastPos = $m.Index
      }
    }

    # Required 4-column Hardpoint Mapping table
    $expectedHpCol = 'Supported Racks / Stores in `mod/aircraft/' + $acId + '.ini`'
    if ($dossierRaw -notmatch '(?m)^\|\s*Sea Power Station\s*\|') {
      $errors.Add("Dossier docs/research/$prefix/$acId.md missing required '| Sea Power Station |' Hardpoint Mapping table")
    } elseif ($dossierRaw -notmatch ([regex]::Escape($expectedHpCol))) {
      $errors.Add("Dossier docs/research/$prefix/$acId.md Hardpoint Mapping 4th column should reference '$expectedHpCol'")
    }

    # Must cite at least one external URL under Primary & Accredited Sources
    $srcMatch = [regex]::Match($dossierRaw, '(?ms)^## Primary & Accredited Sources\b(.*?)(^## |\z)')
    if ($srcMatch.Success) {
      if ($srcMatch.Groups[1].Value -notmatch 'https?://') {
        $errors.Add("Dossier docs/research/$prefix/$acId.md has no source URL under '## Primary & Accredited Sources'")
      }
    }

    # Zero Tier 4 Wikipedia links in dossiers
    if ($dossierRaw -match 'https?://([a-z]+\.)?wikipedia\.org/') {
      $errors.Add("Tier 4 source policy violation: wikipedia.org URL found in docs/research/$prefix/$acId.md")
    }
  }

  # 5c. Verify docs/VERIFICATION_MATRIX.md is in sync with this override and dossier
  if ($matrixRows.Count -gt 0) {
    if (-not $matrixRows.ContainsKey($acId)) {
      $errors.Add("Matrix sync error: '$acId' missing from docs/VERIFICATION_MATRIX.md (run scripts/update_verification_matrix.ps1)")
    } else {
      $mr = $matrixRows[$acId]
      $expectedModCount = [string]$modLoadoutList.Count
      $expectedDg = if ($modDateGated) { "Yes" } else { "No" }
      $expectedLink = "[$acId.md](research/$prefix/$acId.md)"
      if ($mr.ModdedLoadouts -ne $expectedModCount) {
        $errors.Add("Matrix sync error for '$acId': Modded Loadouts is '$($mr.ModdedLoadouts)', expected '$expectedModCount' (run scripts/update_verification_matrix.ps1)")
      }
      if ($mr.DateGated -ne $expectedDg) {
        $errors.Add("Matrix sync error for '$acId': Date-Gated is '$($mr.DateGated)', expected '$expectedDg' (run scripts/update_verification_matrix.ps1)")
      }
      if ($dossierStatus -ne "" -and $mr.Status -ne $dossierStatus) {
        $errors.Add("Matrix sync error for '$acId': Status is '$($mr.Status)', dossier says '$dossierStatus' (run scripts/update_verification_matrix.ps1)")
      }
      if ($mr.Dossier -ne $expectedLink) {
        $errors.Add("Matrix sync error for '$acId': Dossier link is '$($mr.Dossier)', expected '$expectedLink' (run scripts/update_verification_matrix.ps1)")
      }
    }
  }
}

# 6. Repository-wide documentation hygiene & ASSET_GAPS.md consistency gates
$assetGapsPath = Join-Path $RepoRoot "docs\ASSET_GAPS.md"
$assetGapRows = 0
if (-not (Test-Path $assetGapsPath)) {
  $errors.Add("Missing required file: docs/ASSET_GAPS.md")
} else {
  $agRaw = Get-Content $assetGapsPath -Raw -Encoding UTF8
  if ($agRaw -match 'https?://([a-z]+\.)?wikipedia\.org/') {
    $errors.Add("Tier 4 source policy violation: wikipedia.org URL found in docs/ASSET_GAPS.md")
  }
  $expectedAgHeader = '| Aircraft ID | Affected Loadout / Role (Era) | Missing Vanilla Asset | Primary Source | Resolution | Vanilla Substitute | Notes |'
  if ($agRaw -notmatch ('(?m)^' + [regex]::Escape($expectedAgHeader) + '\r?$')) {
    $errors.Add("docs/ASSET_GAPS.md missing canonical 7-column table header: $expectedAgHeader")
  }

  $agLines = Get-Content $assetGapsPath -Encoding UTF8
  $agLineNo = 0
  foreach ($al in $agLines) {
    $agLineNo++
    if ($al -notmatch '^\|') { continue }
    if ($al -match '^\|\s*Aircraft ID\s*\|' -or $al -match '^\|\s*---') { continue }

    # Split on unescaped pipe characters (keep \| inside cell text intact)
    $trimmed = $al.Trim()
    if ($trimmed.StartsWith('|')) { $trimmed = $trimmed.Substring(1) }
    if ($trimmed.EndsWith('|')) { $trimmed = $trimmed.Substring(0, $trimmed.Length - 1) }
    $cols = [regex]::Split($trimmed, '(?<!\\)\|') | ForEach-Object { $_.Trim() }

    if ($cols.Count -ne 7) {
      $errors.Add("docs/ASSET_GAPS.md:$agLineNo expected 7 table columns, found $($cols.Count)")
      continue
    }
    $assetGapRows++

    $agAcId = $cols[0].Trim('`').Trim().ToLower()
    $agSource = $cols[3]
    $agResRaw = $cols[4]
    $agSub = $cols[5]

    if ($origAircraftSet.Count -gt 0 -and -not $origAircraftSet.ContainsKey($agAcId + ".ini")) {
      $errors.Add("docs/ASSET_GAPS.md:$agLineNo unknown Aircraft ID '$agAcId' (not in vanilla original/aircraft/)")
    }
    if ($agSource -notmatch '\[[^\]]+\]\(https?://[^\)]+\)') {
      $errors.Add("docs/ASSET_GAPS.md:$agLineNo Primary Source must include at least one Markdown URL link [Title](https://...)")
    }
    if ($agResRaw -notmatch '^`(OMITTED|AUTHENTIC_FLAGGED)`$') {
      $errors.Add("docs/ASSET_GAPS.md:$agLineNo Resolution must be strictly ``OMITTED`` or ``AUTHENTIC_FLAGGED`` (found '$agResRaw')")
      continue
    }
    $agRes = $Matches[1]

    if ($agRes -eq "OMITTED" -and $agSub -ne "None") {
      $errors.Add("docs/ASSET_GAPS.md:$agLineNo OMITTED row for '$agAcId' must have Vanilla Substitute = 'None' (found '$agSub')")
    }
    if ($agRes -eq "AUTHENTIC_FLAGGED") {
      if ($agSub -eq "" -or $agSub -eq "None" -or $agSub -eq "-") {
        $errors.Add("docs/ASSET_GAPS.md:$agLineNo AUTHENTIC_FLAGGED row for '$agAcId' must name its Vanilla Substitute")
      }
      if ($dossierStatuses.ContainsKey($agAcId) -and $dossierStatuses[$agAcId] -ne "AUTHENTIC_FLAGGED") {
        $errors.Add("docs/ASSET_GAPS.md:$agLineNo cross-file conflict: row is AUTHENTIC_FLAGGED for '$agAcId', but authoritative dossier status is '$($dossierStatuses[$agAcId])'")
      }
    }
  }
}

$mdFiles = Get-ChildItem $RepoRoot -Filter "*.md" -Recurse -File | Where-Object { $_.FullName -notmatch '\\\.git\\' }
foreach ($mf in $mdFiles) {
  $rel = $mf.FullName.Substring($RepoRoot.Length).TrimStart('\')
  $mRaw = Get-Content $mf.FullName -Raw -Encoding UTF8
  if ($mRaw -match '\bOption\s+[A-C1-3]\b') {
    $errors.Add("Documentation hygiene violation: internal shorthand 'Option A/1' found in $rel")
  }
  if ($mRaw -match 'C:\\Program Files \(x86\)\\Steam') {
    $errors.Add("Documentation hygiene violation: hard-coded local Steam path found in $rel")
  }
}

foreach ($f in $modAcFiles) {
  $iniRaw = Get-Content $f.FullName -Raw -Encoding UTF8
  if ($iniRaw -match '\bOption\s+[A-C1-3]\b') {
    $errors.Add("Documentation hygiene violation: internal shorthand 'Option A/1' found in mod/aircraft/$($f.Name)")
  }
}

Write-Host ("Checked aircraft overrides : {0}" -f $modAcFiles.Count)
Write-Host ("Vanilla aircraft catalog   : {0}" -f $origAircraftSet.Count)
Write-Host ("Vanilla ammunition catalog : {0}" -f $origAmmoSet.Count)
Write-Host ("Vanilla loadout keys       : {0}" -f $origLoadoutKeys.Count)
Write-Host ("Verification matrix rows   : {0}" -f $matrixRows.Count)
Write-Host ("Asset gap catalog rows     : {0}" -f $assetGapRows)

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
