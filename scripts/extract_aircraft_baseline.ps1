<#
.SYNOPSIS
    Deterministic vanilla baseline extractor for any Sea Power aircraft ID.
.DESCRIPTION
    Reads StreamingAssets/original/aircraft/<id>.ini, <id>_squadrons.ini,
    language_en/aircraft_names.ini, ammunition/*.ini (IOCDate/FOCDate),
    missions/**/*.ini (LoadoutVariant and FlightDeck_ReadyUpTask contracts),
    and docs/WEAPON_SOURCES.md to produce a complete pre-research audit sheet.
    Aggregates all WeaponSystem<N> sections per loadout, counts rack *Positions=
    coordinates, detects mirrored station pairs, audits implicit Empty/Ferry/Default
    loadouts, renders a Loadout x SubModelsToHide matrix, and flags common INI anomalies.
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

function Test-DropTankMunition {
    param([string]$MunId)
    $m = $MunId.Trim().ToLower()
    return ($m -match '(tank|droptank|fueltank|^ft_|_ft_|_ptb|_ptb\d|drop_tank|ext_tank)')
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
$rackPosCounts = New-Object System.Collections.Specialized.OrderedDictionary
$allMeshSubmodels = New-Object System.Collections.Generic.List[string]
$storeSubmodels = New-Object System.Collections.Generic.List[string]
$gunSystems = New-Object System.Collections.Generic.List[string]
$allUsedMunitions = New-Object System.Collections.Generic.HashSet[string]
$hardpointSystems = New-Object System.Collections.Specialized.OrderedDictionary  # wsNum -> metadata

foreach ($secName in $sections.Keys) {
    $kvs = $sections[$secName]
    if ($secName -eq "Submodels") {
        foreach ($kv in $kvs) {
            $allMeshSubmodels.Add("$($kv.Key)=$($kv.Value)")
        }
    }

    $hasMesh = $false
    foreach ($kv in $kvs) {
        if ($kv.Key -eq "Mesh") { $hasMesh = $true }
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
            $tagName = $Matches[1]
            if ($secName -match '^WeaponSystem(\d+)$') {
                $wsTagKey = "WS$($Matches[1]).$tagName"
                $posEntries = @($kv.Value -split '\|' | Where-Object { $_.Trim() -ne "" })
                $rackPosCounts[$wsTagKey] = $posEntries.Count
            }
        }
    }

    if ($hasMesh -and $secName -notmatch '^(__ROOT__|Models|General)$') {
        $allMeshSubmodels.Add($secName)
        if ($secName -match '(?i)(Tank|Fuel|(^|_)(TER|MER|AKU|LAU|BRU|ADU)(_|$)|Rack|Pylon|Pod|Rail|(^|_)Launcher|Refuel|Buddy|Adaptor|Adapter)') {
            $storeSubmodels.Add($secName)
        }
    }

    # Check weapon systems (Hardpoint vs Guns/CM) and magazines
    if ($secName -match '^WeaponSystem(\d+)$') {
        $wsIdx = [int]$Matches[1]
        $sysType = ""
        $sysName = ""
        $magRef = ""
        $numStns = 0
        $stnCoords = @{}
        foreach ($kv in $kvs) {
            if ($kv.Key -eq "Type") { $sysType = $kv.Value }
            if ($kv.Key -eq "SystemName") { $sysName = $kv.Value }
            if ($kv.Key -eq "AssociatedMagazine") { $magRef = $kv.Value }
            if ($kv.Key -eq "NumberOfStations" -and $kv.Value -match '^\d+$') { $numStns = [int]$kv.Value }
            if ($kv.Key -match '^Station(\d+)$') {
                $sNum = [int]$Matches[1]
                $parts = $kv.Value -split ','
                if ($parts.Count -ge 3) {
                    $cx = 0.0; $cy = 0.0; $cz = 0.0
                    $okX = [double]::TryParse($parts[0].Trim(), [System.Globalization.NumberStyles]::Float, [System.Globalization.CultureInfo]::InvariantCulture, [ref]$cx)
                    $okY = [double]::TryParse($parts[1].Trim(), [System.Globalization.NumberStyles]::Float, [System.Globalization.CultureInfo]::InvariantCulture, [ref]$cy)
                    $okZ = [double]::TryParse($parts[2].Trim(), [System.Globalization.NumberStyles]::Float, [System.Globalization.CultureInfo]::InvariantCulture, [ref]$cz)
                    if ($okX -and $okY -and $okZ) {
                        $stnCoords[$sNum] = [PSCustomObject]@{ X = $cx; Y = $cy; Z = $cz }
                    }
                }
            }
        }
        if ($sysType -eq "Hardpoint") {
            # Detect mirrored left/right station pairs by X reflection
            $mirrorPairs = New-Object System.Collections.Generic.List[object]
            $sNums = @($stnCoords.Keys | Sort-Object)
            for ($i = 0; $i -lt $sNums.Count; $i++) {
                $a = $sNums[$i]
                $ca = $stnCoords[$a]
                if ([Math]::Abs($ca.X) -lt 0.002) { continue }
                for ($j = $i + 1; $j -lt $sNums.Count; $j++) {
                    $b = $sNums[$j]
                    $cb = $stnCoords[$b]
                    if ([Math]::Abs($ca.X + $cb.X) -le 0.0015 -and [Math]::Abs($ca.Y - $cb.Y) -le 0.0015 -and [Math]::Abs($ca.Z - $cb.Z) -le 0.0015) {
                        $mirrorPairs.Add([PSCustomObject]@{ Left = $a; Right = $b })
                    }
                }
            }
            $hardpointSystems["WS$wsIdx"] = [PSCustomObject]@{
                WsIdx       = $wsIdx
                SystemName  = $sysName
                NumStations = $numStns
                Coords      = $stnCoords
                MirrorPairs = $mirrorPairs
            }
        } elseif ($sysType -ne "") {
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

$multiWs = ($hardpointSystems.Count -gt 1)

# Collect built-in implicit + AvailableLoadouts details across ALL WeaponSystem<N> sections
$allLoadoutKeys = New-Object System.Collections.Generic.List[string]
$implicitPresent = @{}
foreach ($bi in @("Empty", "Ferry", "Default")) {
    $implicitPresent[$bi] = $false
    foreach ($sn in $sections.Keys) {
        if ($sn -match ('^WeaponSystem(\d+)' + [regex]::Escape($bi) + '$')) {
            $implicitPresent[$bi] = $true
            if ($allLoadoutKeys -notcontains $bi) { $allLoadoutKeys.Add($bi) }
            break
        }
    }
}
foreach ($ak in $availableLoadouts) {
    if ($allLoadoutKeys -notcontains $ak) { $allLoadoutKeys.Add($ak) }
}

$stationMap = New-Object System.Collections.Specialized.OrderedDictionary
$loadoutRows = New-Object System.Collections.Generic.List[object]
$globalAnomalies = New-Object System.Collections.Generic.List[string]
$anyLoadoutUsesExternalFuel = $false
$anyLoadoutUsesDropTankMunition = $false
$anyLoadoutHasSubModelHide = $false
$allHiddenSubmodelNames = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)

foreach ($lk in $allLoadoutKeys) {
    $matchedSecs = New-Object System.Collections.Generic.List[object]
    foreach ($sn in $sections.Keys) {
        if ($sn -match ('^WeaponSystem(\d+)' + [regex]::Escape($lk) + '$')) {
            $matchedSecs.Add([PSCustomObject]@{ WsIdx = [int]$Matches[1]; Name = $sn })
        }
    }
    $matchedSecs = @($matchedSecs | Sort-Object WsIdx)

    $storesList = New-Object System.Collections.Generic.List[string]
    $mountedMuns = New-Object System.Collections.Generic.HashSet[string]
    $hideEntries = New-Object System.Collections.Generic.List[string]
    $hideSet = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)
    $rackTagsUsed = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)
    $fuelEntries = New-Object System.Collections.Generic.List[string]
    $salvoList = New-Object System.Collections.Generic.List[string]
    $anomalies = New-Object System.Collections.Generic.List[string]
    $hasDropTankHere = $false

    # Track DateBased_<key> -> set of distinct rack tags used in this loadout
    $dateBasedRackUsage = @{}

    foreach ($ms in $matchedSecs) {
        $wsIdx = $ms.WsIdx
        $secName = $ms.Name
        $wsPrefix = if ($multiWs) { "WS$wsIdx." } else { "" }
        $wsStations = @{}

        foreach ($kv in $sections[$secName]) {
            if ($kv.Key -match '^Station(\d+)$') {
                $stNum = [int]$Matches[1]
                $val = $kv.Value
                $wsStations[$stNum] = $val
                $storesList.Add("$($wsPrefix)Stn$stNum=$val")

                $mapKey = if ($multiWs) { "WS$wsIdx.Station$stNum" } else { "Station$stNum" }
                if (-not $stationMap.Contains($mapKey)) {
                    $stationMap[$mapKey] = New-Object System.Collections.Generic.HashSet[string]
                }
                [void]$stationMap[$mapKey].Add($val)

                $valParts = $val -split '\|'
                $baseStore = $valParts[0].Trim().ToLower()
                $rackTag = if ($valParts.Count -ge 2) { $valParts[1].Trim() } else { "" }
                if ($rackTag -ne "") { [void]$rackTagsUsed.Add($rackTag) }

                if ($baseStore -ne "" -and $baseStore -notmatch '^(none|empty|null)$') {
                    [void]$mountedMuns.Add($baseStore)
                    if (Test-DropTankMunition -MunId $baseStore) {
                        $hasDropTankHere = $true
                        $anyLoadoutUsesDropTankMunition = $true
                    }
                    if ($baseStore -notmatch '^datebased_') {
                        [void]$allUsedMunitions.Add($baseStore)
                        $bm = Get-AmmoMeta -MunId $baseStore
                        if ($bm.Child -ne "") { [void]$mountedMuns.Add($bm.Child) }
                    } else {
                        if (-not $dateBasedRackUsage.ContainsKey($baseStore)) {
                            $dateBasedRackUsage[$baseStore] = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)
                        }
                        if ($rackTag -ne "") { [void]$dateBasedRackUsage[$baseStore].Add($rackTag) }
                        foreach ($dbKey in $dateBasedChains.Keys) {
                            if ($dbKey.ToLower() -eq $baseStore) {
                                foreach ($seg in ($dateBasedChains[$dbKey] -split '\|')) {
                                    $p = ($seg -split ',')
                                    if ($p.Count -ge 2) {
                                        $mm = $p[1].Trim().ToLower()
                                        [void]$mountedMuns.Add($mm)
                                        [void]$allUsedMunitions.Add($mm)
                                        if (Test-DropTankMunition -MunId $mm) {
                                            $hasDropTankHere = $true
                                            $anyLoadoutUsesDropTankMunition = $true
                                        }
                                        $cm = Get-AmmoMeta -MunId $mm
                                        if ($cm.Child -ne "") { [void]$mountedMuns.Add($cm.Child) }
                                    }
                                }
                            }
                        }
                    }
                }
            } elseif ($kv.Key -eq "Fuel") {
                $fuelEntries.Add("$($wsPrefix)Fuel=$($kv.Value)")
                $anyLoadoutUsesExternalFuel = $true
            } elseif ($kv.Key -eq "SubModelsToHide") {
                $anyLoadoutHasSubModelHide = $true
                $hideEntries.Add("$($wsPrefix)$($kv.Value)")
                foreach ($hm in ($kv.Value -split ',')) {
                    $th = $hm.Trim()
                    if ($th -ne "") {
                        [void]$hideSet.Add($th)
                        [void]$allHiddenSubmodelNames.Add($th)
                    }
                }
            } elseif ($kv.Key -eq "SalvoFireAmount") {
                $salvoList.Add($kv.Value)
            }
        }

        # Check mirrored left/right station pairs for asymmetry
        $hpKey = "WS$wsIdx"
        if ($hardpointSystems.Contains($hpKey)) {
            foreach ($mp in $hardpointSystems[$hpKey].MirrorPairs) {
                $hasL = $wsStations.ContainsKey($mp.Left)
                $hasR = $wsStations.ContainsKey($mp.Right)
                if ($hasL -xor $hasR) {
                    $anomalies.Add("ASYM_WING($($wsPrefix)Stn$($mp.Left)/Stn$($mp.Right))")
                } elseif ($hasL -and $hasR) {
                    $baseL = ($wsStations[$mp.Left] -split '\|')[0].Trim().ToLower()
                    $baseR = ($wsStations[$mp.Right] -split '\|')[0].Trim().ToLower()
                    if ($baseL -ne $baseR) {
                        $anomalies.Add("ASYM_WING($($wsPrefix)Stn$($mp.Left)=$baseL vs Stn$($mp.Right)=$baseR)")
                    }
                }
            }
        }
    }

    # Detect duplicate DateBased_* across distinct rack tags in the same loadout
    foreach ($dbu in $dateBasedRackUsage.Keys) {
        if ($dateBasedRackUsage[$dbu].Count -gt 1) {
            $tagsJoined = (@($dateBasedRackUsage[$dbu] | Sort-Object)) -join '/'
            $anomalies.Add("DUP_DATEBASED($dbu on $tagsJoined)")
        }
    }

    # Detect orphan SalvoFireAmount bugs
    foreach ($sv in $salvoList) {
        $svMun = ($sv -split ',')[0].Trim().ToLower()
        if ($svMun -ne "" -and -not $mountedMuns.Contains($svMun)) {
            $anomalies.Add("ORPHAN_SALVO($sv)")
        }
    }

    # Detect Empty loadout with external fuel or drop tanks
    if ($lk -eq "Empty" -and ($fuelEntries.Count -gt 0 -or $hasDropTankHere)) {
        $anomalies.Add("EMPTY_HAS_FUEL")
        $globalAnomalies.Add("EMPTY_HAS_FUEL: [WeaponSystem*Empty] carries external Fuel=/drop tanks (violates loadout_names.ini clean Empty contract).")
    }

    $dg = if ($loadoutDates.ContainsKey($lk.ToLower())) { $loadoutDates[$lk.ToLower()] } else { "-" }
    $isImplicitOnly = ($availableLoadouts -notcontains $lk)
    $storeSummary = New-Object System.Collections.Generic.List[string]
    if ($storesList.Count -gt 0) { $storeSummary.Add(($storesList -join '; ')) }
    if ($fuelEntries.Count -gt 0) { $storeSummary.Add(($fuelEntries -join '; ')) }
    $finalStores = if ($storeSummary.Count -gt 0) { $storeSummary -join '; ' } else { "Clean" }

    $loadoutRows.Add([PSCustomObject]@{
        Key          = $lk
        ImplicitOnly = $isImplicitOnly
        Sections     = ($matchedSecs | ForEach-Object { $_.Name }) -join ', '
        DateGate     = $dg
        Stores       = $finalStores
        FuelStr      = if ($fuelEntries.Count -gt 0) { $fuelEntries -join ', ' } else { "-" }
        RackTags     = if ($rackTagsUsed.Count -gt 0) { (@($rackTagsUsed | Sort-Object)) -join ', ' } else { "-" }
        RackTagSet   = $rackTagsUsed
        Hide         = if ($hideEntries.Count -gt 0) { $hideEntries -join '; ' } else { "-" }
        HideSet      = $hideSet
        Salvo        = if ($salvoList.Count -gt 0) { $salvoList -join '; ' } else { "-" }
        Anomalies    = $anomalies
    })
}

