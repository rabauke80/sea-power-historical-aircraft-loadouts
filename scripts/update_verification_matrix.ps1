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
$assetsDir = Join-Path $RepoRoot "docs\assets"
$svgLightPath = Join-Path $assetsDir "verification-progress-light.svg"
$svgDarkPath = Join-Path $assetsDir "verification-progress-dark.svg"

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

  # Resolve dossier/mod completion status for in-scope historical military aircraft (Phases 1-4)
  $resolvedAuditStatus = ""
  if ($hasMod -and $dossierStatus -ne "") {
    $resolvedAuditStatus = $dossierStatus
  } elseif (-not $hasMod -and $dossierStatus -ne "") {
    $dRaw = Get-Content $dossierFull -Raw -Encoding UTF8
    if ($dRaw -match '(?m)^-\s+\*\*Mod Override File:\*\*\s+None\s*\(vanilla loadouts verified accurate\)') {
      $resolvedAuditStatus = $dossierStatus
    } else {
      $resolvedAuditStatus = "IN_PROGRESS"
    }
  } elseif ($hasMod) {
    $resolvedAuditStatus = "IN_PROGRESS"
  }

  # Deterministic phase & status assignment (127 in-scope historical military aircraft across Phases 1-4; 16 excluded)
  $phase = ""
  $status = ""

  if ($nonHistorical -contains $id) {
    $phase = "-"
    $status = "NON_HISTORICAL_AIRFRAME"
  } elseif ($prefix -eq "civ") {
    $phase = "-"
    $status = "EXCLUDED_CIVILIAN"
  } else {
    if ($prefix -in @("usn", "usmc", "usaf")) {
      $phase = "1"
    } elseif ($prefix -in @("rn", "raf", "ara")) {
      $phase = "2"
    } elseif ($prefix -eq "wp") {
      $phase = "3"
    } else {
      $phase = "4"
    }
    $status = if ($resolvedAuditStatus -ne "") { $resolvedAuditStatus } else { "PENDING" }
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
  @{ Name = "1"; Scope = "US Naval, Marine & Air Force"; ShortLabel = "US Naval, Marine & Air Force" },
  @{ Name = "2"; Scope = "South Atlantic 1982 & UK Forces"; ShortLabel = "South Atlantic 1982 & UK Forces" },
  @{ Name = "3"; Scope = "Warsaw Pact / Soviet Aviation"; ShortLabel = "Warsaw Pact / Soviet Aviation" },
  @{ Name = "4"; Scope = "Allied, Regional & PLA Forces"; ShortLabel = "Allied, Regional & PLA Forces" }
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

$totalInScope = 0
$totalCompleted = 0
$phaseStats = New-Object System.Collections.Generic.List[object]
foreach ($pm in $phaseMeta) {
  $pRows = @($rows | Where-Object { $_.Phase -eq $pm.Name })
  $pVer = @($pRows | Where-Object { $_.Status -eq "HISTORICAL_VERIFIED" }).Count
  $pFlg = @($pRows | Where-Object { $_.Status -eq "AUTHENTIC_FLAGGED" }).Count
  $pPen = $pRows.Count - ($pVer + $pFlg)
  $pDone = $pVer + $pFlg
  $totalInScope += $pRows.Count
  $totalCompleted += $pDone
  [void]$sb.AppendLine("| $($pm.Name) | $($pm.Scope) | $pDone | $($pRows.Count) |")
  $phaseStats.Add([PSCustomObject]@{
    Name       = $pm.Name
    Scope      = $pm.Scope
    ShortLabel = $pm.ShortLabel
    Total      = $pRows.Count
    Done       = $pDone
    Verified   = $pVer
    Flagged    = $pFlg
    Pending    = $pPen
  })
}

$exclCiv = @($rows | Where-Object { $_.Status -eq "EXCLUDED_CIVILIAN" }).Count
$exclNon = @($rows | Where-Object { $_.Status -eq "NON_HISTORICAL_AIRFRAME" }).Count
$exclTotal = $exclCiv + $exclNon

[void]$sb.AppendLine("| **Total (In Scope)** | **Historical Military Aircraft** | **$totalCompleted** | **$totalInScope** |")
[void]$sb.AppendLine("| **Excluded** | **$exclCiv Civilian (``civ_*``) + $exclNon Non-Historical** | **-** | **$exclTotal** |")
[void]$sb.AppendLine("| **All Vanilla** | **Complete Vanilla Catalog** | **$totalCompleted** | **$($rows.Count)** |")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("## Status Taxonomy")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("**In-Scope Audit States ($totalInScope historical military aircraft):**")
[void]$sb.AppendLine('- `HISTORICAL_VERIFIED`: Implemented (or verified clean at vanilla defaults) and backed by Tier 1/2 primary sources with full citations.')
[void]$sb.AppendLine('- `AUTHENTIC_FLAGGED`: Implemented with explicit disclosure where primary documentation is ambiguous or vanilla munitions require an authentic substitute under the vanilla-munitions-only policy.')
[void]$sb.AppendLine('- `PENDING`: Not yet researched or implemented.')
[void]$sb.AppendLine("")
[void]$sb.AppendLine("**Excluded From Audit Scope ($exclTotal untouched vanilla aircraft, Phase ``-``):**")
[void]$sb.AppendLine('- `EXCLUDED_CIVILIAN`: Civilian airliners and general aviation (`civ_*`); unarmed and excluded from ordnance changes.')
[void]$sb.AppendLine('- `NON_HISTORICAL_AIRFRAME`: Cancelled, fictional, or what-if airframes; left untouched at vanilla defaults.')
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

# Generate theme-adaptive horizontal stacked-bar SVGs for README.md (in-scope P1-P4, 3 pure audit states)
function Escape-Xml {
  param([string]$Text)
  return $Text.Replace("&", "&amp;").Replace("<", "&lt;").Replace(">", "&gt;").Replace('"', "&quot;")
}

function New-ProgressSvg {
  param(
    [hashtable]$Theme,
    [System.Collections.Generic.List[object]]$Stats,
    [int]$InScopeCount,
    [int]$TotalDone,
    [int]$AllVanillaCount,
    [int]$ExclCiv,
    [int]$ExclNon
  )

  $inv = [System.Globalization.CultureInfo]::InvariantCulture
  $totVer = ($Stats | Measure-Object -Property Verified -Sum).Sum
  $totFlg = ($Stats | Measure-Object -Property Flagged -Sum).Sum
  $totPen = ($Stats | Measure-Object -Property Pending -Sum).Sum
  $exclTotal = $ExclCiv + $ExclNon
  $pctStr = if ($InScopeCount -gt 0) { ([math]::Round(($TotalDone * 100.0) / $InScopeCount, 1)).ToString("0.0", $inv) } else { "0.0" }

  $barX = 292.0
  $barW = 376.0
  $fontStack = "-apple-system, BlinkMacSystemFont, 'Segoe UI', 'Noto Sans', Helvetica, Arial, sans-serif"

  $svg = New-Object System.Text.StringBuilder
  [void]$svg.AppendLine('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 266" width="760" height="266" role="img" aria-labelledby="vp-title vp-desc">')
  [void]$svg.AppendLine("  <title id=""vp-title"">Verification Progress: $TotalDone / $InScopeCount in-scope aircraft ($pctStr%)</title>")
  [void]$svg.AppendLine("  <desc id=""vp-desc"">Horizontal stacked bar breakdown across $InScopeCount in-scope historical military aircraft ($totVer Historical Verified, $totFlg Authentic Flagged, $totPen Pending); $exclTotal of $AllVanillaCount vanilla aircraft excluded ($ExclCiv civilian, $ExclNon non-historical).</desc>")
  [void]$svg.AppendLine('  <defs>')
  [void]$svg.AppendLine("    <clipPath id=""clip-total""><rect x=""$($barX.ToString('0', $inv))"" y=""24"" width=""$($barW.ToString('0', $inv))"" height=""16"" rx=""5""/></clipPath>")
  for ($i = 0; $i -lt $Stats.Count; $i++) {
    $ry = 68 + ($i * 30)
    [void]$svg.AppendLine("    <clipPath id=""clip-p$($i + 1)""><rect x=""$($barX.ToString('0', $inv))"" y=""$ry"" width=""$($barW.ToString('0', $inv))"" height=""12"" rx=""4""/></clipPath>")
  }
  [void]$svg.AppendLine('  </defs>')
  [void]$svg.AppendLine("  <rect x=""0.5"" y=""0.5"" width=""759"" height=""265"" rx=""10"" fill=""$($Theme.Bg)"" stroke=""$($Theme.Border)"" stroke-width=""1""/>")

  $addStackedBar = {
    param(
      [string]$ClipId,
      [double]$Y,
      [double]$H,
      [int]$RowTotal,
      [int]$Ver,
      [int]$Flg,
      [int]$Pen
    )
    $segs = @(
      @{ Count = $Ver; Fill = $Theme.Verified; Label = "Historical Verified" },
      @{ Count = $Flg; Fill = $Theme.Flagged;  Label = "Authentic Flagged" },
      @{ Count = $Pen; Fill = $Theme.Pending;  Label = "Pending" }
    )
    [void]$svg.AppendLine("  <g clip-path=""url(#$ClipId)"">")
    [void]$svg.AppendLine("    <rect x=""$($barX.ToString('0.##', $inv))"" y=""$($Y.ToString('0.##', $inv))"" width=""$($barW.ToString('0.##', $inv))"" height=""$($H.ToString('0.##', $inv))"" fill=""$($Theme.Pending)""/>")
    $curX = $barX
    $dividers = New-Object System.Collections.Generic.List[double]
    $seenNonZero = $false
    foreach ($s in $segs) {
      if ($s.Count -le 0 -or $RowTotal -le 0) { continue }
      if ($seenNonZero) { $dividers.Add($curX) }
      $seenNonZero = $true
      $w = ($s.Count / [double]$RowTotal) * $barW
      $wStr = $w.ToString("0.##", $inv)
      $xStr = $curX.ToString("0.##", $inv)
      $yStr = $Y.ToString("0.##", $inv)
      $hStr = $H.ToString("0.##", $inv)
      [void]$svg.AppendLine("    <rect x=""$xStr"" y=""$yStr"" width=""$wStr"" height=""$hStr"" fill=""$($s.Fill)""><title>$($s.Label): $($s.Count) / $RowTotal</title></rect>")
      $curX += $w
    }
    foreach ($dx in $dividers) {
      $dxStr = $dx.ToString("0.##", $inv)
      $y1Str = $Y.ToString("0.##", $inv)
      $y2Str = ($Y + $H).ToString("0.##", $inv)
      [void]$svg.AppendLine("    <line x1=""$dxStr"" y1=""$y1Str"" x2=""$dxStr"" y2=""$y2Str"" stroke=""$($Theme.Bg)"" stroke-width=""1.5""/>")
    }
    [void]$svg.AppendLine('  </g>')
  }

  # Total row (in-scope historical military aircraft)
  [void]$svg.AppendLine("  <text x=""20"" y=""36.5"" font-family=""$fontStack"" font-size=""13"" font-weight=""600"" fill=""$($Theme.Text)"">Total <tspan font-weight=""400"" fill=""$($Theme.Muted)"">($InScopeCount in-scope &#183; $pctStr%)</tspan></text>")
  & $addStackedBar "clip-total" 24 16 $InScopeCount $totVer $totFlg $totPen
  [void]$svg.AppendLine("  <text x=""740"" y=""36.5"" text-anchor=""end"" font-family=""$fontStack"" font-size=""13"" font-weight=""700"" fill=""$($Theme.Text)"">$TotalDone / $InScopeCount</text>")
  [void]$svg.AppendLine("  <line x1=""20"" y1=""53"" x2=""740"" y2=""53"" stroke=""$($Theme.Divider)"" stroke-width=""1""/>")

  # Phase 1-4 rows
  for ($i = 0; $i -lt $Stats.Count; $i++) {
    $st = $Stats[$i]
    $ry = 68 + ($i * 30)
    $ty = $ry + 10.5
    $escLabel = Escape-Xml $st.ShortLabel
    $cntColor = if ($st.Total -gt 0 -and $st.Done -eq $st.Total) { $Theme.Verified } else { $Theme.Muted }
    [void]$svg.AppendLine("  <text x=""20"" y=""$($ty.ToString('0.#', $inv))"" font-family=""$fontStack"" font-size=""12.5"" font-weight=""600"" fill=""$($Theme.Text)"">P$($st.Name) <tspan font-weight=""400"" fill=""$($Theme.Muted)"">$escLabel</tspan></text>")
    & $addStackedBar "clip-p$($i + 1)" $ry 12 $st.Total $st.Verified $st.Flagged $st.Pending
    [void]$svg.AppendLine("  <text x=""740"" y=""$($ty.ToString('0.#', $inv))"" text-anchor=""end"" font-family=""$fontStack"" font-size=""12.5"" font-weight=""600"" fill=""$cntColor"">$($st.Done) / $($st.Total)</text>")
  }

  # Footer legend (3 pure audit states) + excluded scope note
  [void]$svg.AppendLine("  <line x1=""20"" y1=""196"" x2=""740"" y2=""196"" stroke=""$($Theme.Divider)"" stroke-width=""1""/>")
  $legendItems = @(
    @{ X = 20;  Fill = $Theme.Verified; Text = "Historical Verified ($totVer)" },
    @{ X = 196; Fill = $Theme.Flagged;  Text = "Authentic Flagged ($totFlg)" },
    @{ X = 366; Fill = $Theme.Pending;  Text = "Pending ($totPen)" }
  )
  foreach ($li in $legendItems) {
    $lx = $li.X
    $tx = $lx + 16
    [void]$svg.AppendLine("  <rect x=""$lx"" y=""214"" width=""10"" height=""10"" rx=""2"" fill=""$($li.Fill)""/>")
    [void]$svg.AppendLine("  <text x=""$tx"" y=""223"" font-family=""$fontStack"" font-size=""11.5"" fill=""$($Theme.Muted)"">$(Escape-Xml $li.Text)</text>")
  }
  [void]$svg.AppendLine("  <text x=""20"" y=""246"" font-family=""$fontStack"" font-size=""11"" fill=""$($Theme.Muted)"">Excluded from scope: $exclTotal of $AllVanillaCount vanilla aircraft ($ExclCiv civilian &#183; $ExclNon non-historical)</text>")

  [void]$svg.AppendLine('</svg>')
  return $svg.ToString().Replace("`r`n", "`n")
}

$lightTheme = @{
  Bg       = "#ffffff"
  Border   = "#d0d7de"
  Divider  = "#e6ebf1"
  Text     = "#1f2328"
  Muted    = "#656d76"
  Verified = "#2da44e"
  Flagged  = "#d29922"
  Pending  = "#d8dee4"
}

$darkTheme = @{
  Bg       = "#0d1117"
  Border   = "#30363d"
  Divider  = "#21262d"
  Text     = "#e6edf3"
  Muted    = "#8b949e"
  Verified = "#3fb950"
  Flagged  = "#d29922"
  Pending  = "#30363d"
}

if (-not (Test-Path $assetsDir)) { New-Item -ItemType Directory -Path $assetsDir -Force | Out-Null }
[System.IO.File]::WriteAllText($svgLightPath, (New-ProgressSvg -Theme $lightTheme -Stats $phaseStats -InScopeCount $totalInScope -TotalDone $totalCompleted -AllVanillaCount $rows.Count -ExclCiv $exclCiv -ExclNon $exclNon), $utf8NoBom)
[System.IO.File]::WriteAllText($svgDarkPath,  (New-ProgressSvg -Theme $darkTheme  -Stats $phaseStats -InScopeCount $totalInScope -TotalDone $totalCompleted -AllVanillaCount $rows.Count -ExclCiv $exclCiv -ExclNon $exclNon), $utf8NoBom)

Write-Host ("Generated {0} and progress SVGs with {1} in-scope aircraft ({2} completed; {3} excluded of {4} vanilla)." -f $outPath, $totalInScope, $totalCompleted, $exclTotal, $rows.Count) -ForegroundColor Green
exit 0
