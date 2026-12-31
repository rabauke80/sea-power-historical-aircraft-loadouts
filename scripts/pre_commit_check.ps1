<#
.SYNOPSIS
    Pre-commit validation gate for Historical Aircraft Loadouts.
.DESCRIPTION
    Blocks commits if repo-local git identity is wrong, if staged dossiers or mod overrides on main
    still have Pending/TODO verification markers, if validate_mod.ps1 fails, or if staged docs
    contain broken source URLs.
#>

[CmdletBinding()]
param(
    [string]$RepoRoot = "",
    [string]$StreamingAssetsDir = "C:\Program Files (x86)\Steam\steamapps\common\Sea Power\Sea Power_Data\StreamingAssets"
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($RepoRoot)) { $RepoRoot = Split-Path -Parent $PSScriptRoot }
$seaPowerOriginal = Join-Path $StreamingAssetsDir "original"

Write-Host "=== Pre-Commit Gate (Historical Aircraft Loadouts) ===" -ForegroundColor Cyan

# 1. Verify git author identity (enforcing optional untracked hal.expectedAuthor* lock when configured)
$expectedName = (& git -C $RepoRoot config --local hal.expectedAuthorName 2>&1 | Out-String).Trim()
$expectedEmail = (& git -C $RepoRoot config --local hal.expectedAuthorEmail 2>&1 | Out-String).Trim()
if ($expectedName -ne "" -or $expectedEmail -ne "") {
    $localName = (& git -C $RepoRoot config --local user.name 2>&1 | Out-String).Trim()
    $localEmail = (& git -C $RepoRoot config --local user.email 2>&1 | Out-String).Trim()
    $nameMismatch = ($expectedName -ne "" -and $localName -ne $expectedName)
    $emailMismatch = ($expectedEmail -ne "" -and $localEmail -ne $expectedEmail)
    if ($nameMismatch -or $emailMismatch) {
        Write-Host "PRE-COMMIT BLOCKED: Repo-local git author mismatch (got '$localName <$localEmail>', expected '$expectedName <$expectedEmail>' per local hal.expectedAuthor* lock)." -ForegroundColor Red
        exit 1
    }
    Write-Host "OK: Repo-local git identity matches local hal.expectedAuthor* lock ($localName <$localEmail>)." -ForegroundColor Green
} else {
    $gitName = (& git -C $RepoRoot config user.name 2>&1 | Out-String).Trim()
    $gitEmail = (& git -C $RepoRoot config user.email 2>&1 | Out-String).Trim()
    if ([string]::IsNullOrWhiteSpace($gitName) -or [string]::IsNullOrWhiteSpace($gitEmail)) {
        Write-Host "PRE-COMMIT BLOCKED: Git author identity is not configured (user.name='$gitName', user.email='$gitEmail')." -ForegroundColor Red
        exit 1
    }
    if ($gitEmail -notmatch '(?i)noreply') {
        Write-Host "WARN: Git author email '$gitEmail' is not a noreply address. Consider setting a repo-local noreply email and optional hal.expectedAuthor* lock." -ForegroundColor Yellow
    }
    Write-Host "OK: Git identity verified ($gitName <$gitEmail>)." -ForegroundColor Green
}

$branch = (& git -C $RepoRoot rev-parse --abbrev-ref HEAD 2>&1 | Out-String).Trim()
$stagedRaw = & git -C $RepoRoot diff --cached --name-only --diff-filter=ACMR 2>&1
$stagedFiles = @($stagedRaw | ForEach-Object { ([string]$_).Trim() } | Where-Object { $_ -ne "" })

# 2. Check staged dossiers and mod aircraft overrides for incomplete verification
$dossiersToCheck = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)
$docsForLinks = New-Object System.Collections.Generic.List[string]

foreach ($rel in $stagedFiles) {
    $norm = $rel -replace '\\', '/'
    if ($norm -match '^docs/research/[^/]+/([^/]+)\.md$') {
        [void]$dossiersToCheck.Add($norm)
    } elseif ($norm -match '^mod/aircraft/([a-z0-9_\-]+)\.ini$') {
        $acId = $Matches[1].ToLower()
        $prefix = ($acId -split '_')[0]
        [void]$dossiersToCheck.Add("docs/research/$prefix/$acId.md")
    }
    if ($norm -match '^docs/(research/.+|SOURCES|ASSET_GAPS|WEAPON_SOURCES|GAME_BUGS)\.md$') {
        $fullDoc = Join-Path $RepoRoot ($norm -replace '/', '\')
        if ((Test-Path $fullDoc) -and (-not $docsForLinks.Contains($fullDoc))) {
            $docsForLinks.Add($fullDoc)
        }
    }
}

foreach ($dRel in $dossiersToCheck) {
    $dFull = Join-Path $RepoRoot ($dRel -replace '/', '\')
    if (-not (Test-Path $dFull)) {
        Write-Host "PRE-COMMIT BLOCKED: Missing research dossier '$dRel' for staged aircraft override." -ForegroundColor Red
        exit 1
    }
    $raw = Get-Content -Path $dFull -Raw -Encoding UTF8
    if ($raw -match '\bTODO\b|example\.invalid') {
        Write-Host "PRE-COMMIT BLOCKED: Dossier '$dRel' still contains TODO or example.invalid placeholder." -ForegroundColor Red
        exit 1
    }
    if ($branch -eq "main") {
        $verMatch = [regex]::Match($raw, '(?ms)^## In-Game Verification\r?\n(.*?)(^## |\z)')
        if (-not $verMatch.Success) {
            Write-Host "PRE-COMMIT BLOCKED: Dossier '$dRel' is missing '## In-Game Verification'." -ForegroundColor Red
            exit 1
        }
        $verBody = $verMatch.Groups[1].Value
        if ($verBody -match '(?i)\bPending\b' -or $verBody -notmatch '(?m)^-\s+\*\*Visual & Session Log Check:\*\*\s+Passed\b') {
            Write-Host "PRE-COMMIT BLOCKED: Refusing to commit '$dRel' to 'main' while '## In-Game Verification' is Pending or not marked Passed. Finish Stage 5 visual inspection and Stage 6 -Stage postcheck first." -ForegroundColor Red
            exit 1
        }
    }
}

# 3. Run full local validation suite
& (Join-Path $PSScriptRoot "validate_mod.ps1") -RepoRoot $RepoRoot -SeaPowerOriginal $seaPowerOriginal
if ($LASTEXITCODE -ne 0) {
    Write-Host "PRE-COMMIT BLOCKED: scripts/validate_mod.ps1 failed." -ForegroundColor Red
    exit $LASTEXITCODE
}

# 4. Live-verify links in staged documentation files (uses 30-min session cache)
if ($docsForLinks.Count -gt 0) {
    & (Join-Path $PSScriptRoot "check_source_links.ps1") -Path $docsForLinks.ToArray()
    if ($LASTEXITCODE -ne 0) {
        Write-Host "PRE-COMMIT BLOCKED: scripts/check_source_links.ps1 failed on staged docs." -ForegroundColor Red
        exit $LASTEXITCODE
    }
}

Write-Host "PRE-COMMIT GATE PASSED." -ForegroundColor Green
exit 0
