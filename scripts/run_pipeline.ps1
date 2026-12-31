<#
.SYNOPSIS
    Chained, fail-fast Research & Verification Pipeline orchestrator for Historical Aircraft Loadouts.
.DESCRIPTION
    Enforces deterministic, reproducible execution across all scripted stages:
      -Stage prepare   : Extracts vanilla baseline (and optional dossier scaffold) and displays the pre-INI user-approval stop gate.
      -Stage verify    : Fail-fast pre-deploy checks: zero TODOs, matrix/SVG update, validate_mod.ps1, check_source_links.ps1, and repo git identity.
      -Stage deploy    : Runs -Stage verify first, mirrors mod/ to Sea Power StreamingAssets via sync_to_game.ps1, records sync timestamp, and prints visual checklist.
      -Stage logcheck  : Verifies Sea Power Player.log is newer than the last sync and contains zero mod/aircraft errors or warnings (run before editing In-Game Verification).
      -Stage postcheck : Final pre-commit gate: Player.log freshness/errors, dossier In-Game Verification Passed, matrix + validate_mod.ps1, check_source_links.ps1, and repo git identity.
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("prepare", "verify", "deploy", "logcheck", "postcheck")]
    [string]$Stage,
    [string]$AircraftId = "",
    [switch]$Scaffold,
    [switch]$VanillaVerified,
    [switch]$FullLinkCheck,
    [switch]$NoCache,
    [switch]$AllowStaleLog,
    [string]$RepoRoot = "",
    [string]$StreamingAssetsDir = "C:\Program Files (x86)\Steam\steamapps\common\Sea Power\Sea Power_Data\StreamingAssets",
    [string]$PlayerLogPath = ""
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($RepoRoot)) { $RepoRoot = Split-Path -Parent $PSScriptRoot }
$seaPowerOriginal = Join-Path $StreamingAssetsDir "original"
if ([string]::IsNullOrWhiteSpace($PlayerLogPath)) {
    $PlayerLogPath = Join-Path $env:USERPROFILE "AppData\LocalLow\Triassic Games\Sea Power\Player.log"
}

$acId = if ([string]::IsNullOrWhiteSpace($AircraftId)) { "" } else { $AircraftId.Trim().ToLower() }
$prefix = if ($acId -ne "") { ($acId -split '_')[0] } else { "" }
$dossierPath = if ($acId -ne "") { Join-Path $RepoRoot ("docs\research\{0}\{1}.md" -f $prefix, $acId) } else { "" }

$nonHistorical = @(
    "usn_v-19a",
    "wp_mig-28",
    "wp_p-42",
    "wp_p-42_rldn",
    "wp_taifun",
    "wp_taifun_ew",
    "wp_mig-23a"
)

function Invoke-Step {
    param(
        [string]$Label,
        [scriptblock]$Action
    )
    Write-Host ""
    Write-Host ">>> $Label" -ForegroundColor Cyan
    $global:LASTEXITCODE = 0
    & $Action
    if ($LASTEXITCODE -ne 0) {
        Write-Host "PIPELINE FAILED at: $Label (exit code $LASTEXITCODE)" -ForegroundColor Red
        exit $LASTEXITCODE
    }
}

