<#
.SYNOPSIS
    Chained, fail-fast Research & Verification Pipeline orchestrator for Historical Aircraft Loadouts.
.DESCRIPTION
    Enforces deterministic, reproducible execution across all four scripted stages:
      -Stage prepare   : Extracts vanilla baseline (and optional dossier scaffold) and displays the pre-INI user-approval stop gate.
      -Stage verify    : Checks zero TODOs (when -AircraftId given), regenerates VERIFICATION_MATRIX.md, live-verifies URLs, and runs validate_mod.ps1.
      -Stage deploy    : Runs -Stage verify first, then mirrors mod/ to Sea Power StreamingAssets via sync_to_game.ps1.
      -Stage postcheck : Scans Sea Power Player.log for mod/aircraft errors, verifies dossier visual check is logged (not Pending), verifies repo git identity, and re-runs validate_mod.ps1.
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("prepare", "verify", "deploy", "postcheck")]
    [string]$Stage,
    [string]$AircraftId = "",
    [switch]$Scaffold,
    [switch]$VanillaVerified,
    [switch]$FullLinkCheck,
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

function Invoke-VerifyChain {
    param(
        [string]$TargetAcId,
        [string]$TargetDossierPath,
        [switch]$RunFullLinkCheck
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

    Invoke-Step "Step 1/3: Regenerate docs/VERIFICATION_MATRIX.md" {
        & (Join-Path $PSScriptRoot "update_verification_matrix.ps1") -RepoRoot $RepoRoot -SeaPowerOriginal $seaPowerOriginal
    }

    Invoke-Step "Step 2/3: Live-verify source URLs (check_source_links.ps1)" {
        if ($RunFullLinkCheck) {
            & (Join-Path $PSScriptRoot "check_source_links.ps1")
        } elseif ($TargetAcId -ne "") {
            $linkTargets = New-Object System.Collections.Generic.List[string]
            $linkTargets.Add($TargetDossierPath)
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
            & (Join-Path $PSScriptRoot "check_source_links.ps1") -Path $linkTargets.ToArray()
        } else {
            & (Join-Path $PSScriptRoot "check_source_links.ps1") -ChangedOnly
        }
    }

    Invoke-Step "Step 3/3: Validate mod payload, mission contracts, IOC/FOC & dossier schema" {
        & (Join-Path $PSScriptRoot "validate_mod.ps1") -RepoRoot $RepoRoot -SeaPowerOriginal $seaPowerOriginal
    }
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
        Write-Host "STOP GATE (MANDATORY): Research Tier 1/2 primary sources, live-verify URLs, and present" -ForegroundColor Yellow
        Write-Host "Finding / Verdict / Proposed Change table for explicit user approval BEFORE editing mod/aircraft/$acId.ini." -ForegroundColor Yellow
    }

    "verify" {
        Invoke-VerifyChain -TargetAcId $acId -TargetDossierPath $dossierPath -RunFullLinkCheck:$FullLinkCheck
        Write-Host ""
        Write-Host "VERIFY STAGE PASSED." -ForegroundColor Green
    }

    "deploy" {
        Invoke-VerifyChain -TargetAcId $acId -TargetDossierPath $dossierPath -RunFullLinkCheck:$FullLinkCheck

        Invoke-Step "Step 4/4: Sync validated mod payload to Sea Power StreamingAssets" {
            & (Join-Path $PSScriptRoot "sync_to_game.ps1") -RepoRoot $RepoRoot -StreamingAssetsDir $StreamingAssetsDir -SkipValidate
        }

        Write-Host ""
        Write-Host "DEPLOY STAGE PASSED." -ForegroundColor Green
        if ($acId -ne "") {
            Write-Host "NEXT GATE: Inspect '$acId' in Sea Power Unit Reference (all loadouts + DateBased_* tooltips), update" -ForegroundColor Yellow
            Write-Host "docs/research/$prefix/$acId.md '## In-Game Verification', then run: -Stage postcheck -AircraftId $acId" -ForegroundColor Yellow
        }
    }

    "postcheck" {
        if ($acId -eq "") {
            Write-Error "-AircraftId is required for -Stage postcheck."
            exit 1
        }

        Invoke-Step "Step 1/4: Scan Sea Power Player.log for mod or aircraft errors/warnings" {
            if (-not (Test-Path $PlayerLogPath)) {
                Write-Error "Sea Power Player.log not found at: $PlayerLogPath"
                $global:LASTEXITCODE = 1
                return
            }
            $logItem = Get-Item $PlayerLogPath
            Write-Host ("Player.log timestamp: {0}" -f $logItem.LastWriteTime) -ForegroundColor Gray
            $hits = Select-String -Path $PlayerLogPath -Pattern "Error|Exception|Warning" |
                Where-Object { $_.Line -match ("(?i)({0}|rubbeldiekatz|Historical Aircraft Loadouts)" -f [regex]::Escape($acId)) }
            if ($hits) {
                Write-Host "Found mod/aircraft error or warning lines in Player.log:" -ForegroundColor Red
                foreach ($h in $hits) {
                    Write-Host ("  Line {0}: {1}" -f $h.LineNumber, $h.Line.Trim()) -ForegroundColor Red
                }
                $global:LASTEXITCODE = 1
                return
            }
            Write-Host "OK: Zero mod or '$acId' errors/warnings in Player.log." -ForegroundColor Green
        }

        Invoke-Step "Step 2/4: Verify dossier In-Game Verification is completed (zero TODOs, not Pending)" {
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

        Invoke-Step "Step 3/4: Verify repo-local git author identity (privacy safeguard)" {
            $gitName = (& git -C $RepoRoot config --local user.name 2>&1 | Out-String).Trim()
            $gitEmail = (& git -C $RepoRoot config --local user.email 2>&1 | Out-String).Trim()
            if ($gitName -ne "rabauke80" -or $gitEmail -ne "67376231+rabauke80@users.noreply.github.com") {
                Write-Error "Repo-local git author mismatch (got '$gitName <$gitEmail>', expected 'rabauke80 <67376231+rabauke80@users.noreply.github.com>')."
                $global:LASTEXITCODE = 1
                return
            }
            Write-Host "OK: Repo-local git identity verified ($gitName <$gitEmail>)." -ForegroundColor Green
        }

        Invoke-Step "Step 4/4: Final full validation pass (validate_mod.ps1)" {
            & (Join-Path $PSScriptRoot "validate_mod.ps1") -RepoRoot $RepoRoot -SeaPowerOriginal $seaPowerOriginal
        }

        Write-Host ""
        Write-Host "POSTCHECK STAGE PASSED. Ready to commit and push." -ForegroundColor Green
    }
}

exit 0
