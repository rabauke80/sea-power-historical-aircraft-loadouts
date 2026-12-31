<#
.SYNOPSIS
    Installs the repo-local Git pre-commit hook enforcing scripts/pre_commit_check.ps1.
#>

[CmdletBinding()]
param(
    [string]$RepoRoot = ""
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($RepoRoot)) { $RepoRoot = Split-Path -Parent $PSScriptRoot }

$hooksDir = Join-Path $RepoRoot ".git\hooks"
if (-not (Test-Path $hooksDir)) {
    Write-Error "Git hooks directory not found: $hooksDir"
    exit 1
}

$hookPath = Join-Path $hooksDir "pre-commit"
$hookContent = @"
#!/bin/sh
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "scripts/pre_commit_check.ps1"
exit `$?
"@

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($hookPath, ($hookContent -replace "`r`n", "`n") + "`n", $utf8NoBom)
Write-Host "Installed Git pre-commit hook: $hookPath" -ForegroundColor Green
exit 0