function Invoke-GitIdentityCheck {
    $expectedName = (& git -C $RepoRoot config --local hal.expectedAuthorName 2>&1 | Out-String).Trim()
    $expectedEmail = (& git -C $RepoRoot config --local hal.expectedAuthorEmail 2>&1 | Out-String).Trim()
    if ($expectedName -ne "" -or $expectedEmail -ne "") {
        $localName = (& git -C $RepoRoot config --local user.name 2>&1 | Out-String).Trim()
        $localEmail = (& git -C $RepoRoot config --local user.email 2>&1 | Out-String).Trim()
        $nameMismatch = ($expectedName -ne "" -and $localName -ne $expectedName)
        $emailMismatch = ($expectedEmail -ne "" -and $localEmail -ne $expectedEmail)
        if ($nameMismatch -or $emailMismatch) {
            Write-Error "Repo-local git author mismatch (got '$localName <$localEmail>', expected '$expectedName <$expectedEmail>' per local hal.expectedAuthor* lock)."
            $global:LASTEXITCODE = 1
            return
        }
        Write-Host "OK: Repo-local git identity matches local hal.expectedAuthor* lock ($localName <$localEmail>)." -ForegroundColor Green
        $global:LASTEXITCODE = 0
        return
    }

    $gitName = (& git -C $RepoRoot config user.name 2>&1 | Out-String).Trim()
    $gitEmail = (& git -C $RepoRoot config user.email 2>&1 | Out-String).Trim()
    if ([string]::IsNullOrWhiteSpace($gitName) -or [string]::IsNullOrWhiteSpace($gitEmail)) {
        Write-Error "Git author identity is not configured (user.name='$gitName', user.email='$gitEmail'). Set git config --local user.name and user.email."
        $global:LASTEXITCODE = 1
        return
    }
    if ($gitEmail -notmatch '(?i)noreply') {
        Write-Host "WARN: Git author email '$gitEmail' is not a noreply address. Consider setting a repo-local noreply email (git config --local user.email) and optional lock (hal.expectedAuthorName / hal.expectedAuthorEmail)." -ForegroundColor Yellow
    }
    Write-Host "OK: Git identity verified ($gitName <$gitEmail>)." -ForegroundColor Green
    $global:LASTEXITCODE = 0
}

function Invoke-LinkCheckStep {
    param(
        [string]$TargetAcId,
        [string]$TargetDossierPath,
        [switch]$RunFullLinkCheck,
        [switch]$BypassLinkCache
    )
    $linkArgs = @{}
    if ($BypassLinkCache) { $linkArgs["NoCache"] = $true }
    if ($RunFullLinkCheck) {
        & (Join-Path $PSScriptRoot "check_source_links.ps1") @linkArgs
    } elseif ($TargetAcId -ne "") {
        $linkTargets = New-Object System.Collections.Generic.List[string]
        if (Test-Path $TargetDossierPath) { $linkTargets.Add($TargetDossierPath) }
        $gitOut = & git -C $RepoRoot status --porcelain 2>&1
        foreach ($gl in $gitOut) {
            $s = [string]$gl
            if ($s.Length -lt 4) { continue }
            $relPath = $s.Substring(3).Trim().Trim('"')
            if ($relPath -match ' -> (.+)$') { $relPath = $Matches[1].Trim().Trim('"') }
            if ($relPath -match '(?i)^docs[/\\].*\.md$') {
                $fullRel = Join-Path $RepoRoot $relPath
                if ((Test-Path $fullRel) -and (-not $linkTargets.Contains($fullRel))) {
                    $linkTargets.Add($fullRel)
                }
            }
        }
        if ($linkTargets.Count -gt 0) {
            & (Join-Path $PSScriptRoot "check_source_links.ps1") -Path $linkTargets.ToArray() @linkArgs
        } else {
            & (Join-Path $PSScriptRoot "check_source_links.ps1") -ChangedOnly @linkArgs
        }
    } else {
        & (Join-Path $PSScriptRoot "check_source_links.ps1") -ChangedOnly @linkArgs
    }
}

