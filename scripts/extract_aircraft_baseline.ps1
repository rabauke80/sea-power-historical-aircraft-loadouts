<#
.SYNOPSIS
    Deterministic vanilla baseline extractor for any Sea Power aircraft ID.
.DESCRIPTION
    Reads StreamingAssets/original/aircraft/<id>.ini, <id>_squadrons.ini,
    language_en/aircraft_names.ini, ammunition/*.ini (IOCDate/FOCDate),
    missions/**/*.ini (LoadoutVariant and FlightDeck_ReadyUpTask contracts),
    and docs/WEAPON_SOURCES.md to produce a complete pre-research audit sheet.
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$AircraftId,
    [string]$RepoRoot = "",
    [string]$SeaPowerOriginal = "C:\Program Files (x86)\Steam\steamapps\common\Sea Power\Sea Power_Data\StreamingAssets\original",
    [string]$OutFile = ""
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($RepoRoot)) { $RepoRoot = Split-Path -Parent $PSScriptRoot }

$acId = $AircraftId.Trim().ToLower()
$iniPath = Join-Path $SeaPowerOriginal ("aircraft\{0}.ini" -f $acId)
if (-not (Test-Path $iniPath)) {
    Write-Error "Vanilla aircraft INI not found: $iniPath"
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

# 2. Load squadron ServiceDate windows
$squadronWindows = New-Object System.Collections.Generic.List[string]
$sqPath = Join-Path $SeaPowerOriginal ("aircraft\{0}_squadrons.ini" -f $acId)
if (Test-Path $sqPath) {
    $sqSections = Parse-IniSections -Path $sqPath
    foreach ($sk in $sqSections.Keys) {
        if ($sk -eq "__ROOT__") { continue }
        $sd = ""
        foreach ($kv in $sqSections[$sk]) {
            if ($kv.Key -eq "ServiceDate") { $sd = $kv.Value }
        }
        if ($sd -ne "") {
            $squadronWindows.Add("$sk`: $sd")
        }
    }
}

# 3. Load docs/WEAPON_SOURCES.md cache
$weaponRegistry = @{}
$wsPath = Join-Path $RepoRoot "docs\WEAPON_SOURCES.md"
if (Test-Path $wsPath) {
    foreach ($wl in (Get-Content $wsPath -Encoding UTF8)) {
        if ($wl -match '^\|\s*`([a-z0-9_\-]+)`\s*\|\s*([^|]+?)\s*\|\s*([^|]+?)\s*\|\s*([^|]+?)\s*\|') {
            $weaponRegistry[$Matches[1].Trim().ToLower()] = [PSCustomObject]@{
                Designation = $Matches[2].Trim()
                Historical  = $Matches[4].Trim()
            }
        }
    }
}

# Helper to read ammunition IOCDate / FOCDate and Type=Container child Ammunition
$ammoMetaCache = @{}
function Get-AmmoMeta {
    param([string]$MunId)
    $m = $MunId.Trim().ToLower()
    if ($ammoMetaCache.ContainsKey($m)) { return $ammoMetaCache[$m] }
    $p = Join-Path $SeaPowerOriginal ("ammunition\{0}.ini" -f $m)
    $ioc = "-"
    $foc = "-"
    $child = ""
    $exists = Test-Path $p
    if ($exists) {
        $raw = Get-Content $p -Raw -Encoding UTF8
        if ($raw -match '(?m)^IOCDate\s*=\s*(\d{4})') { $ioc = $Matches[1] }
        if ($raw -match '(?m)^FOCDate\s*=\s*(\d{4})') { $foc = $Matches[1] }
        if ($raw -match '(?m)^Type\s*=\s*Container\b' -and $raw -match '(?m)^Ammunition\s*=\s*([A-Za-z0-9_\-]+)') {
            $child = $Matches[1].Trim().ToLower()
        }
    }
    $obj = [PSCustomObject]@{ Exists = $exists; IOC = $ioc; FOC = $foc; Child = $child }
    $ammoMetaCache[$m] = $obj
    return $obj
}

# 4. Parse vanilla aircraft INI
$sections = Parse-IniSections -Path $iniPath
$emptyMass = "-"
$maxFuel = "-"
$chaff = "-"
$flares = "-"
$availableLoadouts = New-Object System.Collections.Generic.List[string]
$dateBasedChains = New-Object System.Collections.Specialized.OrderedDictionary
$loadoutDates = @{}
$rackTags = New-Object System.Collections.Generic.List[string]
$submodels = New-Object System.Collections.Generic.List[string]
$gunSystems = New-Object System.Collections.Generic.List[string]
$allUsedMunitions = New-Object System.Collections.Generic.HashSet[string]

foreach ($secName in $sections.Keys) {
    $kvs = $sections[$secName]
    if ($secName -eq "Submodels") {
        foreach ($kv in $kvs) { $submodels.Add("$($kv.Key)=$($kv.Value)") }
    }
    foreach ($kv in $kvs) {
        if ($kv.Key -eq "EmptyMass") { $emptyMass = $kv.Value }
        if ($kv.Key -eq "MaxFuel" -or $kv.Key -eq "FuelCapacity") { $maxFuel = "$($kv.Key)=$($kv.Value)" }
        if ($kv.Key -match '^(Chaff|Flares|NumberOfChaff|NumberOfFlares)$') {
            if ($kv.Key -match 'Chaff') { $chaff = "$($kv.Key)=$($kv.Value)" }
            if ($kv.Key -match 'Flares') { $flares = "$($kv.Key)=$($kv.Value)" }
        }
        if ($kv.Key -eq "AvailableLoadouts") {
            foreach ($k in ($kv.Value -split ',')) {
                $tk = $k.Trim()
                if ($tk -ne "") { $availableLoadouts.Add($tk) }
            }
        }
        if ($kv.Key -match '^DateBased_') {
            $dateBasedChains[$kv.Key] = $kv.Value
        }
        if ($kv.Key -match '^LoadoutDate_([A-Za-z0-9_\-]+)$') {
            $loadoutDates[$Matches[1].ToLower()] = $kv.Value
        }
        if ($kv.Key -match '^([A-Za-z0-9_\-]+)Positions$') {
            if ($rackTags -notcontains $Matches[1]) { $rackTags.Add($Matches[1]) }
        }
    }
    # Check non-loadout weapon systems (guns / countermeasures) and magazines
    if ($secName -match '^WeaponSystem\d+$') {
        $sysType = ""
        $sysName = ""
        $magRef = ""
        foreach ($kv in $kvs) {
            if ($kv.Key -eq "Type") { $sysType = $kv.Value }
            if ($kv.Key -eq "SystemName") { $sysName = $kv.Value }
            if ($kv.Key -eq "AssociatedMagazine") { $magRef = $kv.Value }
        }
        if ($sysType -ne "" -and $sysType -ne "Hardpoint") {
            $gunSystems.Add("[$secName] Type=$sysType System=$sysName Magazine=$magRef".Trim())
        }
    }
    if ($secName -match '^WeaponMagazine') {
        $magParts = New-Object System.Collections.Generic.List[string]
        foreach ($kv in $kvs) {
            if ($kv.Key -match '^(Ammunition\d*(_Count)?|Ammo|NumberOfRounds|MagazineCapacity)$') {
                $magParts.Add("$($kv.Key)=$($kv.Value)")
            }
        }
        if ($magParts.Count -gt 0) {
            $gunSystems.Add("[$secName] $($magParts -join ', ')")
        }
    }
}

# Collect built-in + AvailableLoadouts details & station usage
$allLoadoutKeys = New-Object System.Collections.Generic.List[string]
foreach ($bi in @("Empty", "Ferry", "Default")) {
    foreach ($sn in $sections.Keys) {
        if ($sn -match ('^WeaponSystem\d+' + [regex]::Escape($bi) + '$')) {
            if ($allLoadoutKeys -notcontains $bi) { $allLoadoutKeys.Add($bi) }
            break
        }
    }
}
foreach ($ak in $availableLoadouts) {
    if ($allLoadoutKeys -notcontains $ak) { $allLoadoutKeys.Add($ak) }
}

$stationMap = @{}
$loadoutRows = New-Object System.Collections.Generic.List[object]

foreach ($lk in $allLoadoutKeys) {
    $matchedSec = $null
    foreach ($sn in $sections.Keys) {
        if ($sn -match ('^WeaponSystem\d+' + [regex]::Escape($lk) + '$')) {
            $matchedSec = $sn
            break
        }
    }
    $storesList = New-Object System.Collections.Generic.List[string]
    $mountedMuns = New-Object System.Collections.Generic.HashSet[string]
    $hideStr = "-"
    $salvoList = New-Object System.Collections.Generic.List[string]
    $salvoIssues = New-Object System.Collections.Generic.List[string]

    if ($null -ne $matchedSec) {
        foreach ($kv in $sections[$matchedSec]) {
            if ($kv.Key -match '^Station(\d+)$') {
                $stNum = [int]$Matches[1]
                $val = $kv.Value
                $storesList.Add("Stn$stNum=$val")
                if (-not $stationMap.ContainsKey($stNum)) {
                    $stationMap[$stNum] = New-Object System.Collections.Generic.HashSet[string]
                }
                [void]$stationMap[$stNum].Add($val)
                $baseStore = ($val -split '\|')[0].Trim().ToLower()
                if ($baseStore -ne "" -and $baseStore -notmatch '^(none|empty|null)$') {
                    [void]$mountedMuns.Add($baseStore)
                    if ($baseStore -notmatch '^datebased_') {
                        [void]$allUsedMunitions.Add($baseStore)
                        $bm = Get-AmmoMeta -MunId $baseStore
                        if ($bm.Child -ne "") { [void]$mountedMuns.Add($bm.Child) }
                    } else {
                        # Add every munition in the DateBased chain
                        foreach ($dbKey in $dateBasedChains.Keys) {
                            if ($dbKey.ToLower() -eq $baseStore) {
                                foreach ($seg in ($dateBasedChains[$dbKey] -split '\|')) {
                                    $p = ($seg -split ',')
                                    if ($p.Count -ge 2) {
                                        $mm = $p[1].Trim().ToLower()
                                        [void]$mountedMuns.Add($mm)
                                        [void]$allUsedMunitions.Add($mm)
                                        $cm = Get-AmmoMeta -MunId $mm
                                        if ($cm.Child -ne "") { [void]$mountedMuns.Add($cm.Child) }
                                    }
                                }
                            }
                        }
                    }
                }
            } elseif ($kv.Key -eq "SubModelsToHide") {
                $hideStr = $kv.Value
            } elseif ($kv.Key -eq "SalvoFireAmount") {
                $salvoList.Add($kv.Value)
            }
        }
        # Detect orphan SalvoFireAmount bugs
        foreach ($sv in $salvoList) {
            $svMun = ($sv -split ',')[0].Trim().ToLower()
            if ($svMun -ne "" -and -not $mountedMuns.Contains($svMun)) {
                $salvoIssues.Add("ORPHAN_SALVO($sv)")
            }
        }
    }
    $dg = if ($loadoutDates.ContainsKey($lk.ToLower())) { $loadoutDates[$lk.ToLower()] } else { "-" }
    $loadoutRows.Add([PSCustomObject]@{
        Key         = $lk
        Section     = $matchedSec
        DateGate    = $dg
        Stores      = if ($storesList.Count -gt 0) { $storesList -join '; ' } else { "Clean" }
        Hide        = $hideStr
        Salvo       = if ($salvoList.Count -gt 0) { $salvoList -join '; ' } else { "-" }
        SalvoIssues = if ($salvoIssues.Count -gt 0) { $salvoIssues -join '; ' } else { "-" }
    })
}

# Also add munitions from DateBased_* even if unused
foreach ($dbKey in $dateBasedChains.Keys) {
    foreach ($seg in ($dateBasedChains[$dbKey] -split '\|')) {
        $p = ($seg -split ',')
        if ($p.Count -ge 2) {
            $mm = $p[1].Trim().ToLower()
            if ($mm -ne "") { [void]$allUsedMunitions.Add($mm) }
        }
    }
}

# 5. Scan original/missions/**/*.ini for mission contracts
$missionsDir = Join-Path $SeaPowerOriginal "missions"
$missionHits = New-Object System.Collections.Generic.List[object]
$availLowerSet = @{}
foreach ($k in $allLoadoutKeys) { $availLowerSet[$k.ToLower()] = $true }

if (Test-Path $missionsDir) {
    $mFiles = Get-ChildItem $missionsDir -Recurse -Filter "*.ini" -File | Sort-Object FullName
    foreach ($mf in $mFiles) {
        $mRaw = Get-Content $mf.FullName -Raw -Encoding UTF8
        if ($mRaw -notmatch [regex]::Escape($acId)) { continue }
        $mRel = $mf.FullName.Substring($missionsDir.Length).TrimStart('\')
        $curType = ""
        foreach ($ml in (Get-Content $mf.FullName -Encoding UTF8)) {
            $mc = ($ml -split '//|#')[0].Trim()
            if ($mc -match '^\[([^\]]+)\]$') { $curType = ""; continue }
            if ($mc -match '^Type\s*=\s*(.+)$') { $curType = $Matches[1].Trim().ToLower(); continue }
            if ($curType -eq $acId -and $mc -match '^LoadoutVariant\s*=\s*(.+)$') {
                $lv = $Matches[1].Trim()
                $kind = if ($availLowerSet.ContainsKey($lv.ToLower())) { "CONTRACT" } else { "VANILLA_TYPO" }
                $missionHits.Add([PSCustomObject]@{ Mission = $mRel; Source = "LoadoutVariant"; Loadout = $lv; Kind = $kind })
            }
            if ($mc -match '^FlightDeck_ReadyUpTask\d+\s*=\s*(.+)$') {
                $fParts = $Matches[1] -split ','
                if ($fParts.Count -ge 3 -and $fParts[0].Trim().ToLower() -eq $acId) {
                    $lv = $fParts[2].Trim()
                    $kind = if ($availLowerSet.ContainsKey($lv.ToLower())) { "CONTRACT" } else { "VANILLA_TYPO" }
                    $missionHits.Add([PSCustomObject]@{ Mission = $mRel; Source = "FlightDeck_ReadyUpTask"; Loadout = $lv; Kind = $kind })
                }
            }
        }
    }
}

# 6. Render deterministic report
$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("# Vanilla Baseline Audit: ``$acId`` ($displayName)")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("## Airframe & Baseline Specs")
[void]$sb.AppendLine("- **Aircraft ID:** ``$acId``")
[void]$sb.AppendLine("- **Vanilla Display Name:** $displayName")
[void]$sb.AppendLine("- **EmptyMass:** $emptyMass")
[void]$sb.AppendLine("- **Fuel:** $maxFuel")
[void]$sb.AppendLine("- **Countermeasures:** $chaff / $flares")
[void]$sb.AppendLine("- **Squadron ServiceDate Windows:** " + $(if ($squadronWindows.Count -gt 0) { $squadronWindows -join '; ' } else { "None found" }))
[void]$sb.AppendLine("- **Non-Loadout Weapon Systems (Guns/CM):** " + $(if ($gunSystems.Count -gt 0) { $gunSystems -join ' | ' } else { "None" }))
[void]$sb.AppendLine("- **Rack Tags (*Positions):** " + $(if ($rackTags.Count -gt 0) { ($rackTags | Sort-Object) -join ', ' } else { "None" }))
[void]$sb.AppendLine("- **Submodels Count:** $($submodels.Count)")
[void]$sb.AppendLine("")

[void]$sb.AppendLine("## DateBased Chains & LoadoutDate Gates")
if ($dateBasedChains.Count -eq 0 -and $loadoutDates.Count -eq 0) {
    [void]$sb.AppendLine("None in vanilla.")
} else {
    foreach ($dbk in $dateBasedChains.Keys) {
        $val = $dateBasedChains[$dbk]
        $notes = New-Object System.Collections.Generic.List[string]
        foreach ($seg in ($val -split '\|')) {
            $p = $seg -split ','
            if ($p.Count -ge 2) {
                $yr = $p[0].Trim()
                $mm = $p[1].Trim().ToLower()
                $am = Get-AmmoMeta -MunId $mm
                $flag = ""
                if ($yr -match '^\d{4}$' -and $am.IOC -match '^\d{4}$' -and [int]$yr -lt [int]$am.IOC) {
                    $flag = " [WARN: gate $yr < vanilla IOC $($am.IOC)]"
                }
                $notes.Add("$yr->$mm (IOC:$($am.IOC)/FOC:$($am.FOC))$flag")
            }
        }
        [void]$sb.AppendLine("- ``$dbk`` = ``$val`` -> $($notes -join '; ')")
    }
    foreach ($ldk in ($loadoutDates.Keys | Sort-Object)) {
        [void]$sb.AppendLine("- ``LoadoutDate_$ldk`` = ``$($loadoutDates[$ldk])``")
    }
}
[void]$sb.AppendLine("")

[void]$sb.AppendLine("## Munition IOC/FOC & Shared Registry Status")
[void]$sb.AppendLine("| Vanilla Munition ID | Vanilla IOCDate | Vanilla FOCDate | Registry Status (`docs/WEAPON_SOURCES.md`) |")
[void]$sb.AppendLine("|---|---|---|---|")
foreach ($m in ($allUsedMunitions | Sort-Object)) {
    $am = Get-AmmoMeta -MunId $m
    $reg = if ($weaponRegistry.ContainsKey($m)) { "CACHED ($($weaponRegistry[$m].Designation))" } else { "RESEARCH_NEEDED" }
    [void]$sb.AppendLine("| ``$m`` | $($am.IOC) | $($am.FOC) | $reg |")
}
[void]$sb.AppendLine("")

[void]$sb.AppendLine("## Vanilla Hardpoint Summary")
[void]$sb.AppendLine("| Sea Power Station | Distinct Store / Rack Assignments Across Vanilla Loadouts |")
[void]$sb.AppendLine("|---|---|")
foreach ($stNum in ($stationMap.Keys | Sort-Object)) {
    $vals = ($stationMap[$stNum] | Sort-Object) -join ', '
    [void]$sb.AppendLine("| ``Station$stNum`` | $vals |")
}
[void]$sb.AppendLine("")

[void]$sb.AppendLine("## Vanilla Loadouts ($($loadoutRows.Count))")
[void]$sb.AppendLine("| Loadout Key | Date Gate | Stores | SubModelsToHide | SalvoFireAmount | Anomalies |")
[void]$sb.AppendLine("|---|---|---|---|---|---|")
foreach ($lr in $loadoutRows) {
    [void]$sb.AppendLine("| ``$($lr.Key)`` | $($lr.DateGate) | $($lr.Stores) | $($lr.Hide) | $($lr.Salvo) | $($lr.SalvoIssues) |")
}
[void]$sb.AppendLine("")

[void]$sb.AppendLine("## Vanilla Mission Contracts (`original/missions/**/*.ini`)")
if ($missionHits.Count -eq 0) {
    [void]$sb.AppendLine("0 references to ``$acId`` in vanilla missions.")
} else {
    $uniqueHits = $missionHits | Sort-Object Mission, Loadout, Source -Unique
    [void]$sb.AppendLine("| Mission File | Reference Type | Loadout Key | Status |")
    [void]$sb.AppendLine("|---|---|---|---|")
    foreach ($uh in $uniqueHits) {
        [void]$sb.AppendLine("| ``$($uh.Mission)`` | $($uh.Source) | ``$($uh.Loadout)`` | ``$($uh.Kind)`` |")
    }
}

$outputText = $sb.ToString().Replace("`r`n", "`n")
if (-not [string]::IsNullOrWhiteSpace($OutFile)) {
    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($OutFile, $outputText, $utf8NoBom)
    Write-Output "Wrote vanilla baseline audit to: $OutFile"
} else {
    Write-Output $outputText
}
exit 0