# Cross-loadout anomaly checks: MISSING_FERRY and TER/MER SubModelsToHide parity
$hasTankSubmodel = $false
foreach ($sm in $storeSubmodels) {
    if ($sm -match '(?i)(Fuel_Tank|Drop_?Tank|External_?Tank|Tank)') { $hasTankSubmodel = $true; break }
}
if ((-not $implicitPresent["Ferry"]) -and ($anyLoadoutUsesExternalFuel -or $anyLoadoutUsesDropTankMunition -or $hasTankSubmodel)) {
    $globalAnomalies.Add("MISSING_FERRY: Aircraft uses external Fuel=/drop tanks or defines tank submodel(s) but lacks implicit [WeaponSystem*Ferry].")
}

# Check if any loadout hides TER/MER submodels while another loadout without TER/MER rack tags leaves them unhidden
$terMerHiddenSubmodels = @($allHiddenSubmodelNames | Where-Object { $_ -match '(?i)(^|_)(TER|MER)(_|$)' } | Sort-Object)
if ($terMerHiddenSubmodels.Count -gt 0) {
    foreach ($lr in $loadoutRows) {
        $usesTerMerRack = $false
        foreach ($rt in $lr.RackTagSet) {
            if ($rt -match '(?i)(TER|MER)') { $usesTerMerRack = $true; break }
        }
        if (-not $usesTerMerRack) {
            $missingHides = @($terMerHiddenSubmodels | Where-Object { -not $lr.HideSet.Contains($_) })
            if ($missingHides.Count -gt 0) {
                $lr.Anomalies.Add("HIDE_MISMATCH(unhidden $($missingHides -join ','))")
                $globalAnomalies.Add("HIDE_MISMATCH on ``$($lr.Key)``: mounts no TER/MER rack tag yet leaves $($missingHides -join ', ') unhidden.")
            }
        }
    }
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
[void]$sb.AppendLine("- **Hardpoint WeaponSystems:** " + $(if ($hardpointSystems.Count -gt 0) { (@($hardpointSystems.Values | ForEach-Object { "WS$($_.WsIdx) ($($_.SystemName), $($_.NumStations) stns)" })) -join ' | ' } else { "None" }))
[void]$sb.AppendLine("- **Non-Loadout Weapon Systems (Guns/CM):** " + $(if ($gunSystems.Count -gt 0) { $gunSystems -join ' | ' } else { "None" }))
$rackSummary = New-Object System.Collections.Generic.List[string]
foreach ($rk in $rackPosCounts.Keys) { $rackSummary.Add("$rk($($rackPosCounts[$rk]))") }
[void]$sb.AppendLine("- **Rack Tags (*Positions counts):** " + $(if ($rackSummary.Count -gt 0) { $rackSummary -join ', ' } else { "None" }))
[void]$sb.AppendLine("- **Mesh Submodels Count:** $($allMeshSubmodels.Count) (Store/Rack/Tank submodels: " + $(if ($storeSubmodels.Count -gt 0) { ($storeSubmodels | Sort-Object -Unique) -join ', ' } else { "None detected" }) + ")")
[void]$sb.AppendLine("")

[void]$sb.AppendLine("## Implicit System Loadouts & Stage 1 Anomaly Flags")
$emptyStatus = if ($implicitPresent["Empty"]) { "PRESENT" } else { "MISSING" }
$ferryStatus = if ($implicitPresent["Ferry"]) { "PRESENT" } else { "MISSING" }
$defaultStatus = if ($implicitPresent["Default"]) { "PRESENT" } else { "MISSING" }
[void]$sb.AppendLine("- **Implicit Sections Present:** ``Empty``=$emptyStatus | ``Ferry``=$ferryStatus | ``Default``=$defaultStatus (note: Sea Power exposes ``[WeaponSystem*Empty]``, ``[WeaponSystem*Ferry]``, and ``[WeaponSystem*Default]`` implicitly even when omitted from ``AvailableLoadouts``)")
if ($globalAnomalies.Count -eq 0) {
    $inlineCount = 0
    foreach ($lr in $loadoutRows) { $inlineCount += $lr.Anomalies.Count }
    if ($inlineCount -eq 0) {
        [void]$sb.AppendLine("- **Stage 1 Flags:** None detected.")
    } else {
        [void]$sb.AppendLine("- **Stage 1 Flags:** $inlineCount loadout-level flag(s) listed in the Vanilla Loadouts table below.")
    }
} else {
    foreach ($ga in $globalAnomalies) {
        [void]$sb.AppendLine("- **FLAG:** $ga")
    }
}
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
foreach ($stKey in $stationMap.Keys) {
    $vals = ($stationMap[$stKey] | Sort-Object) -join ', '
    [void]$sb.AppendLine("| ``$stKey`` | $vals |")
}
[void]$sb.AppendLine("")

[void]$sb.AppendLine("## Vanilla Loadouts ($($loadoutRows.Count))")
[void]$sb.AppendLine("| Loadout Key | Scope | Date Gate | Stores & Fuel | SubModelsToHide | SalvoFireAmount | Anomalies |")
[void]$sb.AppendLine("|---|---|---|---|---|---|---|")
foreach ($lr in $loadoutRows) {
    $scopeTag = if ($lr.ImplicitOnly) { "Implicit" } else { "Available" }
    $anomText = if ($lr.Anomalies.Count -gt 0) { $lr.Anomalies -join '; ' } else { "-" }
    [void]$sb.AppendLine("| ``$($lr.Key)`` | $scopeTag | $($lr.DateGate) | $($lr.Stores) | $($lr.Hide) | $($lr.Salvo) | $anomText |")
}
[void]$sb.AppendLine("")

if ($anyLoadoutHasSubModelHide) {
    [void]$sb.AppendLine("## Loadout x SubModelsToHide Matrix")
    [void]$sb.AppendLine("| Loadout Key | External Fuel | Rack Tags Used | SubModelsToHide |")
    [void]$sb.AppendLine("|---|---|---|---|")
    foreach ($lr in $loadoutRows) {
        [void]$sb.AppendLine("| ``$($lr.Key)`` | $($lr.FuelStr) | $($lr.RackTags) | $($lr.Hide) |")
    }
    [void]$sb.AppendLine("")
}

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