function Invoke-PlayerLogCheck {
    param(
        [string]$TargetAcId,
        [switch]$SkipFreshnessCheck
    )
    if (-not (Test-Path $PlayerLogPath)) {
        Write-Error "Sea Power Player.log not found at: $PlayerLogPath"
        $global:LASTEXITCODE = 1
        return
    }
    $logItem = Get-Item $PlayerLogPath
    $logUtc = $logItem.LastWriteTimeUtc
    Write-Host ("Player.log timestamp: {0} (UTC {1:yyyy-MM-dd HH:mm:ss})" -f $logItem.LastWriteTime, $logUtc) -ForegroundColor Gray

    if (-not $SkipFreshnessCheck) {
        $lastSyncUtc = $null
        $syncSource = ""
        $syncStampPath = Join-Path $RepoRoot "tmp\last_sync_utc.txt"
        if (Test-Path $syncStampPath) {
            $rawStamp = (Get-Content -Path $syncStampPath -Raw -Encoding UTF8).Trim()
            if ($rawStamp -ne "") {
                $lastSyncUtc = [DateTime]::Parse($rawStamp, [System.Globalization.CultureInfo]::InvariantCulture, [System.Globalization.DateTimeStyles]::RoundtripKind).ToUniversalTime()
                $syncSource = "tmp/last_sync_utc.txt"
            }
        }
        if ($null -eq $lastSyncUtc) {
            $deployedDir = Join-Path $StreamingAssetsDir "rubbeldiekatz_historical_aircraft_loadouts"
            if (Test-Path $deployedDir) {
                $newestFile = Get-ChildItem -Path $deployedDir -Recurse -File | Sort-Object LastWriteTimeUtc -Descending | Select-Object -First 1
                if ($null -ne $newestFile) {
                    $lastSyncUtc = $newestFile.LastWriteTimeUtc
                    $syncSource = "deployed mod folder"
                }
            }
        }
        if ($null -ne $lastSyncUtc) {
            Write-Host ("Last deploy sync    : UTC {0:yyyy-MM-dd HH:mm:ss} ({1})" -f $lastSyncUtc, $syncSource) -ForegroundColor Gray
            if ($logUtc -lt $lastSyncUtc) {
                Write-Error ("Stale Player.log: log timestamp (UTC {0:yyyy-MM-dd HH:mm:ss}) is older than the last deploy sync (UTC {1:yyyy-MM-dd HH:mm:ss}). Launch Sea Power and inspect the deployed mod first." -f $logUtc, $lastSyncUtc)
                $global:LASTEXITCODE = 1
                return
            }
        }
    }

    $hits = Select-String -Path $PlayerLogPath -Pattern "Error|Exception|Warning" |
        Where-Object { $_.Line -match ("(?i)({0}|rubbeldiekatz|Historical Aircraft Loadouts)" -f [regex]::Escape($TargetAcId)) }
    if ($hits) {
        Write-Host "Found mod/aircraft error or warning lines in Player.log:" -ForegroundColor Red
        foreach ($h in $hits) {
            Write-Host ("  Line {0}: {1}" -f $h.LineNumber, $h.Line.Trim()) -ForegroundColor Red
        }
        $global:LASTEXITCODE = 1
        return
    }
    Write-Host "OK: Player.log is fresh and contains zero mod or '$TargetAcId' errors/warnings." -ForegroundColor Green
}

function Invoke-VerifyChain {
    param(
        [string]$TargetAcId,
        [string]$TargetDossierPath,
        [switch]$RunFullLinkCheck,
        [switch]$BypassLinkCache
    )

    if ($TargetAcId -ne "") {
        Invoke-Step "Pre-check: Dossier exists and contains zero TODO markers ($TargetAcId)" {
            if (-not (Test-Path $TargetDossierPath)) {
                Write-Error "Missing dossier: $TargetDossierPath"
                $global:LASTEXITCODE = 1
                return
            }
            $todoHits = Select-String -Path $TargetDossierPath -Pattern '\bTODO\b|example\.invalid'
            if ($todoHits) {
                Write-Host "Found unfinished placeholder(s) in $TargetDossierPath`:" -ForegroundColor Red
                foreach ($h in $todoHits) {
                    Write-Host ("  Line {0}: {1}" -f $h.LineNumber, $h.Line.Trim()) -ForegroundColor Red
                }
                $global:LASTEXITCODE = 1
                return
            }
            Write-Host "OK: Zero TODO/placeholder markers in $TargetDossierPath" -ForegroundColor Green
        }
    }

    Invoke-Step "Step 1/4: Regenerate docs/VERIFICATION_MATRIX.md & README progress SVGs" {
        & (Join-Path $PSScriptRoot "update_verification_matrix.ps1") -RepoRoot $RepoRoot -SeaPowerOriginal $seaPowerOriginal
    }

    Invoke-Step "Step 2/4: Validate mod payload, mission contracts, IOC/FOC & dossier schema (fail-fast local check)" {
        & (Join-Path $PSScriptRoot "validate_mod.ps1") -RepoRoot $RepoRoot -SeaPowerOriginal $seaPowerOriginal
    }

    Invoke-Step "Step 3/4: Live-verify source URLs (check_source_links.ps1)" {
        Invoke-LinkCheckStep -TargetAcId $TargetAcId -TargetDossierPath $TargetDossierPath -RunFullLinkCheck:$RunFullLinkCheck -BypassLinkCache:$BypassLinkCache
    }

    Invoke-Step "Step 4/4: Verify repo-local git author identity (privacy safeguard)" {
        Invoke-GitIdentityCheck
    }
}

