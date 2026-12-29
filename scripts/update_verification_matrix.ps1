[CmdletBinding()]
param(
  [string]$RepoRoot = "",
  [string]$SeaPowerOriginal = "C:\Program Files (x86)\Steam\steamapps\common\Sea Power\Sea Power_Data\StreamingAssets\original"
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($RepoRoot)) { $RepoRoot = Split-Path -Parent $PSScriptRoot }

if (-not (Test-Path $SeaPowerOriginal)) {
  Write-Error "Sea Power original folder not found at: $SeaPowerOriginal"
  exit 1
}

$origAircraftDir = Join-Path $SeaPowerOriginal "aircraft"
$namesPath = Join-Path $SeaPowerOriginal "language_en\aircraft_names.ini"
$modAircraftDir = Join-Path $RepoRoot "mod\aircraft"
$outPath = Join-Path $RepoRoot "docs\VERIFICATION_MATRIX.md"

$pilotIds = @(
  "usn_f-14a",
  "usn_a-6e",
  "rn_frs1",
  "usn_sh-3h",
  "wp_su-24m"
)

$nonHistorical = @(
  "usn_v-19a",
  "wp_mig-28",
  "wp_p-42",
  "wp_p-42_rldn",
  "wp_taifun",
  "wp_taifun_ew",
  "wp_mig-23a"
)

function Get-LoadoutInfo {
  param([string]$IniPath)
  $raw = Get-Content $IniPath -Raw -Encoding UTF8
  $count = 0
  if ($raw -match '(?m)^AvailableLoadouts\s*=\s*(.+)$') {
    $items = $Matches[1] -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" }
    $count = @($items).Count
  }
  $dateGated = ($raw -match '(?m)^(DateBased_|LoadoutDate_)')
  return [PSCustomObject]@{
    Count     = $count
    DateGated = $dateGated
  }
}

# Load localized display names from original/language_en/aircraft_names.ini (and aircraft_names/*.ini)
# Sea Power format is:
#   [<aircraft_id>]
#   Default=LongName,ShortName
# Take LongName (first comma-separated segment) for clean display.
$displayNames = @{}
$nameFiles = New-Object System.Collections.Generic.List[string]
if (Test-Path $namesPath) { $nameFiles.Add($namesPath) }
$namesSubDir = Join-Path $SeaPowerOriginal "language_en\aircraft_names"
if (Test-Path $namesSubDir) {
  Get-ChildItem $namesSubDir -Filter "*.ini" -File | ForEach-Object { $nameFiles.Add($_.FullName) }
}
foreach ($nf in $nameFiles) {
  $currentSection = ""
  foreach ($line in (Get-Content $nf -Encoding UTF8)) {
    $clean = ($line -split '//|#')[0].Trim()
    if ($clean -match '^\[([A-Za-z0-9_\-]+)\]$') {
      $currentSection = $Matches[1].Trim().ToLower()
      continue
    }
    if ($currentSection -ne "" -and $clean -match '^Default\s*=\s*(.+)$') {
      $longName = ($Matches[1].Trim() -split ',')[0].Trim()
      if ($longName -ne "") {
        $displayNames[$currentSection] = $longName
      }
    }
  }
}

$origFiles = Get-ChildItem $origAircraftDir -Filter "*.ini" -File |
  Where-Object { $_.Name -notlike "*_squadrons.ini" -and $_.Name -ne "shared_settings.ini" } |
  Sort-Object { $_.BaseName.ToLower() }

$rows = New-Object System.Collections.Generic.List[object]

foreach ($f in $origFiles) {
  $id = $f.BaseName.ToLower()
  $prefix = ($id -split '_')[0]

  $vName = if ($displayNames.ContainsKey($id)) { $displayNames[$id] } else { "$id (unlocalized)" }
  $origInfo = Get-LoadoutInfo -IniPath $f.FullName

  $modIniPath = Join-Path $modAircraftDir ($id + ".ini")
  $hasMod = Test-Path $modIniPath
  $modCountStr = "-"
  $isDateGated = $origInfo.DateGated

  if ($hasMod) {
    $modInfo = Get-LoadoutInfo -IniPath $modIniPath
    $modCountStr = [string]$modInfo.Count
    $isDateGated = $modInfo.DateGated
  }

  $dossierRel = "research/$prefix/$id.md"
  $dossierFull = Join-Path $RepoRoot ("docs\research\{0}\{1}.md" -f $prefix, $id)
  $dossierLink = "-"
  $dossierStatus = ""

  if (Test-Path $dossierFull) {
    $dossierLink = "[$id.md]($dossierRel)"
    $dLines = Get-Content $dossierFull -Encoding UTF8
    if ($dLines.Count -ge 3) {
      $badgeLine = $dLines[2].Trim()
      if ($badgeLine -eq '![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)') {
        $dossierStatus = "HISTORICAL_VERIFIED"
      } elseif ($badgeLine -eq '![Verification Status: AUTHENTIC_FLAGGED](https://img.shields.io/badge/Verification%20Status-AUTHENTIC__FLAGGED-d29922)') {
        $dossierStatus = "AUTHENTIC_FLAGGED"
      }
    }
  }

  # Deterministic phase & status assignment
  $phase = ""
  $status = ""

  if ($nonHistorical -contains $id) {
    $phase = "6"
    $status = "NON_HISTORICAL_AIRFRAME"
  } elseif ($origInfo.Count -eq 0) {
    $phase = "6"
    $status = "UNARMED_NO_LOADOUT"
  } else {
    if ($pilotIds -contains $id) {
      $phase = "1"
    } elseif ($prefix -in @("usn", "usmc", "usaf")) {
      $phase = "2"
    } elseif ($prefix -in @("rn", "raf", "ara")) {
      $phase = "3"
    } elseif ($prefix -eq "wp") {
      $phase = "4"
    } else {
      $phase = "5"
    }

    if ($hasMod -and $dossierStatus -ne "") {
      $status = $dossierStatus
    } elseif (-not $hasMod -and $dossierStatus -ne "") {
      $dRaw = Get-Content $dossierFull -Raw -Encoding UTF8
      if ($dRaw -match '(?m)^-\s+\*\*Mod Override File:\*\*\s+None\s*\(vanilla loadouts verified accurate\)') {
        $status = $dossierStatus
      } else {
        $status = "IN_PROGRESS"
      }
    } elseif ($hasMod) {
      $status = "IN_PROGRESS"
    } else {
      $status = "PENDING"
    }
  }

  $rows.Add([PSCustomObject]@{
    Id              = $id
    VanillaName     = $vName
    Prefix          = $prefix
    VanillaLoadouts = $origInfo.Count
    ModdedLoadouts  = $modCountStr
    DateGated       = if ($isDateGated) { "Yes" } else { "No" }
    Phase           = $phase
    Status          = $status
    Dossier         = $dossierLink
  })
}

