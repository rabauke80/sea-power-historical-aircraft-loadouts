<#
.SYNOPSIS
    Deterministic schema-locked Research Dossier scaffolder for a vanilla Sea Power aircraft.
.DESCRIPTION
    Reads StreamingAssets/original/aircraft/<id>.ini, <id>_squadrons.ini,
    language_en/aircraft_names.ini, and ammunition/*.ini (IOCDate/FOCDate and Type=Container)
    to generate a compliant docs/research/<prefix>/<id>.md skeleton matching every heading,
    metadata key, and table schema enforced by scripts/validate_mod.ps1.
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$AircraftId,
    [ValidateSet("HISTORICAL_VERIFIED", "AUTHENTIC_FLAGGED")]
    [string]$Status = "HISTORICAL_VERIFIED",
    [switch]$VanillaVerified,
    [string]$RepoRoot = "",
    [string]$SeaPowerOriginal = "C:\Program Files (x86)\Steam\steamapps\common\Sea Power\Sea Power_Data\StreamingAssets\original",
    [switch]$Force
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($RepoRoot)) { $RepoRoot = Split-Path -Parent $PSScriptRoot }

$acId = $AircraftId.Trim().ToLower()
$prefix = ($acId -split '_')[0]

$nonHistorical = @(
    "usn_v-19a",
    "wp_mig-28",
    "wp_p-42",
    "wp_p-42_rldn",
    "wp_taifun",
    "wp_taifun_ew",
    "wp_mig-23a"
)
if ($nonHistorical -contains $acId) {
    Write-Error "Refusing to scaffold dossier for non-historical airframe '$acId' (left untouched by mod policy)."
    exit 1
}
if ($prefix -eq "civ") {
    Write-Error "Refusing to scaffold dossier for excluded civilian airframe '$acId' (left untouched by mod policy)."
    exit 1
}

$iniPath = Join-Path $SeaPowerOriginal ("aircraft\{0}.ini" -f $acId)
if (-not (Test-Path $iniPath)) {
    Write-Error "Vanilla aircraft INI not found: $iniPath"
    exit 1
}

$outDir = Join-Path $RepoRoot ("docs\research\{0}" -f $prefix)
$outPath = Join-Path $outDir ("{0}.md" -f $acId)
if ((Test-Path $outPath) -and (-not $Force)) {
    Write-Error "Dossier already exists: $outPath (pass -Force to overwrite)."
    exit 1
}

function Parse-IniSections {
    param([string]$Path)
    $ordered = New-Object System.Collections.Specialized.OrderedDictionary
    $current = "__ROOT__"
    $ordered[$current] = New-Object System.Collections.Generic.List[object]
    foreach ($rawLine in (Get-Content -Path $Path -Encoding UTF8)) {
        $clean = ($rawLine -split '//|#')[0].Trim()
        if ($clean -eq "") { continue }
        if ($clean -match '^\[([^\]]+)\]$') {
            $current = $Matches[1].Trim()
            if (-not $ordered.Contains($current)) {
                $ordered[$current] = New-Object System.Collections.Generic.List[object]
            }
            continue
        }
        if ($clean -match '^([^=]+?)\s*=\s*(.*)$') {
            $ordered[$current].Add([PSCustomObject]@{
                Key   = $Matches[1].Trim()
                Value = $Matches[2].Trim()
            })
        }
    }
    return $ordered
}

# 1. Load localized display name
$displayName = $acId
$nameFiles = New-Object System.Collections.Generic.List[string]
$mainNames = Join-Path $SeaPowerOriginal "language_en\aircraft_names.ini"
if (Test-Path $mainNames) { $nameFiles.Add($mainNames) }
$subNames = Join-Path $SeaPowerOriginal "language_en\aircraft_names"
if (Test-Path $subNames) {
    Get-ChildItem $subNames -Filter "*.ini" -File | ForEach-Object { $nameFiles.Add($_.FullName) }
}
foreach ($nf in $nameFiles) {
    $sec = ""
    foreach ($l in (Get-Content $nf -Encoding UTF8)) {
        $c = ($l -split '//|#')[0].Trim()
        if ($c -match '^\[([^\]]+)\]$') { $sec = $Matches[1].Trim().ToLower(); continue }
        if ($sec -eq $acId -and $c -match '^Default\s*=\s*(.+)$') {
            $displayName = ($Matches[1].Trim() -split ',')[0].Trim()
        }
    }
}

# 2. Load squadron service window summary
$sqPath = Join-Path $SeaPowerOriginal ("aircraft\{0}_squadrons.ini" -f $acId)
$sqSummary = "No squadron file found"
if (Test-Path $sqPath) {
    $sqSections = Parse-IniSections -Path $sqPath
    $minYear = 9999
    $maxYear = 0
    $sqCount = 0
    foreach ($sk in $sqSections.Keys) {
        if ($sk -eq "__ROOT__") { continue }
        $sqCount++
        foreach ($kv in $sqSections[$sk]) {
            if ($kv.Key -eq "ServiceDate") {
                $parts = $kv.Value -split '\|'
                if ($parts.Count -ge 1 -and $parts[0] -match '(\d{4})') {
                    $y1 = [int]$Matches[1]
                    if ($y1 -lt $minYear) { $minYear = $y1 }
                }
                if ($parts.Count -ge 2 -and $parts[1] -match '(\d{4})') {
                    $y2 = [int]$Matches[1]
                    if ($y2 -gt $maxYear) { $maxYear = $y2 }
                }
            }
        }
    }
    if ($minYear -lt 9999 -and $maxYear -gt 0) {
        $sqSummary = "``ServiceDate=$minYear|$maxYear`` (``original/aircraft/$acId`_squadrons.ini``, $sqCount squadrons)"
    } else {
        $sqSummary = "``original/aircraft/$acId`_squadrons.ini`` ($sqCount squadrons; verify exact ServiceDate values)"
    }
}

# 3. Load vanilla ammunition IOC/FOC metadata
$ammoMeta = @{}
$ammoDir = Join-Path $SeaPowerOriginal "ammunition"
if (Test-Path $ammoDir) {
    foreach ($af in (Get-ChildItem $ammoDir -Filter "*.ini" -File)) {
        $aid = $af.BaseName.ToLower()
        $ioc = "-"
        $foc = "-"
        $aType = ""
        $childAmmo = ""
        $childCount = 1
        foreach ($l in (Get-Content $af.FullName -Encoding UTF8)) {
            $c = ($l -split '//|#')[0].Trim()
            if ($c -match '^IOCDate\s*=\s*(\d{4})') { $ioc = $Matches[1] }
            elseif ($c -match '^FOCDate\s*=\s*(\d{4})') { $foc = $Matches[1] }
            elseif ($c -match '^Type\s*=\s*(.+)$') { $aType = $Matches[1].Trim() }
            elseif ($c -match '^Ammunition\s*=\s*(.+)$') { $childAmmo = $Matches[1].Trim().ToLower() }
            elseif ($c -match '^NumberOfProjectiles\s*=\s*(\d+)') { $childCount = [int]$Matches[1] }
        }
        $ammoMeta[$aid] = [PSCustomObject]@{
            IOC        = $ioc
            FOC        = $foc
            Type       = $aType
            ChildAmmo  = $childAmmo
            ChildCount = $childCount
        }
    }
}

# 4. Parse vanilla aircraft INI ([WeaponSystems], [WeaponSystem<N>], [WeaponSystem<N><LoadoutKey>])
$sections = Parse-IniSections -Path $iniPath
$availLoadouts = New-Object System.Collections.Generic.List[string]
$dateBasedChains = New-Object System.Collections.Specialized.OrderedDictionary
$loadoutDates = New-Object System.Collections.Specialized.OrderedDictionary

if ($sections.Contains("WeaponSystems")) {
    foreach ($kv in $sections["WeaponSystems"]) {
        if ($kv.Key -eq "AvailableLoadouts") {
            foreach ($item in ($kv.Value -split ',')) {
                $t = $item.Trim()
                if ($t -ne "") { $availLoadouts.Add($t) }
            }
        } elseif ($kv.Key -match '^DateBased_') {
            $dateBasedChains[$kv.Key] = $kv.Value
        } elseif ($kv.Key -match '^LoadoutDate_(.+)$') {
            $loadoutDates[$Matches[1]] = $kv.Value
        }
    }
}

# Capture raw station comments from [WeaponSystem<N>] (Hardpoint) sections
$stationComments = @{}
$curRawSec = ""
$hardpointWsNums = New-Object System.Collections.Generic.List[int]
foreach ($secName in $sections.Keys) {
    if ($secName -match '^WeaponSystem(\d+)$') {
        foreach ($kv in $sections[$secName]) {
            if ($kv.Key -eq "Type" -and $kv.Value -ieq "Hardpoint") {
                $hardpointWsNums.Add([int]$Matches[1])
                break
            }
        }
    }
}
$multiWs = ($hardpointWsNums.Count -gt 1)

foreach ($rawLine in (Get-Content -Path $iniPath -Encoding UTF8)) {
    $trimmed = $rawLine.Trim()
    if ($trimmed -match '^\[([^\]]+)\]') {
        $curRawSec = $Matches[1].Trim()
        continue
    }
    if ($curRawSec -match '^WeaponSystem(\d+)$') {
        $wsNumRaw = $Matches[1]
        if ($trimmed -match '^(Station\d+)\s*=.*?//\s*(.+)$') {
            $stKey = if ($multiWs) { "WS$wsNumRaw.$($Matches[1])" } else { $Matches[1] }
            if (-not $stationComments.ContainsKey($stKey)) {
                $stationComments[$stKey] = $Matches[2].Trim()
            }
        }
    }
}

# Collect all stations defined in Hardpoint [WeaponSystem<N>] and stores in [WeaponSystem<N><LoadoutKey>]
$stationStores = New-Object System.Collections.Specialized.OrderedDictionary
$loadoutSections = New-Object System.Collections.Specialized.OrderedDictionary
$usesExternalTanks = $false

foreach ($secName in $sections.Keys) {
    if ($secName -match '^WeaponSystem(\d+)$') {
        $wsNum = [int]$Matches[1]
        if ($hardpointWsNums -contains $wsNum) {
            foreach ($kv in $sections[$secName]) {
                if ($kv.Key -match '^Station(\d+)$') {
                    $stKey = if ($multiWs) { "WS$wsNum.$($kv.Key)" } else { $kv.Key }
                    if (-not $stationStores.Contains($stKey)) {
                        $stationStores[$stKey] = New-Object System.Collections.Generic.List[string]
                    }
                }
            }
        }
    } elseif ($secName -match '^WeaponSystem(\d+)([A-Za-z][A-Za-z0-9_\-]+)$') {
        $wsNum = [int]$Matches[1]
        $lk = $Matches[2]
        if (-not $loadoutSections.Contains($lk)) {
            $loadoutSections[$lk] = New-Object System.Collections.Generic.List[object]
        }
        foreach ($kv in $sections[$secName]) {
            $loadoutSections[$lk].Add($kv)
            if ($kv.Key -eq "Fuel") { $usesExternalTanks = $true }
            if ($kv.Key -match '^Station(\d+)$') {
                $stName = if ($multiWs) { "WS$wsNum.$($kv.Key)" } else { $kv.Key }
                if (($kv.Value -split '\|')[0].Trim().ToLower() -match '(tank|droptank|fueltank|^ft_|_ft_|_ptb|_ptb\d|drop_tank|ext_tank)') {
                    $usesExternalTanks = $true
                }
                if (-not $stationStores.Contains($stName)) {
                    $stationStores[$stName] = New-Object System.Collections.Generic.List[string]
                }
                if (-not $stationStores[$stName].Contains($kv.Value)) {
                    $stationStores[$stName].Add($kv.Value)
                }
            }
        }
    }
}

# Build sorted station list (preserving WS order then Station number)
$sortedStations = @($stationStores.Keys | Sort-Object {
    if ($_ -match '^WS(\d+)\.Station(\d+)$') { ([int]$Matches[1] * 1000) + [int]$Matches[2] }
    else { [int]($_ -replace '^Station', '') }
})

# Determine badge and paths
$badgeUrl = if ($Status -eq "HISTORICAL_VERIFIED") {
    "![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)"
} else {
    "![Verification Status: AUTHENTIC_FLAGGED](https://img.shields.io/badge/Verification%20Status-AUTHENTIC__FLAGGED-d29922)"
}

$modIniRef = if ($VanillaVerified) { "None (vanilla loadouts verified accurate)" } else { "``mod/aircraft/$acId.ini``" }
$t2IniPathRef = if ($VanillaVerified) { "original/aircraft/$acId.ini" } else { "mod/aircraft/$acId.ini" }
$today = (Get-Date).ToString("yyyy-MM-dd")

$md = New-Object System.Collections.Generic.List[string]
$md.Add("# Research Dossier: ``$acId`` ($displayName)")
$md.Add("")
$md.Add($badgeUrl)
$md.Add("")
$md.Add("- **Sea Power Aircraft ID:** ``$acId`` (``original/aircraft/$acId.ini``, v0.9.3 Build 261116)")
$md.Add("- **Squadron Service Window:** $sqSummary")
$md.Add("- **Modeled Variant:** TODO: Document exact historical airframe, radar/avionics, internal gun/countermeasures, and service era.")
if ($Status -eq "AUTHENTIC_FLAGGED") {
    $md.Add("- **Status Notes:** TODO: State why this aircraft is AUTHENTIC_FLAGGED (missing vanilla asset or primary-source ambiguity).")
}
$md.Add("- **Mod Override File:** $modIniRef")
$md.Add("")

# Section 1: Weapon IOC / FOC Reconciliation
$md.Add("## Weapon IOC / FOC Reconciliation")
$md.Add("")
$md.Add("| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |")
$md.Add("|---|---|---|---|---|")

$t1Added = 0
foreach ($ck in $dateBasedChains.Keys) {
    $val = $dateBasedChains[$ck]
    $escapedVal = $val -replace '\|', '\|'
    $iocParts = New-Object System.Collections.Generic.List[string]
    foreach ($seg in ($val -split '\|')) {
        $p = $seg -split ','
        if ($p.Count -ge 2) {
            $aid = $p[1].Trim().ToLower()
            if ($ammoMeta.ContainsKey($aid)) {
                $m = $ammoMeta[$aid]
                $iocParts.Add("``$aid``: $($m.IOC) / $($m.FOC)")
            } else {
                $iocParts.Add("``$aid``: - / -")
            }
        }
    }
    $iocStr = if ($iocParts.Count -gt 0) { $iocParts -join '; ' } else { "-" }
    $md.Add("| ``$ck`` | ``$escapedVal`` | TODO: Final setting | $iocStr | TODO: Reconcile transition years against vanilla IOCDate/FOCDate and Tier 1/2 sources. |")
    $t1Added++
}
foreach ($ldk in $loadoutDates.Keys) {
    $ldVal = $loadoutDates[$ldk]
    $md.Add("| ``LoadoutDate_$ldk`` | ``$ldVal`` | TODO: Final setting | TODO: Add key weapon IOCDate / FOCDate | TODO: Verify operational carrier/squadron fielding year with Tier 1/2 sources. |")
    $t1Added++
}
if ($t1Added -eq 0) {
    $md.Add("| None (no vanilla date gates) | - | TODO: Confirm unchanged or document added date gates | TODO: List key vanilla weapon IOCDate / FOCDate | TODO: Verify all carried weapons against aircraft service window. |")
}
$md.Add("")

# Section 2: Hardpoint Mapping
$md.Add("## Hardpoint Mapping")
$md.Add("")
$md.Add("TODO: Summarize real aircraft weapons stations, empty/fuel/MTOW weights, and external store limits from primary NATOPS/SAC/-1 manual.")
$md.Add("")
$md.Add("| Sea Power Station | Real Station | Position | Supported Racks / Stores in ``$t2IniPathRef`` |")
$md.Add("|---|---|---|---|")
if ($sortedStations.Count -gt 0) {
    foreach ($st in $sortedStations) {
        $posCell = if ($stationComments.ContainsKey($st)) { $stationComments[$st] } else { "TODO" }
        $stores = if ($stationStores[$st].Count -gt 0) {
            ($stationStores[$st] | ForEach-Object { "``" + ($_ -replace '\|', '\|') + "``" }) -join ', '
        } else {
            "TODO (unused in vanilla loadouts)"
        }
        $md.Add("| ``$st`` | TODO | $posCell | $stores |")
    }
} else {
    $md.Add("| None | None | Internal / Unarmed | TODO: Confirm internal weapons bay or unarmed configuration |")
}
$md.Add("")

# Section 3: Loadout Audit
$md.Add("## Loadout Audit")
$md.Add("")
$md.Add("| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |")
$md.Add("|---|---|---|---|---|---|")

# Build ordered list of loadout keys: Empty, Ferry, Default, then AvailableLoadouts, then any extra Loadout_* sections
$orderedKeys = New-Object System.Collections.Generic.List[string]
foreach ($baseKey in @("Empty", "Ferry", "Default")) {
    if ($loadoutSections.Contains($baseKey) -and (-not $orderedKeys.Contains($baseKey))) {
        $orderedKeys.Add($baseKey)
    } elseif ($baseKey -eq "Ferry" -and $usesExternalTanks -and (-not $orderedKeys.Contains("Ferry"))) {
        $orderedKeys.Add("Ferry")
    }
}
foreach ($ak in $availLoadouts) {
    if (-not $orderedKeys.Contains($ak)) { $orderedKeys.Add($ak) }
}
foreach ($lk in $loadoutSections.Keys) {
    if (-not $orderedKeys.Contains($lk)) { $orderedKeys.Add($lk) }
}

foreach ($lk in $orderedKeys) {
    $dg = "-"
    foreach ($ldk in $loadoutDates.Keys) {
        if ($ldk -ieq $lk) {
            if ($loadoutDates[$ldk] -match '(\d{4})') { $dg = $Matches[1] }
        }
    }
    $storeSummary = if ($loadoutSections.Contains($lk)) { "Clean" } else { "None (missing in vanilla)" }
    $modTodo = if ($loadoutSections.Contains($lk)) { "TODO: Unchanged or exact modded stores" } else { "TODO: Evaluate adding implicit [WeaponSystem*Ferry] with max external drop tanks" }
    if ($loadoutSections.Contains($lk)) {
        $counts = New-Object System.Collections.Specialized.OrderedDictionary
        $fuels = New-Object System.Collections.Generic.List[string]
        foreach ($kv in $loadoutSections[$lk]) {
            if ($kv.Key -match '^Station\d+$') {
                $sv = $kv.Value
                if (-not $counts.Contains($sv)) { $counts[$sv] = 0 }
                $counts[$sv] = [int]$counts[$sv] + 1
            } elseif ($kv.Key -eq "Fuel") {
                $fuels.Add("Fuel=$($kv.Value)")
            }
        }
        $parts = New-Object System.Collections.Generic.List[string]
        foreach ($sk in $counts.Keys) {
            $parts.Add("$($counts[$sk])x ``$($sk -replace '\|', '\|')``")
        }
        foreach ($fl in $fuels) {
            $parts.Add("``$fl``")
        }
        if ($parts.Count -gt 0) {
            $storeSummary = $parts -join ' + '
        }
    }
    $md.Add("| ``$lk`` | $dg | $storeSummary | $modTodo | ``$Status`` | TODO: Cite primary source and weight/station check. |")
}
$md.Add("")

# Section 4: Primary & Accredited Sources
$md.Add("## Primary & Accredited Sources")
$md.Add("")
$md.Add("1. TODO: Organization, [Primary Document Title](https://example.invalid) (specific facts verified)")
$md.Add("")

# Section 5: In-Game Verification
$md.Add("## In-Game Verification")
$md.Add("")
$md.Add("- **Automated Validation:** Pending ``scripts/run_pipeline.ps1 -Stage verify -AircraftId $acId``.")
$md.Add("- **Visual & Session Log Check:** Pending in-game Unit Reference inspection across all loadouts and ``DateBased_*`` tooltips plus ``Player.log`` check ($today).")

if (-not (Test-Path $outDir)) {
    New-Item -ItemType Directory -Path $outDir -Force | Out-Null
}
[System.IO.File]::WriteAllLines($outPath, $md, (New-Object System.Text.UTF8Encoding($false)))
Write-Host "Scaffolded Research Dossier: $outPath" -ForegroundColor Green
exit 0