function Write-VisualInspectionChecklist {
    param(
        [string]$TargetAcId
    )
    $modIni = Join-Path $RepoRoot ("mod\aircraft\{0}.ini" -f $TargetAcId)
    $origIni = Join-Path $seaPowerOriginal ("aircraft\{0}.ini" -f $TargetAcId)
    $activeIni = if (Test-Path $modIni) { $modIni } elseif (Test-Path $origIni) { $origIni } else { "" }
    if ($activeIni -eq "") { return }

    function Get-IniSummary {
        param([string]$IniFile)
        $avail = New-Object System.Collections.Generic.List[string]
        $secKeys = New-Object System.Collections.Generic.List[string]
        $hidesByLoadout = @{}
        $dateBased = New-Object System.Collections.Specialized.OrderedDictionary
        $loadoutDates = New-Object System.Collections.Specialized.OrderedDictionary
        $curSec = ""
        foreach ($l in (Get-Content -Path $IniFile -Encoding UTF8)) {
            $c = ($l -split '//|#')[0].Trim()
            if ($c -eq "") { continue }
            if ($c -match '^\[([^\]]+)\]$') {
                $curSec = $Matches[1].Trim()
                if ($curSec -match '^WeaponSystem\d+([A-Za-z0-9_\-]+)$') {
                    $lk = $Matches[1]
                    if ($secKeys -notcontains $lk) { $secKeys.Add($lk) }
                }
                continue
            }
            if ($c -match '^AvailableLoadouts\s*=\s*(.+)$') {
                foreach ($k in ($Matches[1] -split ',')) {
                    $tk = $k.Trim()
                    if ($tk -ne "" -and $avail -notcontains $tk) { $avail.Add($tk) }
                }
            }
            if ($c -match '^(DateBased_[A-Za-z0-9_\-]+)\s*=\s*(.+)$') {
                $dateBased[$Matches[1]] = $Matches[2].Trim()
            }
            if ($c -match '^(LoadoutDate_[A-Za-z0-9_\-]+)\s*=\s*(.+)$') {
                $loadoutDates[$Matches[1]] = $Matches[2].Trim()
            }
            if ($curSec -match '^WeaponSystem\d+([A-Za-z0-9_\-]+)$') {
                $lk = $Matches[1]
                if ($c -match '^SubModelsToHide\s*=\s*(.+)$') {
                    if (-not $hidesByLoadout.ContainsKey($lk)) { $hidesByLoadout[$lk] = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase) }
                    foreach ($hm in ($Matches[1] -split ',')) {
                        $th = $hm.Trim()
                        if ($th -ne "") { [void]$hidesByLoadout[$lk].Add($th) }
                    }
                }
            }
        }
        return [PSCustomObject]@{
            Avail        = $avail
            SecKeys      = $secKeys
            Hides        = $hidesByLoadout
            DateBased    = $dateBased
            LoadoutDates = $loadoutDates
        }
    }

    $act = Get-IniSummary -IniFile $activeIni
    $orig = if (Test-Path $origIni) { Get-IniSummary -IniFile $origIni } else { $null }

    $orderedKeys = New-Object System.Collections.Generic.List[string]
    foreach ($bi in @("Empty", "Ferry", "Default")) {
        if ($act.SecKeys -contains $bi -and $orderedKeys -notcontains $bi) { $orderedKeys.Add($bi) }
    }
    foreach ($ak in $act.Avail) {
        if ($orderedKeys -notcontains $ak) { $orderedKeys.Add($ak) }
    }

    Write-Host ""
    Write-Host "================ UNIT REFERENCE VISUAL CHECKLIST ($TargetAcId) ================" -ForegroundColor Cyan
    Write-Host ("  Active INI : {0}" -f $(if (Test-Path $modIni) { "mod/aircraft/$TargetAcId.ini" } else { "original/aircraft/$TargetAcId.ini (vanilla-verified)" })) -ForegroundColor Gray
    Write-Host "  1. Confirm header shows 'Source: Historical Aircraft Loadouts', gun rounds, and countermeasures."
    Write-Host ("  2. Inspect all {0} loadouts (underside + front/side-quarter 3D angles):" -f $orderedKeys.Count)
    foreach ($lk in $orderedKeys) {
        $scope = if ($act.Avail -contains $lk) { "Available" } else { "Implicit" }
        $actHideStr = if ($act.Hides.ContainsKey($lk)) { (@($act.Hides[$lk] | Sort-Object)) -join ',' } else { "-" }
        $origHideStr = if ($null -ne $orig -and $orig.Hides.ContainsKey($lk)) { (@($orig.Hides[$lk] | Sort-Object)) -join ',' } else { "-" }
        $isNewSection = ($null -ne $orig -and $orig.SecKeys -notcontains $lk)
        $diffNote = ""
        if ($isNewSection) {
            $diffNote = " [NEW LOADOUT - hide: $actHideStr]"
        } elseif ($actHideStr -ne $origHideStr) {
            $diffNote = " [CHECK 3D SUBMODEL HIDE: vanilla='$origHideStr' -> mod='$actHideStr']"
        }
        Write-Host ("     [ ] {0,-20} ({1}){2}" -f $lk, $scope, $diffNote)
    }
    if ($act.DateBased.Count -gt 0 -or $act.LoadoutDates.Count -gt 0) {
        Write-Host "  3. Hover every DateBased_* / LoadoutDate_* tooltip:"
        foreach ($dbk in $act.DateBased.Keys) {
            Write-Host ("     [ ] {0} = {1}" -f $dbk, $act.DateBased[$dbk])
        }
        foreach ($ldk in $act.LoadoutDates.Keys) {
            Write-Host ("     [ ] {0} = {1}" -f $ldk, $act.LoadoutDates[$ldk])
        }
    }
    # Detect non-default-nation _<Nation> loadout overrides affected by BUG-001 / BUG-002 (docs/GAME_BUGS.md)
    $defaultNation = ""
    $sqIni = Join-Path $seaPowerOriginal ("aircraft\{0}_squadrons.ini" -f $TargetAcId)
    if (Test-Path $sqIni) {
        $inDefaultSq = $false
        foreach ($sl in (Get-Content -Path $sqIni -Encoding UTF8)) {
            $sc = ($sl -split '//|#')[0].Trim()
            if ($sc -match '^\[([^\]]+)\]$') {
                $inDefaultSq = ($Matches[1].Trim() -ieq "Default")
                continue
            }
            if ($inDefaultSq -and $sc -match '^Nation\s*=\s*(.+)$') {
                $defaultNation = $Matches[1].Trim()
                break
            }
        }
    }
    $nationOverrides = New-Object System.Collections.Generic.List[string]
    foreach ($sk in $act.SecKeys) {
        if ($sk -match '^([A-Za-z0-9]+)_([A-Za-z0-9\-]+)$') {
            $nSuffix = $Matches[2]
            if ($defaultNation -eq "" -or $nSuffix -ine $defaultNation) {
                if ($nationOverrides -notcontains $sk) { $nationOverrides.Add($sk) }
            }
        }
    }
    if ($nationOverrides.Count -gt 0) {
        Write-Host ("  4. Non-default-nation overrides detected ({0}; [Default] Nation={1}):" -f ($nationOverrides -join ', '), $(if ($defaultNation -ne "") { $defaultNation } else { "unknown" })) -ForegroundColor Yellow
        Write-Host "     [ ] Validate these in a live Mission Editor spawn (not Unit Reference Replace or Mission Editor tooltip; see BUG-001/BUG-002 in docs/GAME_BUGS.md)." -ForegroundColor Yellow
    }
    Write-Host "  * Log any newly tested & validated Sea Power engine/UI/vanilla-INI bugs in docs/GAME_BUGS.md." -ForegroundColor Gray
    Write-Host "===============================================================================" -ForegroundColor Cyan
}

