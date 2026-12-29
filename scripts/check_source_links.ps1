<#
.SYNOPSIS
    Fast, parallel live HTTP verification of source URLs across mod research and bibliography docs.
.DESCRIPTION
    Scans Markdown links across docs/research/*/*.md, docs/SOURCES.md, docs/ASSET_GAPS.md,
    and docs/WEAPON_SOURCES.md (or custom -Path / -ChangedOnly targets), checks for broken
    Markdown URL syntax (unescaped parentheses), deduplicates unique URLs, and performs
    parallel live HTTP verification via curl.exe using a PowerShell 5.1 RunspacePool.
#>

[CmdletBinding()]
param(
    [string[]]$Path = @(),
    [switch]$ChangedOnly,
    [int]$TimeoutSeconds = 20,
    [int]$MaxParallel = 8,
    [switch]$FailOnWaf,
    [int]$CacheTtlMinutes = 30,
    [switch]$NoCache
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot

# 1. Resolve target Markdown files
$targetFiles = New-Object System.Collections.Generic.List[System.IO.FileInfo]
$seenPaths = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)

function Add-TargetPath {
    param([string]$InputPath)
    $resolved = if ([System.IO.Path]::IsPathRooted($InputPath)) { $InputPath } else { Join-Path $repoRoot $InputPath }
    if (-not (Test-Path $resolved)) { return }
    $item = Get-Item $resolved
    if ($item.PSIsContainer) {
        foreach ($f in (Get-ChildItem -Path $item.FullName -Recurse -Filter "*.md" -File | Sort-Object FullName)) {
            if ($seenPaths.Add($f.FullName)) { $targetFiles.Add($f) }
        }
    } elseif ($item.Extension -ieq ".md") {
        if ($seenPaths.Add($item.FullName)) { $targetFiles.Add($item) }
    }
}

if ($ChangedOnly) {
    $gitOut = & git -C $repoRoot status --porcelain 2>&1
    foreach ($gl in $gitOut) {
        $s = [string]$gl
        if ($s.Length -lt 4) { continue }
        $relPath = $s.Substring(3).Trim().Trim('"')
        if ($relPath -match ' -> (.+)$') { $relPath = $Matches[1].Trim().Trim('"') }
        if ($relPath -match '(?i)\.md$') {
            Add-TargetPath -InputPath $relPath
        }
    }
    if ($targetFiles.Count -eq 0) {
        Write-Output "No modified or untracked Markdown files found via -ChangedOnly."
        exit 0
    }
} elseif ($Path.Count -gt 0) {
    foreach ($p in $Path) { Add-TargetPath -InputPath $p }
} else {
    Add-TargetPath -InputPath "docs\research"
    Add-TargetPath -InputPath "docs\SOURCES.md"
    Add-TargetPath -InputPath "docs\ASSET_GAPS.md"
    Add-TargetPath -InputPath "docs\WEAPON_SOURCES.md"
    Add-TargetPath -InputPath "docs\GAME_BUGS.md"
}

if ($targetFiles.Count -eq 0) {
    Write-Output "FAIL: No target Markdown files found to check."
    exit 1
}

# 2. Extract all Markdown HTTP(S) links across target files
function Extract-SourceLinks {
    param([string]$FilePath)
    $results = New-Object System.Collections.Generic.List[object]
    $lines = Get-Content -Path $FilePath -Encoding UTF8
    $lineNum = 0
    $inFence = $false
    foreach ($line in $lines) {
        $lineNum++
        if ($line -match '^\s*```') {
            $inFence = -not $inFence
            continue
        }
        if ($inFence) { continue }
        if ($line -match '^!\[Verification Status:') { continue }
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
                        File              = $FilePath
                        Line              = $lineNum
                        Url               = $url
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

$linksByFile = New-Object System.Collections.Specialized.OrderedDictionary
$uniqueUrls = New-Object System.Collections.Generic.HashSet[string]
$totalOccurrences = 0

foreach ($file in ($targetFiles | Sort-Object FullName)) {
    $rel = $file.FullName.Substring($repoRoot.Length + 1)
    $links = Extract-SourceLinks -FilePath $file.FullName
    $linksByFile[$rel] = $links
    foreach ($lnk in $links) {
        $totalOccurrences++
        if (-not $lnk.HasUnescapedParen) {
            [void]$uniqueUrls.Add($lnk.Url)
        }
    }
}

Write-Output ("Scanning {0} Markdown file(s): {1} link occurrence(s), {2} unique URL(s) (MaxParallel={3})..." -f $targetFiles.Count, $totalOccurrences, $uniqueUrls.Count, $MaxParallel)

# 3. Worker scriptblock for checking one URL via curl.exe
$workerScript = {
    param(
        [string]$Url,
        [int]$TimeoutSeconds,
        [bool]$FailOnWaf
    )
    $ErrorActionPreference = "Continue"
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

    $tmpBody = Join-Path $env:TEMP ("check_links_" + [guid]::NewGuid().ToString("N") + ".tmp")
    $isBinaryExt = ($Url -match '(?i)\.(pdf|doc|docx|zip)(\?|$)')
    $httpCode = 0
    $finalUrl = $Url
    $contentType = ""
    $curlErr = ""
    $bodySnippet = ""

    try {
        if ($isBinaryExt) {
            $meta = & curl.exe -sSLI -A $userAgent -m $TimeoutSeconds -w "`n__META__|%{http_code}|%{url_effective}|%{content_type}" "$Url" 2>&1
            $metaStr = ($meta | Out-String)
            if ($metaStr -match '__META__\|(\d+)\|([^\|]*)\|([^\r\n]*)') {
                $httpCode = [int]$matches[1]
                $finalUrl = $matches[2].Trim()
                $contentType = $matches[3].Trim()
                if ($metaStr -match 'curl:\s*\(\d+\)[^\r\n]+') { $curlErr = $matches[0].Trim() }
            } else {
                $curlErr = ($metaStr -replace '\s+', ' ').Trim()
            }
            if ($httpCode -in @(0, 400, 403, 404, 405, 429, 500, 501, 502, 503, 504)) {
                for ($attempt = 1; $attempt -le 2; $attempt++) {
                    $curlErr = ""
                    $meta = & curl.exe -sSL -r 0-65535 -A $userAgent -m $TimeoutSeconds -o $tmpBody -w "`n__META__|%{http_code}|%{url_effective}|%{content_type}" "$Url" 2>&1
                    $metaStr = ($meta | Out-String)
                    if ($metaStr -match '__META__\|(\d+)\|([^\|]*)\|([^\r\n]*)') {
                        $httpCode = [int]$matches[1]
                        $finalUrl = $matches[2].Trim()
                        $contentType = $matches[3].Trim()
                        if ($metaStr -match 'curl:\s*\(\d+\)[^\r\n]+') { $curlErr = $matches[0].Trim() }
                    } else {
                        $httpCode = 0
                        $curlErr = ($metaStr -replace '\s+', ' ').Trim()
                    }
                    if ($httpCode -notin @(0, 400, 429, 500, 502, 503, 504)) { break }
                    if ($attempt -lt 2) { Start-Sleep -Milliseconds 1200 }
                }
            }
        } else {
            for ($attempt = 1; $attempt -le 2; $attempt++) {
                $curlErr = ""
                $meta = & curl.exe -sSL -A $userAgent -m $TimeoutSeconds -o $tmpBody -w "`n__META__|%{http_code}|%{url_effective}|%{content_type}" "$Url" 2>&1
                $metaStr = ($meta | Out-String)
                if ($metaStr -match '__META__\|(\d+)\|([^\|]*)\|([^\r\n]*)') {
                    $httpCode = [int]$matches[1]
                    $finalUrl = $matches[2].Trim()
                    $contentType = $matches[3].Trim()
                    if ($metaStr -match 'curl:\s*\(\d+\)[^\r\n]+') { $curlErr = $matches[0].Trim() }
                } else {
                    $httpCode = 0
                    $curlErr = ($metaStr -replace '\s+', ' ').Trim()
                }
                if ($httpCode -notin @(0, 400, 429, 500, 502, 503, 504)) { break }
                if ($attempt -lt 2) { Start-Sleep -Milliseconds 1200 }
            }
        }

        if (Test-Path $tmpBody) {
            try {
                $fs = [System.IO.File]::OpenRead($tmpBody)
                $bufSize = [Math]::Min(65536, [int]$fs.Length)
                $buf = New-Object byte[] $bufSize
                $read = $fs.Read($buf, 0, $bufSize)
                $fs.Close()
                if ($read -gt 0) { $bodySnippet = [System.Text.Encoding]::UTF8.GetString($buf, 0, $read) }
            } catch {
                $bodySnippet = ""
            }
        }
    } finally {
        if (Test-Path $tmpBody) { Remove-Item -Force $tmpBody -ErrorAction SilentlyContinue }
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
        foreach ($pat in $wafPatterns) { if ($bodySnippet -match $pat) { $isWaf = $true; break } }
        $isSoft404 = $false
        foreach ($pat in $softErrorPatterns) { if ($bodySnippet -match $pat) { $isSoft404 = $true; break } }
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

    return [PSCustomObject]@{
        Url         = $Url
        Status      = $status
        HttpCode    = $httpCode
        Reason      = $reason
        FinalUrl    = $finalUrl
        ContentType = $contentType
        Title       = $title
    }
}

# 4. Run deduplicated URL checks (reusing fresh PASS/WARN hits from tmp/link_cache.json when enabled)
$urlResults = @{}
$urlList = @($uniqueUrls | Sort-Object)
$cachePath = Join-Path $repoRoot "tmp\link_cache.json"
$cacheStore = @{}
$nowUtc = [DateTime]::UtcNow
$useCache = (-not $NoCache -and $CacheTtlMinutes -gt 0)

if ($useCache -and (Test-Path $cachePath)) {
    try {
        $rawCache = Get-Content -Path $cachePath -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($null -ne $rawCache) {
            foreach ($prop in $rawCache.PSObject.Properties) {
                $entry = $prop.Value
                if ($null -eq $entry -or [string]::IsNullOrWhiteSpace($entry.CheckedUtc)) { continue }
                $ts = [DateTime]::MinValue
                if ([DateTime]::TryParse($entry.CheckedUtc, [System.Globalization.CultureInfo]::InvariantCulture, [System.Globalization.DateTimeStyles]::RoundtripKind, [ref]$ts)) {
                    $ageMin = ($nowUtc - $ts.ToUniversalTime()).TotalMinutes
                    if ($ageMin -le ($CacheTtlMinutes * 2)) {
                        $cacheStore[$prop.Name] = $entry
                    }
                    if ($ageMin -le $CacheTtlMinutes -and $uniqueUrls.Contains($prop.Name)) {
                        $st = [string]$entry.Status
                        if ($st -eq "PASS" -or ($st -eq "WARN" -and -not $FailOnWaf)) {
                            $urlResults[$prop.Name] = [PSCustomObject]@{
                                Url         = $prop.Name
                                Status      = $st
                                HttpCode    = [int]$entry.HttpCode
                                Reason      = ("{0} [cached {1}m]" -f $entry.Reason, [Math]::Round($ageMin, 1))
                                FinalUrl    = [string]$entry.FinalUrl
                                ContentType = [string]$entry.ContentType
                                Title       = [string]$entry.Title
                            }
                        }
                    }
                }
            }
        }
    } catch {
        $cacheStore = @{}
    }
}

$liveUrlList = @($urlList | Where-Object { -not $urlResults.ContainsKey($_) })
$cachedCount = $urlList.Count - $liveUrlList.Count
if ($cachedCount -gt 0) {
    Write-Output ("Session cache hit: {0} cached URL(s) (TTL={1}m), {2} live request(s) remaining..." -f $cachedCount, $CacheTtlMinutes, $liveUrlList.Count)
}

if ($liveUrlList.Count -gt 0) {
    if ($MaxParallel -le 1 -or $liveUrlList.Count -le 1) {
        foreach ($u in $liveUrlList) {
            $urlResults[$u] = & $workerScript -Url $u -TimeoutSeconds $TimeoutSeconds -FailOnWaf ([bool]$FailOnWaf)
        }
    } else {
        $pool = [RunspaceFactory]::CreateRunspacePool(1, $MaxParallel)
        $pool.Open()
        $jobs = New-Object System.Collections.Generic.List[object]
        try {
            foreach ($u in $liveUrlList) {
                $ps = [PowerShell]::Create()
                $ps.RunspacePool = $pool
                [void]$ps.AddScript($workerScript).AddArgument($u).AddArgument($TimeoutSeconds).AddArgument([bool]$FailOnWaf)
                $handle = $ps.BeginInvoke()
                $jobs.Add([PSCustomObject]@{ Url = $u; PS = $ps; Handle = $handle })
            }
            foreach ($job in $jobs) {
                try {
                    $out = $job.PS.EndInvoke($job.Handle)
                    if ($out -and $out.Count -gt 0) {
                        $urlResults[$job.Url] = $out[0]
                    } else {
                        $urlResults[$job.Url] = [PSCustomObject]@{ Url = $job.Url; Status = "FAIL"; HttpCode = 0; Reason = "Worker returned no result" }
                    }
                } finally {
                    $job.PS.Dispose()
                }
            }
        } finally {
            $pool.Close()
            $pool.Dispose()
        }
    }

    # Update session cache with fresh PASS/WARN results only (never cache FAIL)
    if ($useCache) {
        $stamp = [DateTime]::UtcNow.ToString("o")
        foreach ($u in $liveUrlList) {
            $res = $urlResults[$u]
            if ($null -ne $res -and ($res.Status -eq "PASS" -or $res.Status -eq "WARN")) {
                $cacheStore[$u] = [PSCustomObject]@{
                    Status      = $res.Status
                    HttpCode    = $res.HttpCode
                    Reason      = $res.Reason
                    FinalUrl    = $res.FinalUrl
                    ContentType = $res.ContentType
                    Title       = $res.Title
                    CheckedUtc  = $stamp
                }
            } elseif ($cacheStore.ContainsKey($u)) {
                $cacheStore.Remove($u)
            }
        }
        try {
            $cacheDir = Split-Path -Parent $cachePath
            if (-not (Test-Path $cacheDir)) { New-Item -ItemType Directory -Path $cacheDir -Force | Out-Null }
            $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
            [System.IO.File]::WriteAllText($cachePath, ($cacheStore | ConvertTo-Json -Depth 4), $utf8NoBom)
        } catch {
            # Non-fatal if cache write fails
        }
    }
}

# 5. Report results per file
$passCount = 0
$warnCount = 0
$failCount = 0
$failures = New-Object System.Collections.Generic.List[string]
$warnings = New-Object System.Collections.Generic.List[string]

foreach ($rel in $linksByFile.Keys) {
    $links = $linksByFile[$rel]
    $filePass = 0
    $fileWarn = 0
    $fileFail = 0
    foreach ($lnk in $links) {
        if ($lnk.HasUnescapedParen) {
            $failCount++; $fileFail++
            $failures.Add("FAIL [SYNTAX] $($rel):$($lnk.Line) -> Unescaped parentheses in Markdown URL: $($lnk.Url)")
            continue
        }
        $r = $urlResults[$lnk.Url]
        if ($r.Status -eq "PASS") {
            $passCount++; $filePass++
        } elseif ($r.Status -eq "WARN") {
            $warnCount++; $fileWarn++
            $warnings.Add("WARN [$($r.Reason)] $($rel):$($lnk.Line) -> $($lnk.Url)")
        } else {
            $failCount++; $fileFail++
            $failures.Add("FAIL [$($r.Reason)] $($rel):$($lnk.Line) -> $($lnk.Url)")
        }
    }
    Write-Output ("  {0,-42} links={1,-3} PASS={2,-3} WARN={3,-2} FAIL={4}" -f $rel, $links.Count, $filePass, $fileWarn, $fileFail)
}

Write-Output ""
Write-Output "========================================"
Write-Output ("Summary: Files={0} UniqueURLs={1} (Cached={2}, Live={3}) Links={4} PASS={5} WARN={6} FAIL={7}" -f $targetFiles.Count, $urlList.Count, $cachedCount, $liveUrlList.Count, $totalOccurrences, $passCount, $warnCount, $failCount)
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
