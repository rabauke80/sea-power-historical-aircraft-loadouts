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

# 4. Load vanilla catalogs, ammunition IOC dates, container children, and vanilla mission contracts
$origAircraftSet = @{}
$origAmmoSet = @{}
$origAmmoIoc = @{}
$origAmmoChildren = @{}
$origLoadoutKeys = @{}
$missionContracts = @{}
$origSquadronService = @{}

if (Test-Path $SeaPowerOriginal) {
  Get-ChildItem (Join-Path $SeaPowerOriginal "aircraft") -Filter "*.ini" |
    Where-Object { $_.Name -notlike "*_squadrons.ini" -and $_.Name -ne "shared_settings.ini" } |
    ForEach-Object {
      $origAircraftSet[$_.Name.ToLower()] = $true
    }
  Get-ChildItem (Join-Path $SeaPowerOriginal "ammunition") -Filter "*.ini" | ForEach-Object {
    $mKey = $_.BaseName.ToLower()
    $origAmmoSet[$mKey] = $true
    $mRaw = Get-Content $_.FullName -Raw -Encoding UTF8
    if ($mRaw -match '(?m)^IOCDate\s*=\s*(\d{4})') {
      $origAmmoIoc[$mKey] = [int]$Matches[1]
    }
    if ($mRaw -match '(?m)^Type\s*=\s*Container\b' -and $mRaw -match '(?m)^Ammunition\s*=\s*([A-Za-z0-9_\-]+)') {
      $origAmmoChildren[$mKey] = $Matches[1].Trim().ToLower()
    }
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
  # Scan original/missions/**/*.ini for aircraft -> LoadoutVariant / FlightDeck_ReadyUpTask contracts
  $missionsDir = Join-Path $SeaPowerOriginal "missions"
  if (Test-Path $missionsDir) {
    foreach ($mf in (Get-ChildItem $missionsDir -Recurse -Filter "*.ini" -File)) {
      $mRel = $mf.FullName.Substring($missionsDir.Length).TrimStart('\')
      $curType = ""
      foreach ($ml in (Get-Content $mf.FullName -Encoding UTF8)) {
        $mc = ($ml -split '//|#')[0].Trim()
        if ($mc -match '^\[([^\]]+)\]$') { $curType = ""; continue }
        if ($mc -match '^Type\s*=\s*(.+)$') { $curType = $Matches[1].Trim().ToLower(); continue }
        if ($curType -ne "" -and $origAircraftSet.ContainsKey($curType + ".ini") -and $mc -match '^LoadoutVariant\s*=\s*(.+)$') {
          $lv = $Matches[1].Trim()
          if (-not $missionContracts.ContainsKey($curType)) { $missionContracts[$curType] = @{} }
          if (-not $missionContracts[$curType].ContainsKey($lv.ToLower())) {
            $missionContracts[$curType][$lv.ToLower()] = [PSCustomObject]@{ Key = $lv; Mission = $mRel }
          }
        }
        if ($mc -match '^FlightDeck_ReadyUpTask\d+\s*=\s*(.+)$') {
          $fp = $Matches[1] -split ','
          if ($fp.Count -ge 3) {
            $ftAc = $fp[0].Trim().ToLower()
            $ftLv = $fp[2].Trim()
            if ($origAircraftSet.ContainsKey($ftAc + ".ini") -and $ftLv -ne "") {
              if (-not $missionContracts.ContainsKey($ftAc)) { $missionContracts[$ftAc] = @{} }
              if (-not $missionContracts[$ftAc].ContainsKey($ftLv.ToLower())) {
                $missionContracts[$ftAc][$ftLv.ToLower()] = [PSCustomObject]@{ Key = $ftLv; Mission = $mRel }
              }
            }
          }
        }
      }
    }
  }
  # Scan original/aircraft/*_squadrons.ini for aircraft/nation ServiceDate windows
  $origSquadronService = @{}
  Get-ChildItem (Join-Path $SeaPowerOriginal "aircraft") -Filter "*_squadrons.ini" | ForEach-Object {
    $sqAcId = ($_.BaseName -replace '_squadrons$', '').ToLower()
    $defYear = $null
    $byNation = @{}
    $curSqSec = ""
    $curSqNation = ""
    $curSqYear = $null
    $sqSections = New-Object System.Collections.Generic.List[object]
    foreach ($sl in (Get-Content $_.FullName -Encoding UTF8)) {
      $sc = ($sl -split '//|#')[0].Trim()
      if ($sc -eq "") { continue }
      if ($sc -match '^\[([^\]]+)\]$') {
        if ($curSqSec -ne "") {
          $sqSections.Add([PSCustomObject]@{ Sec = $curSqSec; Nation = $curSqNation; Year = $curSqYear })
        }
        $curSqSec = $Matches[1].Trim().ToLower()
        $curSqNation = ""
        $curSqYear = $null
        continue
      }
      if ($sc -match '^Nation\s*=\s*(.+)$') { $curSqNation = $Matches[1].Trim().ToLower(); continue }
      if ($sc -match '^ServiceDate\s*=\s*(\d{4})') { $curSqYear = [int]$Matches[1]; continue }
    }
    if ($curSqSec -ne "") {
      $sqSections.Add([PSCustomObject]@{ Sec = $curSqSec; Nation = $curSqNation; Year = $curSqYear })
    }
    foreach ($ss in $sqSections) {
      if ($ss.Sec -eq "default" -and $null -ne $ss.Year) { $defYear = $ss.Year }
    }
    $minActiveYear = $null
    $sqOnlySections = @($sqSections | Where-Object { $_.Sec -ne "general" -and $_.Sec -ne "default" })
    $activeSections = if ($sqOnlySections.Count -gt 0) { $sqOnlySections } else { @($sqSections | Where-Object { $_.Sec -eq "default" }) }
    foreach ($ss in $activeSections) {
      $effSqYr = if ($null -ne $ss.Year) { $ss.Year } else { $defYear }
      if ($null -ne $effSqYr) {
        if ($null -eq $minActiveYear -or $effSqYr -lt $minActiveYear) { $minActiveYear = $effSqYr }
        if ($ss.Nation -ne "") {
          if (-not $byNation.ContainsKey($ss.Nation) -or $effSqYr -lt $byNation[$ss.Nation]) {
            $byNation[$ss.Nation] = $effSqYr
          }
        }
      }
    }
    $origSquadronService[$sqAcId] = [PSCustomObject]@{ DefaultYear = $(if ($null -ne $minActiveYear) { $minActiveYear } else { $defYear }); ByNation = $byNation }
  }
}

# 4b. Validate & parse shared Weapon IOC & Primary Source Registry (docs/WEAPON_SOURCES.md)
#     Pre-loaded here so Section 5 can run a local reverse IOC cross-check across all audited aircraft.
function Get-HistoricalIocYear([string]$text) {
  if ([string]::IsNullOrWhiteSpace($text)) { return $null }
  $clauses = $text -split ';'
  $first = $clauses[0].Trim()
  if ($first -match '(?i)\b(WWII|Cold War)\b' -and $first -notmatch '(?<!\d)(19[4-9]\d|20[0-2]\d)') {
    return $null
  }
  $candidateYears = New-Object System.Collections.Generic.List[int]
  foreach ($rawClause in $clauses) {
    $c = $rawClause.Trim()
    if ($c -eq "") { continue }
    if ($c -match '(?i)^(Developed|Developmental trials|Trials completed)\b' -and
        $c -notmatch '(?i)\b(adopted|IOC|service|production|entry|introduced|accepted)\b' -and
        $clauses.Count -gt 1) {
      continue
    }
    $cClean = [regex]::Replace($c, '\([^\)]*(?:vanilla|Fuel=|BUG-|kg|lb|US gal|mm|km/h)[^\)]*\)', '')
    $cClean = [regex]::Replace($cClean, '\b\d[\d,\.]*\s*(?:kg|lb|L|mm|km/h|gal|rds|rounds)\b', '')
    $cClean = [regex]::Replace($cClean, 'Fuel=\d+', '')
    $cClean = [regex]::Replace($cClean, 'BUG-\d+', '')
    $cClean = [regex]::Replace($cClean, '(?i)(?:No\.|Decree|Order|MIL-[A-Z]-|DoD|ADA|AD0|OSIP)\s*[\d\-]+', '')
    foreach ($m in [regex]::Matches($cClean, '(?<!\d)(19[4-9]\d|20[0-2]\d)(?:s)?(?!\d)')) {
      $candidateYears.Add([int]$m.Groups[1].Value)
    }
    foreach ($m in [regex]::Matches($cClean, '\bFY([5-9]\d)\b')) {
      $candidateYears.Add(1900 + [int]$m.Groups[1].Value)
    }
    if ($candidateYears.Count -gt 0) { break }
  }
  if ($candidateYears.Count -eq 0) { return $null }
  return ($candidateYears | Measure-Object -Minimum).Minimum
}

$weaponSourcesPath = Join-Path $RepoRoot "docs\WEAPON_SOURCES.md"
$weaponSourceRows = 0
$wsHistoricalIoc = @{}
if (-not (Test-Path $weaponSourcesPath)) {
  $errors.Add("Missing required file: docs/WEAPON_SOURCES.md")
} else {
  $wsRaw = Get-Content $weaponSourcesPath -Raw -Encoding UTF8
  if ($wsRaw -match 'https?://([a-z]+\.)?wikipedia\.org/') {
    $errors.Add("Tier 4 source policy violation: wikipedia.org URL found in docs/WEAPON_SOURCES.md")
  }
  if ($wsRaw -match '(?<!\()https?://') {
    $errors.Add("docs/WEAPON_SOURCES.md has bare URL(s) (wrap all URLs in Markdown links [Title](https://...))")
  }
  $expectedWsHeader = '| Vanilla Munition ID | Real Designation | Vanilla IOC / FOC | Verified Historical IOC / FOC | Canonical Live Primary Sources |'
  if ($wsRaw -notmatch ('(?m)^' + [regex]::Escape($expectedWsHeader) + '\r?$')) {
    $errors.Add("docs/WEAPON_SOURCES.md missing canonical 5-column table header: $expectedWsHeader")
  }
  $wsSeen = @{}
  $wsLineNo = 0
  foreach ($wl in (Get-Content $weaponSourcesPath -Encoding UTF8)) {
    $wsLineNo++
    if ($wl -notmatch '^\|') { continue }
    if ($wl -match '^\|\s*Vanilla Munition ID\s*\|' -or $wl -match '^\|\s*---') { continue }
    $wt = $wl.Trim()
    if ($wt.StartsWith('|')) { $wt = $wt.Substring(1) }
    if ($wt.EndsWith('|')) { $wt = $wt.Substring(0, $wt.Length - 1) }
    $wCols = [regex]::Split($wt, '(?<!\\)\|') | ForEach-Object { $_.Trim() }
    if ($wCols.Count -ne 5) {
      $errors.Add("docs/WEAPON_SOURCES.md:$wsLineNo expected 5 table columns, found $($wCols.Count)")
      continue
    }
    $weaponSourceRows++
    $wsMun = $wCols[0].Trim('`').Trim().ToLower()
    if ($wsSeen.ContainsKey($wsMun)) {
      $errors.Add("docs/WEAPON_SOURCES.md:$wsLineNo duplicate Vanilla Munition ID '$wsMun'")
    } else {
      $wsSeen[$wsMun] = $true
    }
    if ($origAmmoSet.Count -gt 0 -and -not $origAmmoSet.ContainsKey($wsMun)) {
      $errors.Add("docs/WEAPON_SOURCES.md:$wsLineNo unknown Vanilla Munition ID '$wsMun' (not in vanilla 471 ammunition/*.ini)")
    }
    if ($wCols[4] -notmatch '\[[^\]]+\]\(https?://[^\)]+\)') {
      $errors.Add("docs/WEAPON_SOURCES.md:$wsLineNo Canonical Live Primary Sources must include at least one Markdown URL [Title](https://...)")
    }
    $parsedIoc = Get-HistoricalIocYear $wCols[3]
    if ($null -ne $parsedIoc) {
      $wsHistoricalIoc[$wsMun] = $parsedIoc
    }
  }
}

# Load verification matrix rows for deterministic sync verification
$matrixRows = @{}
if (-not (Test-Path $matrixPath)) {
  $errors.Add("Missing docs/VERIFICATION_MATRIX.md (run scripts/update_verification_matrix.ps1)")
} else {
  foreach ($mLine in (Get-Content $matrixPath -Encoding UTF8)) {
    if ($mLine -match '^\|\s*`([a-z0-9_\-]+)`\s*\|\s*([^|]+?)\s*\|\s*`([a-z0-9]+)`\s*\|\s*(\d+)\s*\|\s*([0-9\-]+)\s*\|\s*(Yes|No)\s*\|\s*(\d+|-)\s*\|\s*`([A-Z_]+)`\s*\|\s*([^|]+?)\s*\|$') {
      $matrixRows[$Matches[1].ToLower()] = [PSCustomObject]@{
        VanillaLoadouts = [int]$Matches[4]
        ModdedLoadouts  = $Matches[5].Trim()
        DateGated       = $Matches[6].Trim()
        Status          = $Matches[8].Trim()
        Dossier         = $Matches[9].Trim()
      }
    }
  }
  $mVer = @($matrixRows.Values | Where-Object { $_.Status -eq "HISTORICAL_VERIFIED" }).Count
  $mFlg = @($matrixRows.Values | Where-Object { $_.Status -eq "AUTHENTIC_FLAGGED" }).Count
  $mCiv = @($matrixRows.Values | Where-Object { $_.Status -eq "EXCLUDED_CIVILIAN" }).Count
  $mNon = @($matrixRows.Values | Where-Object { $_.Status -eq "NON_HISTORICAL_AIRFRAME" }).Count
  $mExcl = $mCiv + $mNon
  $mInScope = $matrixRows.Count - $mExcl
  $mPen = $mInScope - ($mVer + $mFlg)
  $matrixCompleted = $mVer + $mFlg
  $expectedSvgTitle = "Verification Progress: $matrixCompleted / $mInScope in-scope aircraft"
  $expectedSvgDesc  = "($mVer Historical Verified, $mFlg Authentic Flagged, $mPen Pending); $mExcl of $($matrixRows.Count) vanilla aircraft excluded ($mCiv civilian, $mNon non-historical)."
  foreach ($svgRel in @("docs\assets\verification-progress-light.svg", "docs\assets\verification-progress-dark.svg")) {
    $svgFull = Join-Path $RepoRoot $svgRel
    if (-not (Test-Path $svgFull)) {
      $errors.Add("Missing $svgRel (run scripts/update_verification_matrix.ps1)")
    } else {
      $svgRaw = Get-Content $svgFull -Raw -Encoding UTF8
      if ($svgRaw -notmatch [regex]::Escape($expectedSvgTitle) -or $svgRaw -notmatch [regex]::Escape($expectedSvgDesc)) {
        $errors.Add("Progress SVG out of sync: $svgRel does not match current matrix counts ($expectedSvgTitle; $expectedSvgDesc) (run scripts/update_verification_matrix.ps1)")
      }
    }
  }
}

# 5. Validate every aircraft .ini in mod/aircraft/ and every research dossier in docs/research/
$modAcFiles = @()
if (Test-Path $modAircraftDir) {
  $modAcFiles = Get-ChildItem $modAircraftDir -Filter "*.ini" -File | Sort-Object Name
}

$researchRoot = Join-Path $RepoRoot "docs\research"
$dossierFiles = @()
if (Test-Path $researchRoot) {
  $dossierFiles = Get-ChildItem $researchRoot -Recurse -Filter "*.md" -File | Sort-Object FullName
}

$auditIds = New-Object System.Collections.Generic.List[string]
foreach ($mf in $modAcFiles) {
  $id = $mf.BaseName.ToLower()
  if ($auditIds -notcontains $id) { $auditIds.Add($id) }
}
foreach ($df in $dossierFiles) {
  $id = $df.BaseName.ToLower()
  if ($auditIds -notcontains $id) { $auditIds.Add($id) }
}
$auditIds = @($auditIds | Sort-Object)

$requiredHeadings = @(
  '## Weapon IOC / FOC Reconciliation',
  '## Hardpoint Mapping',
  '## Loadout Audit',
  '## Primary & Accredited Sources',
  '## In-Game Verification'
)

$dossierStatuses = @{}
$checkedDossiers = 0

foreach ($acId in $auditIds) {
  $nameLower = "$acId.ini"
  $prefix = ($acId -split '_')[0]
  $modIniPath = Join-Path $modAircraftDir $nameLower
  $hasModIni = Test-Path $modIniPath
  $origIniPath = Join-Path $SeaPowerOriginal ("aircraft\{0}" -f $nameLower)
  $activeIniPath = if ($hasModIni) { $modIniPath } else { $origIniPath }
  $activeIniLabel = if ($hasModIni) { $nameLower } else { "original/$nameLower" }

  if ($hasModIni -and ($nonHistorical -contains $nameLower)) {
    $errors.Add("Policy violation: non-historical airframe $nameLower must remain untouched at vanilla defaults")
  }
  if ($origAircraftSet.Count -gt 0 -and -not $origAircraftSet.ContainsKey($nameLower)) {
    $errors.Add("Filename mismatch: $nameLower does not exist in StreamingAssets/original/aircraft/")
  }

  # Helper: parse vanilla INI loadouts & SubModelsToHide for mission-contract and submodel-regression checks
  $origLoadoutKeysForAc = @{}
  $origHideBySection = @{}
  $origAllHiddenUnderStores = New-Object System.Collections.Generic.HashSet[string]
  if (Test-Path $origIniPath) {
    $oSec = ""
    $oSecStations = @{}
    $oSecHides = @{}
    foreach ($ol in (Get-Content $origIniPath -Encoding UTF8)) {
      $oc = ($ol -split '//|#')[0].Trim()
      if ($oc -eq "") { continue }
      if ($oc -match '^\[([^\]]+)\]$') { $oSec = $Matches[1].Trim().ToLower(); continue }
      if ($oc -match '^AvailableLoadouts\s*=\s*(.+)$') {
        foreach ($ov in ($Matches[1] -split ',')) {
          $ovt = $ov.Trim().ToLower()
          if ($ovt -ne "") { $origLoadoutKeysForAc[$ovt] = $true }
        }
      }
      if ($oSec -match '^weaponsystem\d+(empty|ferry|default)$') {
        $origLoadoutKeysForAc[$Matches[1]] = $true
      }
      if ($oSec -match '^weaponsystem\d+[a-z]') {
        if ($oc -match '^Station\d+\s*=\s*(.+)$' -and $Matches[1].Trim() -notmatch '^-?\d+(\.\d+)?\s*,') {
          $oSecStations[$oSec] = $true
        }
        if ($oc -match '^SubModelsToHide\s*=\s*(.+)$') {
          $hSet = New-Object System.Collections.Generic.HashSet[string]
          foreach ($hm in ($Matches[1] -split ',')) {
            $hmt = $hm.Trim()
            if ($hmt -ne "") { [void]$hSet.Add($hmt) }
          }
          $oSecHides[$oSec] = $hSet
          $origHideBySection[$oSec] = $hSet
        }
      }
    }
    foreach ($sk in $oSecHides.Keys) {
      if ($oSecStations.ContainsKey($sk)) {
        foreach ($hm in $oSecHides[$sk]) { [void]$origAllHiddenUnderStores.Add($hm) }
      }
    }
  }

  # 5a. Validate INI structure, rack tags, loadout keys, munitions, SalvoFireAmount, mission contracts, and IOC/Submodel sanity
  $lines = if (Test-Path $activeIniPath) { Get-Content $activeIniPath -Encoding UTF8 } else { @() }
  $dateBasedKeys = @{}
  $dateBasedMap = @{}
  $loadoutDates = @{}
  $rackTags = @{}
  $sectionNames = @{}
  $modLoadoutList = New-Object System.Collections.Generic.List[string]
  $modDateGated = $false
  $modSectionStations = @{}
  $modSectionMuns = @{}
  $modSectionDirectMuns = @{}
  $modSectionDbRefs = @{}
  $modSectionSalvos = @{}
  $modSectionHides = @{}
  $modLoadoutRackTags = @{}
  $modLoadoutHides = @{}
  $modLoadoutDbRacks = @{}
  $modAllHiddenSubmodels = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)

  $curSec = ""
  foreach ($l in $lines) {
    $clean = ($l -split '//|#')[0].Trim()
    if ($clean -match '^\[([^\]]+)\]$') {
      $curSec = $Matches[1].Trim().ToLower()
      $sectionNames[$curSec] = $true
    }
    if ($clean -match '^(DateBased_[A-Za-z0-9_\-]+)\s*=\s*(.+)$') {
      $dbkLower = $Matches[1].ToLower()
      $dateBasedKeys[$dbkLower] = $true
      $dateBasedMap[$dbkLower] = $Matches[2].Trim()
      $modDateGated = $true
    }
    if ($clean -match '^LoadoutDate_([A-Za-z0-9_\-]+)\s*=\s*(\d{4})') {
      $loadoutDates[$Matches[1].ToLower()] = $Matches[2]
      $modDateGated = $true
    }
    if ($clean -match '^([A-Za-z0-9_\-]+)Positions\s*=') {
      $rackTags[$Matches[1].ToLower()] = $true
    }
  }

  $lineNo = 0
  $curSec = ""
  foreach ($l in $lines) {
    $lineNo++
    $clean = ($l -split '//|#')[0].Trim()
    if ($clean -eq "") { continue }
    if ($clean -match '^\[([^\]]+)\]$') { $curSec = $Matches[1].Trim().ToLower(); continue }

    # Validate AvailableLoadouts keys (vanilla loadout keys + matching [WeaponSystemN<Key>] section)
    if ($clean -match '^AvailableLoadouts\s*=\s*(.+)$') {
      $vals = $Matches[1] -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" }
      foreach ($v in $vals) {
        $modLoadoutList.Add($v)
        if ($hasModIni) {
          if ($origLoadoutKeys.Count -gt 0 -and -not $origLoadoutKeys.ContainsKey($v.ToLower())) {
            $errors.Add("$activeIniLabel`:$lineNo unknown loadout key '$v' (not in vanilla loadout_names.ini)")
          }
          $hasMatchingSec = $false
          foreach ($sn in $sectionNames.Keys) {
            if ($sn -match ('^weaponsystem\d+' + [regex]::Escape($v.ToLower()) + '$')) {
              $hasMatchingSec = $true
              break
            }
          }
          if (-not $hasMatchingSec) {
            $errors.Add("$activeIniLabel`:$lineNo AvailableLoadouts key '$v' has no matching [WeaponSystemN$v] section")
          }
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
          if ($hasModIni -and -not $dateBasedKeys.ContainsKey($sLower) -and $origAmmoSet.Count -gt 0 -and -not $origAmmoSet.ContainsKey($sLower)) {
            $errors.Add("$activeIniLabel`:$lineNo unknown station store '$store' (not in vanilla 471 ammunition/*.ini or DateBased_*)")
          }
          if ($curSec -match '^weaponsystem\d+([a-z0-9_\-]+)$') {
            $curLoadoutKey = $Matches[1]
            $modSectionStations[$curSec] = $true
            if (-not $modSectionMuns.ContainsKey($curSec)) { $modSectionMuns[$curSec] = New-Object System.Collections.Generic.HashSet[string] }
            [void]$modSectionMuns[$curSec].Add($sLower)
            if ($sLower -match '^datebased_') {
              if (-not $modSectionDbRefs.ContainsKey($curSec)) { $modSectionDbRefs[$curSec] = New-Object System.Collections.Generic.HashSet[string] }
              [void]$modSectionDbRefs[$curSec].Add($sLower)
            } else {
              if (-not $modSectionDirectMuns.ContainsKey($curSec)) { $modSectionDirectMuns[$curSec] = New-Object System.Collections.Generic.HashSet[string] }
              [void]$modSectionDirectMuns[$curSec].Add($sLower)
              if ($origAmmoChildren.ContainsKey($sLower)) {
                [void]$modSectionDirectMuns[$curSec].Add($origAmmoChildren[$sLower])
              }
            }
            if ($hasModIni -and $curLoadoutKey -eq "empty" -and $sLower -match '(tank|droptank|fueltank|^ft_|_ft_|_ptb|_ptb\d|drop_tank|ext_tank)') {
              $errors.Add("$activeIniLabel`:$lineNo [$curSec] mounts external tank '$store' in Empty loadout (violates loadout_names.ini clean Empty contract)")
            }
            if ($parts.Count -gt 1) {
              $rtVal = $parts[1].Trim()
              if ($rtVal -ne "") {
                if (-not $modLoadoutRackTags.ContainsKey($curLoadoutKey)) { $modLoadoutRackTags[$curLoadoutKey] = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase) }
                [void]$modLoadoutRackTags[$curLoadoutKey].Add($rtVal)
                if ($sLower -match '^datebased_') {
                  if (-not $modLoadoutDbRacks.ContainsKey($curLoadoutKey)) { $modLoadoutDbRacks[$curLoadoutKey] = @{} }
                  if (-not $modLoadoutDbRacks[$curLoadoutKey].ContainsKey($sLower)) { $modLoadoutDbRacks[$curLoadoutKey][$sLower] = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase) }
                  [void]$modLoadoutDbRacks[$curLoadoutKey][$sLower].Add($rtVal)
                }
              }
            }
            if ($origAmmoChildren.ContainsKey($sLower)) {
              [void]$modSectionMuns[$curSec].Add($origAmmoChildren[$sLower])
            }
            if ($dateBasedMap.ContainsKey($sLower)) {
              foreach ($seg in ($dateBasedMap[$sLower] -split '\|')) {
                $sp = $seg -split ','
                if ($sp.Count -ge 2) {
                  $dbMun = $sp[1].Trim().ToLower()
                  [void]$modSectionMuns[$curSec].Add($dbMun)
                  if ($origAmmoChildren.ContainsKey($dbMun)) {
                    [void]$modSectionMuns[$curSec].Add($origAmmoChildren[$dbMun])
                  }
                }
              }
            }
          }
        }
        if ($hasModIni -and $parts.Count -gt 1) {
          $tag = $parts[1].Trim()
          if ($tag -ne "" -and -not $rackTags.ContainsKey($tag.ToLower())) {
            $errors.Add("$activeIniLabel`:$lineNo unknown rack tag '|$tag' (no '${tag}Positions=' defined in $activeIniLabel)")
          }
        }
      }
    }

    if ($hasModIni -and $curSec -match '^weaponsystem\d+([a-z0-9_\-]+)$') {
      $curLoadoutKey2 = $Matches[1]
      if ($curLoadoutKey2 -eq "empty" -and $clean -match '^Fuel\s*=\s*(.+)$') {
        $errors.Add("$activeIniLabel`:$lineNo [$curSec] defines Fuel=$($Matches[1].Trim()) in Empty loadout (violates loadout_names.ini clean Empty contract -- move external fuel to [WeaponSystem*Ferry])")
      }
      if ($clean -match '^SalvoFireAmount\s*=\s*(.+)$') {
        if (-not $modSectionSalvos.ContainsKey($curSec)) { $modSectionSalvos[$curSec] = New-Object System.Collections.Generic.List[object] }
        $modSectionSalvos[$curSec].Add([PSCustomObject]@{ Line = $lineNo; Value = $Matches[1].Trim() })
      }
      if ($clean -match '^SubModelsToHide\s*=\s*(.+)$') {
        $mhSet = New-Object System.Collections.Generic.HashSet[string]
        if (-not $modLoadoutHides.ContainsKey($curLoadoutKey2)) { $modLoadoutHides[$curLoadoutKey2] = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase) }
        foreach ($hm in ($Matches[1] -split ',')) {
          $hmt = $hm.Trim()
          if ($hmt -ne "") {
            [void]$mhSet.Add($hmt)
            [void]$modLoadoutHides[$curLoadoutKey2].Add($hmt)
            [void]$modAllHiddenSubmodels.Add($hmt)
          }
        }
        $modSectionHides[$curSec] = $mhSet
      }
    }

    # Validate Ammunition= and DateBased_* references (vanilla munitions only + IOC sanity warning)
    if ($hasModIni -and $clean -match '^(Ammunition|Ammo|DateBased_[A-Za-z0-9_\-]+)\s*=\s*(.+)$') {
      $key = $Matches[1]
      $rhs = $Matches[2]
      if ($key -match '^DateBased_') {
        foreach ($seg in ($rhs -split '\|')) {
          $sp = $seg -split ','
          if ($sp.Count -ge 2) {
            $yrStr = $sp[0].Trim()
            $mStr = $sp[1].Trim().ToLower()
            if ($yrStr -match '^\d{4}$' -and $origAmmoIoc.ContainsKey($mStr) -and [int]$yrStr -lt $origAmmoIoc[$mStr]) {
              $warnings.Add("$activeIniLabel`:$lineNo $key year $yrStr is earlier than vanilla IOCDate $($origAmmoIoc[$mStr]) for '$mStr'")
            }
            if ($yrStr -match '^\d{4}$' -and $wsHistoricalIoc.ContainsKey($mStr) -and [int]$yrStr -lt $wsHistoricalIoc[$mStr]) {
              $warnings.Add("$activeIniLabel`:$lineNo $key year $yrStr predates WEAPON_SOURCES.md historical IOC $($wsHistoricalIoc[$mStr]) for '$mStr'")
            }
          }
        }
      }
      $tokens = $rhs -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" }
      foreach ($tok in $tokens) {
        $parts = $tok -split '[:|]'
        foreach ($part in $parts) {
          $p = $part.Trim()
          if ($p -eq "" -or $p -match '^\d{1,4}(-\d{2}(-\d{2})?)?$' -or $p -match '^(none|empty|null|true|false)$') { continue }
          $pLower = $p.ToLower()
          if ($dateBasedKeys.ContainsKey($pLower)) { continue }
          if ($origAmmoSet.Count -gt 0 -and -not $origAmmoSet.ContainsKey($pLower)) {
            $errors.Add("$activeIniLabel`:$lineNo unknown ammunition '$p' in $key (not in vanilla 471 ammunition/*.ini)")
          }
        }
      }
    }
  }

  if ($hasModIni) {
    # Orphan SalvoFireAmount check
    foreach ($sk in $modSectionSalvos.Keys) {
      foreach ($svObj in $modSectionSalvos[$sk]) {
        $svMun = ($svObj.Value -split ',')[0].Trim().ToLower()
        $hasMun = ($modSectionMuns.ContainsKey($sk) -and $modSectionMuns[$sk].Contains($svMun))
        if ($svMun -ne "" -and -not $hasMun) {
          $errors.Add("$activeIniLabel`:$($svObj.Line) orphan SalvoFireAmount='$($svObj.Value)' in [$sk] (munition '$svMun' is not mounted in that loadout)")
        }
      }
    }

    # Vanilla mission-contract check: never remove a loadout key referenced by original/missions/ that existed in vanilla
    if ($missionContracts.ContainsKey($acId)) {
      $modAvailSet = @{}
      foreach ($mk in $modLoadoutList) { $modAvailSet[$mk.ToLower()] = $true }
      foreach ($bi in @("empty", "ferry", "default")) {
        foreach ($sn in $sectionNames.Keys) {
          if ($sn -match ('^weaponsystem\d+' + $bi + '$')) { $modAvailSet[$bi] = $true; break }
        }
      }
      foreach ($reqKeyLower in $missionContracts[$acId].Keys) {
        if ($origLoadoutKeysForAc.ContainsKey($reqKeyLower) -and -not $modAvailSet.ContainsKey($reqKeyLower)) {
          $mcObj = $missionContracts[$acId][$reqKeyLower]
          $errors.Add("$activeIniLabel breaks vanilla mission contract: loadout '$($mcObj.Key)' required by original/missions/$($mcObj.Mission) was removed")
        }
      }
    }

    # SubModelsToHide regression check vs vanilla (flags newly hidden submodels on loaded aircraft)
    foreach ($sk in $modSectionHides.Keys) {
      if (-not $modSectionStations.ContainsKey($sk)) { continue }
      $origSet = if ($origHideBySection.ContainsKey($sk)) { $origHideBySection[$sk] } else { $null }
      foreach ($hm in $modSectionHides[$sk]) {
        $inSameOrig = ($null -ne $origSet -and $origSet.Contains($hm))
        if (-not $inSameOrig -and -not $origAllHiddenUnderStores.Contains($hm)) {
          $warnings.Add("$activeIniLabel [$sk] hides submodel '$hm' while carrying stores, which vanilla never hid under stores (verify 3D underside/quarter fit in-game)")
        }
      }
    }

    # Duplicate DateBased_* on distinct rack tags in the same loadout
    foreach ($lkDb in $modLoadoutDbRacks.Keys) {
      foreach ($dbKeyName in $modLoadoutDbRacks[$lkDb].Keys) {
        if ($modLoadoutDbRacks[$lkDb][$dbKeyName].Count -gt 1) {
          $rList = (@($modLoadoutDbRacks[$lkDb][$dbKeyName] | Sort-Object)) -join '/'
          $warnings.Add("$activeIniLabel loadout '$lkDb' assigns '$dbKeyName' to multiple distinct rack tags ($rList) -- verify this is not a copy-paste bug")
        }
      }
    }

    # TER/MER SubModelsToHide sibling parity warning
    $terMerSubmodels = @($modAllHiddenSubmodels | Where-Object { $_ -match '(?i)(^|_)(TER|MER)(_|$)' } | Sort-Object)
    if ($terMerSubmodels.Count -gt 0) {
      $allModLoadoutKeys = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)
      foreach ($sn in $sectionNames.Keys) {
        if ($sn -match '^weaponsystem\d+([a-z0-9_\-]+)$') { [void]$allModLoadoutKeys.Add($Matches[1]) }
      }
      foreach ($lkH in ($allModLoadoutKeys | Sort-Object)) {
        $usesTerMer = $false
        if ($modLoadoutRackTags.ContainsKey($lkH)) {
          foreach ($rtH in $modLoadoutRackTags[$lkH]) {
            if ($rtH -match '(?i)(TER|MER)') { $usesTerMer = $true; break }
          }
        }
        if (-not $usesTerMer) {
          $lkHideSet = if ($modLoadoutHides.ContainsKey($lkH)) { $modLoadoutHides[$lkH] } else { $null }
          $unhidden = @($terMerSubmodels | Where-Object { $null -eq $lkHideSet -or -not $lkHideSet.Contains($_) })
          if ($unhidden.Count -gt 0) {
            $warnings.Add("$activeIniLabel loadout '$lkH' mounts no TER/MER rack tag yet leaves submodel(s) '$($unhidden -join ', ')' unhidden")
          }
        }
      }
    }
  }

  # 5a-reverse-ioc. Reverse IOC cross-check against docs/WEAPON_SOURCES.md across all audited aircraft
  if ($wsHistoricalIoc.Count -gt 0 -and $origSquadronService.ContainsKey($acId)) {
    $sqInfo = $origSquadronService[$acId]
    $iocWarned = @{}
    foreach ($secKey in ($sectionNames.Keys | Sort-Object)) {
      if ($secKey -notmatch '^weaponsystem\d+([a-z0-9_\-]+)$') { continue }
      $lkRaw = $Matches[1]
      if ($lkRaw -eq "empty") { continue }

      # Determine effective earliest availability year for this loadout section
      $effYear = $null
      $effSource = ""
      if ($loadoutDates.ContainsKey($lkRaw)) {
        $effYear = [int]$loadoutDates[$lkRaw]
        $effSource = "LoadoutDate_$lkRaw=$effYear"
      } elseif ($lkRaw -match '^([a-z0-9\-]+)_([a-z0-9\-]+)$') {
        $baseLk = $Matches[1]
        $natLk = $Matches[2]
        if ($loadoutDates.ContainsKey($baseLk)) {
          $effYear = [int]$loadoutDates[$baseLk]
          $effSource = "LoadoutDate_$baseLk=$effYear"
        } elseif ($sqInfo.ByNation.ContainsKey($natLk)) {
          $effYear = $sqInfo.ByNation[$natLk]
          $effSource = "ServiceDate($natLk)=$effYear"
        } elseif ($null -ne $sqInfo.DefaultYear) {
          $effYear = $sqInfo.DefaultYear
          $effSource = "ServiceDate=$effYear"
        }
      } elseif ($null -ne $sqInfo.DefaultYear) {
        $effYear = $sqInfo.DefaultYear
        $effSource = "ServiceDate=$effYear"
      }
      if ($null -eq $effYear) { continue }

      # Check direct station mounts + container children
      if ($modSectionDirectMuns.ContainsKey($secKey)) {
        foreach ($dm in ($modSectionDirectMuns[$secKey] | Sort-Object)) {
          if ($wsHistoricalIoc.ContainsKey($dm) -and $effYear -lt $wsHistoricalIoc[$dm]) {
            $wk = "$lkRaw|$dm"
            if (-not $iocWarned.ContainsKey($wk)) {
              $iocWarned[$wk] = $true
              $warnings.Add("Reverse IOC ($activeIniLabel): loadout '$lkRaw' ($effSource) mounts '$dm' before WEAPON_SOURCES.md historical IOC $($wsHistoricalIoc[$dm])")
            }
          }
        }
      }
      # Check DateBased_* baseline (0,<mun>) entries referenced by this loadout
      if ($modSectionDbRefs.ContainsKey($secKey)) {
        foreach ($dbr in ($modSectionDbRefs[$secKey] | Sort-Object)) {
          if (-not $dateBasedMap.ContainsKey($dbr)) { continue }
          foreach ($seg in ($dateBasedMap[$dbr] -split '\|')) {
            $sp = $seg -split ','
            if ($sp.Count -ge 2 -and $sp[0].Trim() -eq "0") {
              $baseM = $sp[1].Trim().ToLower()
              $checkList = @($baseM)
              if ($origAmmoChildren.ContainsKey($baseM)) { $checkList += $origAmmoChildren[$baseM] }
              foreach ($cm in $checkList) {
                if ($wsHistoricalIoc.ContainsKey($cm) -and $effYear -lt $wsHistoricalIoc[$cm]) {
                  $wk = "$lkRaw|$cm"
                  if (-not $iocWarned.ContainsKey($wk)) {
                    $iocWarned[$wk] = $true
                    $warnings.Add("Reverse IOC ($activeIniLabel): loadout '$lkRaw' ($effSource) uses $dbr baseline '$cm' before WEAPON_SOURCES.md historical IOC $($wsHistoricalIoc[$cm])")
                  }
                }
              }
            }
          }
        }
      }
    }
  }

  # 5b. Validate deterministic dossier format
  $dossierPath = Join-Path $RepoRoot ("docs\research\{0}\{1}.md" -f $prefix, $acId)
  $dossierStatus = ""
  if (-not (Test-Path $dossierPath)) {
    $errors.Add("Missing research dossier for $nameLower`: expected docs/research/$prefix/$acId.md")
  } else {
    $checkedDossiers++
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

    # Required metadata bullets (strictly canonical header keys only before first H2)
    if ($dossierRaw -notmatch ('(?m)^-\s+\*\*Sea Power Aircraft ID:\*\*\s+`' + [regex]::Escape($acId) + '`')) {
      $errors.Add("Dossier docs/research/$prefix/$acId.md missing required metadata '- **Sea Power Aircraft ID:** ``$acId``'")
    }
    if ($dossierRaw -notmatch '(?m)^-\s+\*\*Squadron Service Window:\*\*\s+.+') {
      $errors.Add("Dossier docs/research/$prefix/$acId.md missing required metadata '- **Squadron Service Window:**'")
    }
    if ($dossierRaw -notmatch '(?m)^-\s+\*\*Modeled Variant:\*\*\s+.+') {
      $errors.Add("Dossier docs/research/$prefix/$acId.md missing required metadata '- **Modeled Variant:**'")
    }
    if ($hasModIni) {
      if ($dossierRaw -notmatch ('(?m)^-\s+\*\*Mod Override File:\*\*\s+`mod/aircraft/' + [regex]::Escape($acId) + '\.ini`')) {
        $errors.Add("Dossier docs/research/$prefix/$acId.md missing required metadata '- **Mod Override File:** ``mod/aircraft/$acId.ini``'")
      }
    } else {
      if ($dossierRaw -notmatch '(?m)^-\s+\*\*Mod Override File:\*\*\s+None\s*\(vanilla loadouts verified accurate\)') {
        $errors.Add("Dossier docs/research/$prefix/$acId.md has no mod/aircraft/$acId.ini and must declare '- **Mod Override File:** None (vanilla loadouts verified accurate)'")
      }
    }
    $allowedMetaKeys = @("Sea Power Aircraft ID", "Squadron Service Window", "Modeled Variant", "Status Notes", "Mod Override File")
    $headerPart = ($dossierRaw -split '(?m)^## ')[0]
    foreach ($hm in [regex]::Matches($headerPart, '(?m)^-\s+\*\*([^:*]+):\*\*')) {
      $mk = $hm.Groups[1].Value.Trim()
      if ($allowedMetaKeys -notcontains $mk) {
        $errors.Add("Dossier docs/research/$prefix/$acId.md has non-canonical metadata bullet '- **${mk}:**'")
      }
    }

    # Strictly the 5 canonical H2 section headings in exact order (zero ad-hoc extra H2 headings)
    $actualH2 = @([regex]::Matches($dossierRaw, '(?m)^## .+$') | ForEach-Object { $_.Value.Trim() })
    if ($actualH2.Count -ne $requiredHeadings.Count) {
      $errors.Add("Dossier docs/research/$prefix/$acId.md must have exactly $($requiredHeadings.Count) canonical H2 headings (found $($actualH2.Count): $($actualH2 -join '; '))")
    } else {
      for ($hi = 0; $hi -lt $requiredHeadings.Count; $hi++) {
        if ($actualH2[$hi] -ne $requiredHeadings[$hi]) {
          $errors.Add("Dossier docs/research/$prefix/$acId.md H2 #$($hi + 1) is '$($actualH2[$hi])', expected '$($requiredHeadings[$hi])'")
        }
      }
    }

    # Helper: extract body of an H2 section
    $getSectionBody = {
      param([string]$raw, [string]$heading)
      $sm = [regex]::Match($raw, '(?ms)^' + [regex]::Escape($heading) + '\r?\n(.*?)(^## |\z)')
      if ($sm.Success) { return $sm.Groups[1].Value }
      return ""
    }

    # Helper: split a Markdown table row on unescaped pipe characters
    $splitMdRow = {
      param([string]$row)
      $t = $row.Trim()
      if ($t.StartsWith('|')) { $t = $t.Substring(1) }
      if ($t.EndsWith('|')) { $t = $t.Substring(0, $t.Length - 1) }
      return @([regex]::Split($t, '(?<!\\)\|') | ForEach-Object { $_.Trim() })
    }

    # Table 1: Exact 5-column Weapon IOC / FOC Reconciliation table
    $expectedT1Header = '| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |'
    $t1Body = & $getSectionBody $dossierRaw '## Weapon IOC / FOC Reconciliation'
    if ($t1Body -ne "") {
      if ($t1Body -notmatch ('(?m)^' + [regex]::Escape($expectedT1Header) + '\r?$')) {
        $errors.Add("Dossier docs/research/$prefix/$acId.md missing exact Table 1 header: $expectedT1Header")
      } else {
        $t1Rows = 0
        foreach ($tl in ($t1Body -split "`r?`n")) {
          if ($tl -notmatch '^\|') { continue }
          if ($tl.Trim() -eq $expectedT1Header -or $tl -match '^\|\s*:?---') { continue }
          $cols = & $splitMdRow $tl
          if ($cols.Count -ne 5) {
            $errors.Add("Dossier docs/research/$prefix/$acId.md Table 1 row has $($cols.Count) columns (expected 5): $tl")
          }
          $t1Rows++
        }
        if ($t1Rows -eq 0) {
          $errors.Add("Dossier docs/research/$prefix/$acId.md Table 1 has 0 data rows")
        }
      }
    }

    # Table 2: Exact 4-column Hardpoint Mapping table
    $t2IniPathRef = if ($hasModIni) { "mod/aircraft/$acId.ini" } else { "original/aircraft/$acId.ini" }
    $expectedT2Header = '| Sea Power Station | Real Station | Position | Supported Racks / Stores in `' + $t2IniPathRef + '` |'
    $t2Body = & $getSectionBody $dossierRaw '## Hardpoint Mapping'
    if ($t2Body -ne "") {
      if ($t2Body -notmatch ('(?m)^' + [regex]::Escape($expectedT2Header) + '\r?$')) {
        $errors.Add("Dossier docs/research/$prefix/$acId.md missing exact Table 2 header: $expectedT2Header")
      } else {
        $t2Rows = 0
        foreach ($tl in ($t2Body -split "`r?`n")) {
          if ($tl -notmatch '^\|') { continue }
          if ($tl.Trim() -eq $expectedT2Header -or $tl -match '^\|\s*:?---') { continue }
          $cols = & $splitMdRow $tl
          if ($cols.Count -ne 4) {
            $errors.Add("Dossier docs/research/$prefix/$acId.md Table 2 row has $($cols.Count) columns (expected 4): $tl")
          }
          $t2Rows++
        }
        if ($t2Rows -eq 0) {
          $errors.Add("Dossier docs/research/$prefix/$acId.md Table 2 has 0 data rows")
        }
      }
    }

    # Table 3: Exact 6-column Loadout Audit table (1 row per key, strict Date Gate & Verdict tags)
    $expectedT3Header = '| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |'
    $t3Body = & $getSectionBody $dossierRaw '## Loadout Audit'
    if ($t3Body -ne "") {
      if ($t3Body -notmatch ('(?m)^' + [regex]::Escape($expectedT3Header) + '\r?$')) {
        $errors.Add("Dossier docs/research/$prefix/$acId.md missing exact Table 3 header: $expectedT3Header")
      } else {
        $t3Rows = 0
        $auditedKeys = @{}
        foreach ($tl in ($t3Body -split "`r?`n")) {
          if ($tl -notmatch '^\|') { continue }
          if ($tl.Trim() -eq $expectedT3Header -or $tl -match '^\|\s*:?---') { continue }
          $cols = & $splitMdRow $tl
          if ($cols.Count -ne 6) {
            $errors.Add("Dossier docs/research/$prefix/$acId.md Table 3 row has $($cols.Count) columns (expected 6): $tl")
            continue
          }
          $t3Rows++
          $lkCell = $cols[0]
          $dgCell = $cols[1]
          $vdCell = $cols[4]
          $hbCell = $cols[5]

          $lkKey = ""
          if ($lkCell -notmatch '^`([A-Za-z0-9_\-]+)`$') {
            $errors.Add("Dossier docs/research/$prefix/$acId.md Table 3 Loadout Key must be a single backticked key (found '$lkCell')")
          } else {
            $lkKey = $Matches[1].ToLower()
            if ($auditedKeys.ContainsKey($lkKey)) {
              $errors.Add("Dossier docs/research/$prefix/$acId.md Table 3 has duplicate Loadout Key '$($Matches[1])'")
            } else {
              $auditedKeys[$lkKey] = $vdCell
            }
          }

          if ($dgCell -notmatch '^(\d{4}|-)$') {
            $errors.Add("Dossier docs/research/$prefix/$acId.md Table 3 Date Gate for $lkCell must be YYYY or '-' (found '$dgCell')")
          } elseif ($lkKey -ne "" -and $vdCell -ne '`REMOVED`') {
            $expectedDgCell = if ($loadoutDates.ContainsKey($lkKey)) { $loadoutDates[$lkKey] } else { "-" }
            if ($dgCell -ne $expectedDgCell) {
              $errors.Add("Dossier docs/research/$prefix/$acId.md Table 3 Date Gate for $lkCell is '$dgCell', but mod/aircraft/$acId.ini has '$expectedDgCell'")
            }
          }

          if ($vdCell -notmatch '^`(HISTORICAL_VERIFIED|AUTHENTIC_FLAGGED|REMOVED)`$') {
            $errors.Add("Dossier docs/research/$prefix/$acId.md Table 3 Verdict for $lkCell must be strictly HISTORICAL_VERIFIED, AUTHENTIC_FLAGGED, or REMOVED (found '$vdCell')")
          } else {
            $rowVerdict = $Matches[1]
            if ($dossierStatus -eq "HISTORICAL_VERIFIED" -and $rowVerdict -eq "AUTHENTIC_FLAGGED") {
              $errors.Add("Dossier docs/research/$prefix/$acId.md has HISTORICAL_VERIFIED badge but Table 3 row $lkCell is AUTHENTIC_FLAGGED")
            }
          }

          if ([string]::IsNullOrWhiteSpace($hbCell)) {
            $errors.Add("Dossier docs/research/$prefix/$acId.md Table 3 row $lkCell has empty Historical Basis")
          }
        }
        if ($t3Rows -eq 0) {
          $errors.Add("Dossier docs/research/$prefix/$acId.md Table 3 has 0 data rows")
        }
        foreach ($activeKey in $modLoadoutList) {
          $akLower = $activeKey.ToLower()
          if (-not $auditedKeys.ContainsKey($akLower)) {
            $errors.Add("Dossier docs/research/$prefix/$acId.md Table 3 missing active AvailableLoadouts key '$activeKey'")
          } elseif ($auditedKeys[$akLower] -eq '`REMOVED`') {
            $errors.Add("Dossier docs/research/$prefix/$acId.md Table 3 marks active AvailableLoadouts key '$activeKey' as REMOVED")
          }
        }
      }
    }

    # Numbered Markdown-link citations under Primary & Accredited Sources (zero bare URLs, zero ad-hoc Tier prefixes)
    $srcBody = & $getSectionBody $dossierRaw '## Primary & Accredited Sources'
    if ($srcBody -ne "") {
      if ($srcBody -notmatch '(?m)^\d+\.\s+.*\[[^\]]+\]\(https?://[^\)]+\)') {
        $errors.Add("Dossier docs/research/$prefix/$acId.md must contain numbered Markdown-link citations under '## Primary & Accredited Sources'")
      }
      if ($srcBody -match '(?<!\()https?://') {
        $errors.Add("Dossier docs/research/$prefix/$acId.md has bare URL(s) under '## Primary & Accredited Sources' (wrap all URLs in Markdown links [Title](https://...))")
      }
      if ($srcBody -match '\*\*Tier\s+[1-4]:\*\*') {
        $errors.Add("Dossier docs/research/$prefix/$acId.md has ad-hoc '**Tier N:**' prefix under '## Primary & Accredited Sources' (use plain numbered Markdown links)")
      }
    }

    # Standardized In-Game Verification bullets
    $verBody = & $getSectionBody $dossierRaw '## In-Game Verification'
    if ($verBody -ne "") {
      if ($verBody -notmatch '(?m)^-\s+\*\*Automated Validation:\*\*\s+.+') {
        $errors.Add("Dossier docs/research/$prefix/$acId.md '## In-Game Verification' missing '- **Automated Validation:**' bullet")
      }
      if ($verBody -notmatch '(?m)^-\s+\*\*Visual & Session Log Check:\*\*\s+.+') {
        $errors.Add("Dossier docs/research/$prefix/$acId.md '## In-Game Verification' missing '- **Visual & Session Log Check:**' bullet")
      }
    }

    # Avoid unnecessary author/slug log-filter shorthand in per-aircraft dossiers
    if ($dossierRaw -match '(?i)rubbeldiekatz') {
      $errors.Add("Dossier docs/research/$prefix/$acId.md should not mention 'rubbeldiekatz' (use 'mod or aircraft errors/warnings' instead)")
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
      $expectedModCount = if ($hasModIni) { [string]$modLoadoutList.Count } else { "-" }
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

# 6b. Shared Weapon IOC & Primary Source Registry already validated & pre-loaded in Section 4b ($weaponSourceRows rows, $($wsHistoricalIoc.Count) parsed IOC years).

# 6c. Validate Validated Game & Vanilla Bugs registry (docs/GAME_BUGS.md)
$gameBugsPath = Join-Path $RepoRoot "docs\GAME_BUGS.md"
$gameBugRows = 0
if (-not (Test-Path $gameBugsPath)) {
  $errors.Add("Missing required file: docs/GAME_BUGS.md")
} else {
  $gbRaw = Get-Content $gameBugsPath -Raw -Encoding UTF8
  if ($gbRaw -match 'https?://([a-z]+\.)?wikipedia\.org/') {
    $errors.Add("Tier 4 source policy violation: wikipedia.org URL found in docs/GAME_BUGS.md")
  }
  if ($gbRaw -match '(?<!\()https?://') {
    $errors.Add("docs/GAME_BUGS.md has bare URL(s) (wrap all URLs in Markdown links [Title](https://...))")
  }
  if ($gbRaw -match '(?i)\bTODO\b|example\.invalid') {
    $errors.Add("docs/GAME_BUGS.md contains unresolved TODO or placeholder URL")
  }
  $expectedGbHeader = '| Bug ID | Category | Sea Power Build | Affected Units / Scope | Status | Root Cause & Validation Evidence | Mod Workaround / Resolution |'
  if ($gbRaw -notmatch ('(?m)^' + [regex]::Escape($expectedGbHeader) + '\r?$')) {
    $errors.Add("docs/GAME_BUGS.md missing canonical 7-column table header: $expectedGbHeader")
  }
  $gbSeen = @{}
  $gbLineNo = 0
  foreach ($gl in (Get-Content $gameBugsPath -Encoding UTF8)) {
    $gbLineNo++
    if ($gl -notmatch '^\|') { continue }
    if ($gl -match '^\|\s*Bug ID\s*\|' -or $gl -match '^\|\s*---') { continue }
    $gt = $gl.Trim()
    if ($gt.StartsWith('|')) { $gt = $gt.Substring(1) }
    if ($gt.EndsWith('|')) { $gt = $gt.Substring(0, $gt.Length - 1) }
    $gCols = [regex]::Split($gt, '(?<!\\)\|') | ForEach-Object { $_.Trim() }
    if ($gCols.Count -ne 7) {
      $errors.Add("docs/GAME_BUGS.md:$gbLineNo expected 7 table columns, found $($gCols.Count)")
      continue
    }
    $gameBugRows++
    $gbIdRaw = $gCols[0]
    $gbStatusRaw = $gCols[4]
    if ($gbIdRaw -notmatch '^`BUG-\d{3}`$') {
      $errors.Add("docs/GAME_BUGS.md:$gbLineNo Bug ID must match format ``BUG-NNN`` (found '$gbIdRaw')")
    } else {
      if ($gbSeen.ContainsKey($gbIdRaw)) {
        $errors.Add("docs/GAME_BUGS.md:$gbLineNo duplicate Bug ID $gbIdRaw")
      } else {
        $gbSeen[$gbIdRaw] = $true
      }
    }
    if ($gbStatusRaw -notmatch '^`(UPSTREAM_OPEN|FIXED_IN_MOD|UPSTREAM_FIXED)`$') {
      $errors.Add("docs/GAME_BUGS.md:$gbLineNo Status must be ``UPSTREAM_OPEN``, ``FIXED_IN_MOD``, or ``UPSTREAM_FIXED`` (found '$gbStatusRaw')")
    }
    for ($ci = 1; $ci -lt 7; $ci++) {
      if ([string]::IsNullOrWhiteSpace($gCols[$ci])) {
        $errors.Add("docs/GAME_BUGS.md:$gbLineNo column $($ci + 1) cannot be empty")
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
Write-Host ("Checked research dossiers  : {0}" -f $checkedDossiers)
Write-Host ("Vanilla aircraft catalog   : {0}" -f $origAircraftSet.Count)
Write-Host ("Vanilla ammunition catalog : {0}" -f $origAmmoSet.Count)
Write-Host ("Vanilla loadout keys       : {0}" -f $origLoadoutKeys.Count)
Write-Host ("Vanilla mission contracts  : {0} aircraft" -f $missionContracts.Count)
Write-Host ("Verification matrix rows   : {0}" -f $matrixRows.Count)
Write-Host ("Asset gap catalog rows     : {0}" -f $assetGapRows)
Write-Host ("Weapon source registry     : {0} ({1} parsed IOC years)" -f $weaponSourceRows, $wsHistoricalIoc.Count)
Write-Host ("Game bug registry rows     : {0}" -f $gameBugRows)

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