Write-Host "==================================================================" -ForegroundColor White
Write-Host ("Historical Aircraft Loadouts Pipeline | Stage: {0}{1}" -f $Stage.ToUpper(), $(if ($acId -ne "") { " | Aircraft: $acId" } else { "" })) -ForegroundColor White
Write-Host "==================================================================" -ForegroundColor White

switch ($Stage) {
    "prepare" {
        if ($acId -eq "") {
            Write-Error "-AircraftId is required for -Stage prepare."
            exit 1
        }
        if ($nonHistorical -contains $acId) {
            Write-Error "Aircraft '$acId' is a non-historical airframe and must remain untouched."
            exit 1
        }
        if ($prefix -eq "civ") {
            Write-Error "Aircraft '$acId' is an excluded civilian airframe and must remain untouched."
            exit 1
        }

        $tmpDir = Join-Path $RepoRoot "tmp"
        if (-not (Test-Path $tmpDir)) {
            New-Item -ItemType Directory -Path $tmpDir -Force | Out-Null
        }
        $baselineOut = Join-Path $tmpDir ("baseline_{0}.txt" -f $acId)

        Invoke-Step "Step 1/2: Extract vanilla baseline to stdout and tmp/baseline_$acId.txt" {
            & (Join-Path $PSScriptRoot "extract_aircraft_baseline.ps1") -AircraftId $acId -RepoRoot $RepoRoot -SeaPowerOriginal $seaPowerOriginal -OutFile $baselineOut
            Get-Content -Path $baselineOut -Encoding UTF8
        }

        if ($Scaffold) {
            Invoke-Step "Step 2/2: Scaffold schema-locked Research Dossier (if absent)" {
                if (Test-Path $dossierPath) {
                    Write-Host "Dossier already exists; leaving untouched: $dossierPath" -ForegroundColor Yellow
                } else {
                    $scafArgs = @{
                        AircraftId       = $acId
                        RepoRoot         = $RepoRoot
                        SeaPowerOriginal = $seaPowerOriginal
                    }
                    if ($VanillaVerified) { $scafArgs["VanillaVerified"] = $true }
                    & (Join-Path $PSScriptRoot "new_aircraft_dossier.ps1") @scafArgs
                }
            }
        } else {
            Write-Host ""
            Write-Host ">>> Step 2/2: Scaffold skipped (pass -Scaffold after user approves audit, or call new_aircraft_dossier.ps1)." -ForegroundColor Gray
        }

        Write-Host ""
        Write-Host "STOP GATE (MANDATORY): Step 2a: Locate, open, and tier-qualify Tier 1/2 primary sources upfront." -ForegroundColor Yellow
        Write-Host "Step 2b: Present Verified Source Inventory, Finding / Verdict / Proposed Change table, and explicit" -ForegroundColor Yellow
        Write-Host "core-principles recommendations for user approval BEFORE editing mod/aircraft/$acId.ini." -ForegroundColor Yellow
    }

    "verify" {
        Invoke-VerifyChain -TargetAcId $acId -TargetDossierPath $dossierPath -RunFullLinkCheck:$FullLinkCheck -BypassLinkCache:$NoCache
        Write-Host ""
        Write-Host "VERIFY STAGE PASSED." -ForegroundColor Green
    }

    "deploy" {
        Invoke-VerifyChain -TargetAcId $acId -TargetDossierPath $dossierPath -RunFullLinkCheck:$FullLinkCheck -BypassLinkCache:$NoCache

        Invoke-Step "Step 5/5: Sync validated mod payload to Sea Power StreamingAssets" {
            & (Join-Path $PSScriptRoot "sync_to_game.ps1") -RepoRoot $RepoRoot -StreamingAssetsDir $StreamingAssetsDir -SkipValidate
        }

        $tmpDir = Join-Path $RepoRoot "tmp"
        if (-not (Test-Path $tmpDir)) { New-Item -ItemType Directory -Path $tmpDir -Force | Out-Null }
        $syncStampPath = Join-Path $tmpDir "last_sync_utc.txt"
        [System.IO.File]::WriteAllText($syncStampPath, (Get-Date).ToUniversalTime().ToString("o"), (New-Object System.Text.UTF8Encoding($false)))

        Write-Host ""
        Write-Host "DEPLOY STAGE PASSED (do NOT commit to main until in-game inspection & -Stage postcheck pass)." -ForegroundColor Green
        if ($acId -ne "") {
            Write-VisualInspectionChecklist -TargetAcId $acId
            Write-Host ""
            Write-Host "NEXT GATES:" -ForegroundColor Yellow
            Write-Host "  1. Complete the checklist above in Sea Power Unit Reference (and Mission Editor if flagged)." -ForegroundColor Yellow
            Write-Host "  2. Run: -Stage logcheck -AircraftId $acId (verify Player.log before editing dossier)." -ForegroundColor Yellow
            Write-Host "  3. Update docs/research/$prefix/$acId.md '## In-Game Verification', then run: -Stage postcheck -AircraftId $acId" -ForegroundColor Yellow
        }
    }

    "logcheck" {
        if ($acId -eq "") {
            Write-Error "-AircraftId is required for -Stage logcheck."
            exit 1
        }

        Invoke-Step "Step 1/1: Verify Sea Power Player.log freshness and zero mod/aircraft errors/warnings" {
            Invoke-PlayerLogCheck -TargetAcId $acId -SkipFreshnessCheck:$AllowStaleLog
        }

        Write-Host ""
        Write-Host "LOGCHECK PASSED. Now update docs/research/$prefix/$acId.md '## In-Game Verification' and run: -Stage postcheck -AircraftId $acId" -ForegroundColor Green
    }

    "postcheck" {
        if ($acId -eq "") {
            Write-Error "-AircraftId is required for -Stage postcheck."
            exit 1
        }

        Invoke-Step "Step 1/5: Verify Sea Power Player.log freshness and zero mod/aircraft errors/warnings" {
            Invoke-PlayerLogCheck -TargetAcId $acId -SkipFreshnessCheck:$AllowStaleLog
        }

        Invoke-Step "Step 2/5: Verify dossier In-Game Verification is completed (zero TODOs, not Pending)" {
            if (-not (Test-Path $dossierPath)) {
                Write-Error "Missing dossier: $dossierPath"
                $global:LASTEXITCODE = 1
                return
            }
            $raw = Get-Content -Path $dossierPath -Raw -Encoding UTF8
            if ($raw -match '\bTODO\b|example\.invalid') {
                Write-Error "Dossier still contains TODO or example.invalid placeholder: $dossierPath"
                $global:LASTEXITCODE = 1
                return
            }
            $verMatch = [regex]::Match($raw, '(?ms)^## In-Game Verification\r?\n(.*?)(^## |\z)')
            if (-not $verMatch.Success) {
                Write-Error "Missing '## In-Game Verification' section in $dossierPath"
                $global:LASTEXITCODE = 1
                return
            }
            $verBody = $verMatch.Groups[1].Value
            if ($verBody -match '(?i)\bPending\b') {
                Write-Error "Dossier '## In-Game Verification' still says Pending in $dossierPath -- log actual visual inspection results first."
                $global:LASTEXITCODE = 1
                return
            }
            if ($verBody -notmatch '(?m)^-\s+\*\*Visual & Session Log Check:\*\*\s+Passed\b') {
                Write-Error "Dossier '- **Visual & Session Log Check:**' must begin with 'Passed' in $dossierPath"
                $global:LASTEXITCODE = 1
                return
            }
            Write-Host "OK: Visual & Session Log Check recorded as Passed in $dossierPath" -ForegroundColor Green
        }

        Invoke-Step "Step 3/5: Regenerate matrix/SVGs and run final full validation pass (validate_mod.ps1)" {
            & (Join-Path $PSScriptRoot "update_verification_matrix.ps1") -RepoRoot $RepoRoot -SeaPowerOriginal $seaPowerOriginal
            if ($LASTEXITCODE -ne 0) { return }
            & (Join-Path $PSScriptRoot "validate_mod.ps1") -RepoRoot $RepoRoot -SeaPowerOriginal $seaPowerOriginal
        }

        Invoke-Step "Step 4/5: Live-verify source URLs on target dossier & changed docs (check_source_links.ps1)" {
            Invoke-LinkCheckStep -TargetAcId $acId -TargetDossierPath $dossierPath -RunFullLinkCheck:$FullLinkCheck -BypassLinkCache:$NoCache
        }

        Invoke-Step "Step 5/5: Verify repo-local git author identity (privacy safeguard)" {
            Invoke-GitIdentityCheck
        }

        Write-Host ""
        Write-Host "POSTCHECK STAGE PASSED. Ready to commit and push to origin/main." -ForegroundColor Green
    }
}

exit 0