$phaseMeta = @(
  @{ Name = "1"; Scope = "Pilot Batch (5 Flagships)" },
  @{ Name = "2"; Scope = "US Naval, Marine & Air Force" },
  @{ Name = "3"; Scope = "South Atlantic 1982 & UK Forces" },
  @{ Name = "4"; Scope = "Warsaw Pact / Soviet Aviation" },
  @{ Name = "5"; Scope = "Allied, Regional & PLA Forces" },
  @{ Name = "6"; Scope = "7 Non-Historical (Untouched) + 13 Unarmed Audit" }
)

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("# Verification Matrix ($($rows.Count) Vanilla Sea Power Aircraft)")
[void]$sb.AppendLine("")
[void]$sb.AppendLine('Generated deterministically by `scripts/update_verification_matrix.ps1` from Sea Power v0.9.3 (Build 261116) `original/aircraft/*.ini`, `mod/aircraft/*.ini`, and `docs/research/*/*.md`.')
[void]$sb.AppendLine("")
[void]$sb.AppendLine("## Summary Counts")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("| Phase | Scope | Verified / Flagged | Total |")
[void]$sb.AppendLine("|---:|---|---:|---:|")

$totalCompleted = 0
foreach ($pm in $phaseMeta) {
  $pRows = @($rows | Where-Object { $_.Phase -eq $pm.Name })
  $pDone = @($pRows | Where-Object { $_.Status -in @("HISTORICAL_VERIFIED", "AUTHENTIC_FLAGGED") }).Count
  $totalCompleted += $pDone
  [void]$sb.AppendLine("| $($pm.Name) | $($pm.Scope) | $pDone | $($pRows.Count) |")
}
[void]$sb.AppendLine("| **Total** | **All Vanilla Aircraft** | **$totalCompleted** | **$($rows.Count)** |")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("## Status Taxonomy")
[void]$sb.AppendLine("")
[void]$sb.AppendLine('- `PENDING`: Not yet researched or implemented.')
[void]$sb.AppendLine('- `HISTORICAL_VERIFIED`: Implemented and backed by Tier 1/2 primary sources with full citations.')
[void]$sb.AppendLine('- `AUTHENTIC_FLAGGED`: Implemented with explicit disclosure where primary documentation is ambiguous or vanilla munitions require an authentic substitute under the vanilla-munitions-only policy.')
[void]$sb.AppendLine('- `NON_HISTORICAL_AIRFRAME`: Left untouched at vanilla defaults.')
[void]$sb.AppendLine('- `UNARMED_NO_LOADOUT`: Vanilla aircraft with 0 `AvailableLoadouts` entries; audited in Phase 6.')
[void]$sb.AppendLine("")
[void]$sb.AppendLine("## Master Aircraft Table")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("| Aircraft ID | Vanilla Name | Prefix | Vanilla Loadouts | Modded Loadouts | Date-Gated | Phase | Status | Dossier |")
[void]$sb.AppendLine("|---|---|---|---:|---:|---|---:|---|---|")

foreach ($r in $rows) {
  [void]$sb.AppendLine("| ``$($r.Id)`` | $($r.VanillaName) | ``$($r.Prefix)`` | $($r.VanillaLoadouts) | $($r.ModdedLoadouts) | $($r.DateGated) | $($r.Phase) | ``$($r.Status)`` | $($r.Dossier) |")
}

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$finalText = $sb.ToString().Replace("`r`n", "`n")
[System.IO.File]::WriteAllText($outPath, $finalText, $utf8NoBom)

Write-Host ("Generated {0} with {1} aircraft ({2} completed)." -f $outPath, $rows.Count, $totalCompleted) -ForegroundColor Green
exit 0
