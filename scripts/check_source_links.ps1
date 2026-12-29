<#
.SYNOPSIS
    Live HTTP verification of every source URL in docs/research/*/*.md.
.DESCRIPTION
    Extracts every Markdown link under "## Primary & Accredited Sources" across
    all research dossiers, checks for broken Markdown URL syntax (unescaped
    parentheses), performs a live HTTP fetch via curl.exe, and detects hard
    errors (404, 401, 410, 5xx, DNS, TLS) as well as soft errors ("Page Not
    Found", "Item not available", DTIC maintenance redirects).
#>

[CmdletBinding()]
param(
    [string]$ResearchDir = (Join-Path (Split-Path -Parent $PSScriptRoot) "docs\research"),
    [int]$TimeoutSeconds = 20,
    [switch]$FailOnWaf
)

$ErrorActionPreference = "Stop"

$userAgent = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

$softErrorPatterns = @(
    '(?i)<title[^>]*>[^<]*(404|page not found|not found|internet archive:\s*error|under maintenance|error\s*-\s*page)[^<]*</title>',
    '(?i)item not available',
    '(?i)this item is no longer available',
    '(?i)requested page could not be found',
    '(?i)the requested url was rejected'
)

$wafPatterns = @(
    '(?i)just a moment\.\.\.',
    '(?i)cf-browser-verification',
    '(?i)challenge-platform',
    '(?i)you don''t have permission to access',
    '(?i)access denied',
    '(?i)attention required! \| cloudflare',
    '(?i)<title>\s*cbo\.gov\s*</title>'
)

$files = Get-ChildItem -Path $ResearchDir -Recurse -Filter "*.md" | Sort-Object FullName
if (-not $files) {
    Write-Output "FAIL: No research dossier markdown files found under $ResearchDir"
    exit 1
}

$tmpBody = Join-Path $env:TEMP ("check_links_body_" + [guid]::NewGuid().ToString("N") + ".tmp")
$passCount = 0
$warnCount = 0
$failCount = 0
$failures = New-Object System.Collections.Generic.List[string]
$warnings = New-Object System.Collections.Generic.List[string]
$urlCache = @{}

function Extract-SourceLinks {
    param([string]$FilePath)
    $results = New-Object System.Collections.Generic.List[object]
    $lines = Get-Content -Path $FilePath -Encoding UTF8
    $lineNum = 0
    foreach ($line in $lines) {
        $lineNum++
        # Skip Shields.io status badges at top of dossier
        if ($line -match '^!\[Verification Status:') { continue }

        # Parse markdown links [label](url) with balanced-parenthesis awareness
        $idx = 0
        while ($idx -lt $line.Length) {
            $openBracket = $line.IndexOf('[', $idx)
            if ($openBracket -lt 0) { break }
            $closeBracket = $line.IndexOf('](', $openBracket)
            if ($closeBracket -lt 0) { break }
            $urlStart = $closeBracket + 2
            $depth = 1
            $pos = $urlStart
            $hasUnescapedParen = $false
            while ($pos -lt $line.Length -and $depth -gt 0) {
                $ch = $line[$pos]
                if ($ch -eq '(') {
                    $depth++
                    $hasUnescapedParen = $true
                } elseif ($ch -eq ')') {
                    $depth--
                    if ($depth -gt 0) { $hasUnescapedParen = $true }
                }
                $pos++
            }
            if ($depth -eq 0) {
                $url = $line.Substring($urlStart, $pos - $urlStart - 1).Trim()
                if ($url -match '^https?://') {
                    $results.Add([PSCustomObject]@{
                        File = $FilePath
                        Line = $lineNum
                        Url = $url
                        HasUnescapedParen = $hasUnescapedParen
                    })
                }
                $idx = $pos
            } else {
                $idx = $closeBracket + 2
            }
        }
    }
    return $results
}

function Test-LiveUrl {
    param([string]$Url)
    if ($urlCache.ContainsKey($Url)) {
        return $urlCache[$Url]
    }

    if (Test-Path $tmpBody) { Remove-Item -Force $tmpBody -ErrorAction SilentlyContinue }

    # Fetch up to first 64KB using Range header first? No - some servers reject Range with 416/400.
    # Instead, use --max-time and abort cleanly after receiving 256KB? curl.exe does not have byte-cap stop without error,
    # so use HEAD first for PDFs/DOCs, and GET for HTML (or fallback to GET with -r 0-65535 if HEAD fails).
    $isBinaryExt = ($Url -match '(?i)\.(pdf|doc|docx|zip)(\?|$)')

    $httpCode = 0
    $finalUrl = $Url
    $contentType = ""
    $curlErr = ""
    $bodySnippet = ""

    $prevEap = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    try {
        if ($isBinaryExt) {
            $meta = & curl.exe -sSLI -A $userAgent -m $TimeoutSeconds -w "`n__META__|%{http_code}|%{url_effective}|%{content_type}" "$Url" 2>&1
            $metaStr = ($meta | Out-String)
            if ($metaStr -match '__META__\|(\d+)\|([^\|]*)\|([^\r\n]*)') {
                $httpCode = [int]$matches[1]
                $finalUrl = $matches[2].Trim()
                $contentType = $matches[3].Trim()
                if ($metaStr -match 'curl:\s*\(\d+\)[^\r\n]+') {
                    $curlErr = $matches[0].Trim()
                }
            } else {
                $curlErr = ($metaStr -replace '\s+', ' ').Trim()
            }
            # Some servers reject HEAD with 405/403/400/501 - retry with ranged GET
            if ($httpCode -in @(0, 400, 403, 405, 501)) {
                $curlErr = ""
                $meta = & curl.exe -sSL -r 0-65535 -A $userAgent -m $TimeoutSeconds -o $tmpBody -w "`n__META__|%{http_code}|%{url_effective}|%{content_type}" "$Url" 2>&1
                $metaStr = ($meta | Out-String)
                if ($metaStr -match '__META__\|(\d+)\|([^\|]*)\|([^\r\n]*)') {
                    $httpCode = [int]$matches[1]
                    $finalUrl = $matches[2].Trim()
                    $contentType = $matches[3].Trim()
                    if ($metaStr -match 'curl:\s*\(\d+\)[^\r\n]+') {
                        $curlErr = $matches[0].Trim()
                    }
                } else {
                    $curlErr = ($metaStr -replace '\s+', ' ').Trim()
                }
            }
        } else {
            $meta = & curl.exe -sSL -A $userAgent -m $TimeoutSeconds -o $tmpBody -w "`n__META__|%{http_code}|%{url_effective}|%{content_type}" "$Url" 2>&1
            $metaStr = ($meta | Out-String)
            if ($metaStr -match '__META__\|(\d+)\|([^\|]*)\|([^\r\n]*)') {
                $httpCode = [int]$matches[1]
                $finalUrl = $matches[2].Trim()
                $contentType = $matches[3].Trim()
                if ($metaStr -match 'curl:\s*\(\d+\)[^\r\n]+') {
                    $curlErr = $matches[0].Trim()
                }
            } else {
                $curlErr = ($metaStr -replace '\s+', ' ').Trim()
            }
        }
    } finally {
        $ErrorActionPreference = $prevEap
    }

    if (Test-Path $tmpBody) {
        try {
            $fs = [System.IO.File]::OpenRead($tmpBody)
            $bufSize = [Math]::Min(65536, [int]$fs.Length)
            $buf = New-Object byte[] $bufSize
            $read = $fs.Read($buf, 0, $bufSize)
            $fs.Close()
            if ($read -gt 0) {
                $bodySnippet = [System.Text.Encoding]::UTF8.GetString($buf, 0, $read)
            }
        } catch {
            $bodySnippet = ""
        }
    }

    $title = ""
    if ($bodySnippet -match '(?is)<title[^>]*>(.*?)</title>') {
        $title = (($matches[1] -replace '\s+', ' ').Trim())
        if ($title.Length -gt 90) { $title = $title.Substring(0, 90) + "..." }
    }

    $status = "PASS"
    $reason = "HTTP $httpCode"

    if ($finalUrl -match '(?i)maint\.html|maintenance') {
        $status = "FAIL"
        $reason = "Maintenance redirect ($finalUrl)"
    } elseif ($httpCode -eq 0) {
        $status = "FAIL"
        $reason = "Network/TLS error: $curlErr"
    } elseif ($httpCode -in @(200, 206)) {
        # Check soft-404 / unavailable patterns on HTML responses
        if ($contentType -match '(?i)text/html' -or $bodySnippet -match '(?i)<html') {
            foreach ($pat in $softErrorPatterns) {
                if ($bodySnippet -match $pat) {
                    $status = "FAIL"
                    $reason = "Soft error on HTTP $httpCode (Title: $title)"
                    break
                }
            }
        }
        if ($status -eq "PASS" -and $curlErr -ne "" -and $curlErr -notmatch 'Operation timed out') {
            $status = "FAIL"
            $reason = "Curl error: $curlErr"
        }
    } elseif ($httpCode -eq 403) {
        $isWaf = $false
        foreach ($pat in $wafPatterns) {
            if ($bodySnippet -match $pat) {
                $isWaf = $true
                break
            }
        }
        $isSoft404 = $false
        foreach ($pat in $softErrorPatterns) {
            if ($bodySnippet -match $pat) {
                $isSoft404 = $true
                break
            }
        }
        if ($isSoft404 -or ($Url -match 'archive\.org')) {
            $status = "FAIL"
            $reason = "HTTP 403 Takedown/Unavailable (Title: $title)"
        } elseif ($isWaf) {
            $status = if ($FailOnWaf) { "FAIL" } else { "WARN" }
            $reason = "HTTP 403 Bot/WAF challenge (Title: $title)"
        } else {
            $status = "FAIL"
            $reason = "HTTP 403 Forbidden (Title: $title)"
        }
    } else {
        $status = "FAIL"
        $reason = "HTTP $httpCode (Title: $title)"
    }

    $res = [PSCustomObject]@{
        Status = $status
        HttpCode = $httpCode
        Reason = $reason
        FinalUrl = $finalUrl
        ContentType = $contentType
        Title = $title
    }
    $urlCache[$Url] = $res
    return $res
}

try {
    foreach ($file in $files) {
        $rel = $file.FullName.Substring((Split-Path -Parent $PSScriptRoot).Length + 1)
        $links = Extract-SourceLinks -FilePath $file.FullName
        Write-Output "=== $rel ($($links.Count) links) ==="
        foreach ($lnk in $links) {
            if ($lnk.HasUnescapedParen) {
                $failCount++
                $msg = "FAIL [SYNTAX] $($rel):$($lnk.Line) -> Unescaped parentheses in Markdown URL: $($lnk.Url)"
                Write-Output "  $msg"
                $failures.Add($msg)
                continue
            }
            $r = Test-LiveUrl -Url $lnk.Url
            if ($r.Status -eq "PASS") {
                $passCount++
                Write-Output "  PASS [HTTP $($r.HttpCode)] $($lnk.Url)"
            } elseif ($r.Status -eq "WARN") {
                $warnCount++
                $msg = "WARN [$($r.Reason)] $($rel):$($lnk.Line) -> $($lnk.Url)"
                Write-Output "  $msg"
                $warnings.Add($msg)
            } else {
                $failCount++
                $msg = "FAIL [$($r.Reason)] $($rel):$($lnk.Line) -> $($lnk.Url)"
                Write-Output "  $msg"
                $failures.Add($msg)
            }
        }
    }
} finally {
    if (Test-Path $tmpBody) { Remove-Item -Force $tmpBody -ErrorAction SilentlyContinue }
}

Write-Output ""
Write-Output "========================================"
Write-Output "Summary: PASS=$passCount WARN=$warnCount FAIL=$failCount"
Write-Output "========================================"

if ($warnings.Count -gt 0) {
    Write-Output ""
    Write-Output "Warnings (WAF/bot-challenged hosts):"
    foreach ($w in $warnings) { Write-Output "  - $w" }
}

if ($failures.Count -gt 0) {
    Write-Output ""
    Write-Output "Failures (must be fixed before commit):"
    foreach ($f in $failures) { Write-Output "  - $f" }
    exit 1
}

exit 0
