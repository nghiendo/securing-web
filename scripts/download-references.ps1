param(
    [string]$DocumentPath = 'document.md',
    [string]$OutputDir = 'references'
)

$ErrorActionPreference = 'Stop'

$RequestHeaders = @{
    'User-Agent' = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36'
    'Accept' = 'application/pdf,text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8'
    'Accept-Language' = 'en-US,en;q=0.9'
}

function Get-ReferenceLines {
    param([string]$Path)

    $content = Get-Content -LiteralPath $Path
    $start = [Array]::IndexOf($content, '## References')
    $end = [Array]::IndexOf($content, '## Acknowledgements')

    if ($start -lt 0 -or $end -lt 0 -or $end -le $start) {
        throw 'Could not locate References section in document.md.'
    }

    return $content[($start + 1)..($end - 1)] | Where-Object { $_ -match '^\d+\.\s' }
}

function Get-TitleFromReference {
    param([string]$Text)

    function Normalize-TitleCandidate {
        param([string]$Value)

        $normalized = $Value.Trim(' ."''*')
        $normalized = [Regex]::Replace($normalized, '\s*https?://\S+$', '')
        $normalized = [Regex]::Replace($normalized, '\s*\([12][0-9]{3}\)$', '')
        return $normalized.Trim(' ."''*')
    }

    if ($Text -match '^[0-9]+\.\s+(.*)$') {
        $body = $Matches[1]
    } else {
        $body = $Text
    }

    $quoted = [Regex]::Match($body, '"([^"]+)"')
    if ($quoted.Success) {
        return Normalize-TitleCandidate -Value $quoted.Groups[1].Value
    }

    $online = [Regex]::Match($body, '^(.*?)\s+\[Online\]', 'IgnoreCase')
    if ($online.Success) {
        return Normalize-TitleCandidate -Value $online.Groups[1].Value
    }

    function Test-AuthorFragment {
        param([string]$Segment)

        $value = $Segment.Trim(' "''`t')
        if (-not $value) {
            return $false
        }

        foreach ($pattern in @(
            '^(and\s+)?[A-Z][A-Za-z''-]+,\s+[A-Z]',
            '^[A-Z]\.,\s*[A-Z][A-Za-z''-]+,\s+[A-Z]',
            '^[A-Z]\.\s+and\s+[A-Z][A-Za-z''-]+,\s+[A-Z]',
            '^et al$'
        )) {
            if ($value -match $pattern) {
                return $true
            }
        }

        return $value -match '^[A-Z](?:[.-][A-Z])*$'
    }

    $parts = $body -split '\.\s+'
    if ($parts.Count -gt 0) {
        $skippingAuthors = $true
        foreach ($part in $parts) {
            $candidate = $part.Trim(' "''`t')
            if (-not $candidate) {
                continue
            }

            if ($skippingAuthors -and (Test-AuthorFragment -Segment $candidate)) {
                continue
            }

            $skippingAuthors = $false
            $candidate = Normalize-TitleCandidate -Value $candidate
            if ($candidate) {
                return $candidate
            }
        }
    }

    return Normalize-TitleCandidate -Value $body.Substring(0, [Math]::Min(100, $body.Length))
}

function Get-Slug {
    param([string]$Value)

    $slug = $Value.ToLowerInvariant()
    $slug = [Regex]::Replace($slug, '[^a-z0-9]+', '-')
    $slug = $slug.Trim('-')
    if (-not $slug) { $slug = 'reference' }
    return $slug.Substring(0, [Math]::Min(48, $slug.Length))
}

function Invoke-JsonRequest {
    param([string]$Url)

    try {
        Start-Sleep -Milliseconds 250
        $response = Invoke-RestMethod -Uri $Url -Headers $RequestHeaders -TimeoutSec 20
        if ($response -is [string]) {
            return $response | ConvertFrom-Json
        }
        return $response
    } catch {
        return $null
    }
}

function Invoke-TextRequest {
    param([string]$Url)

    try {
        Start-Sleep -Milliseconds 250
        return Invoke-WebRequest -Uri $Url -Headers $RequestHeaders -TimeoutSec 15
    } catch {
        return $null
    }
}

function Get-DoiFromReference {
    param([string]$ReferenceText)

    $doiMatch = [Regex]::Match($ReferenceText, '10\.\d{4,9}\/[A-Za-z0-9.\-_;()\/:]+')
    if ($doiMatch.Success) {
        return $doiMatch.Value.TrimEnd('.', ')')
    }

    return $null
}

function Find-CrossrefMatch {
    param([string]$ReferenceText)

    $query = [Uri]::EscapeDataString($ReferenceText)
    $url = "https://api.crossref.org/works?rows=3&query.bibliographic=$query"
    $data = Invoke-JsonRequest -Url $url
    if (-not $data -or -not $data.message -or -not $data.message.items) {
        return $null
    }

    return $data.message.items | Select-Object -First 1
}

function Find-OpenAlexMatch {
    param([string]$Title)

    $query = [Uri]::EscapeDataString($Title)
    $select = 'title,open_access,best_oa_location,primary_location,locations,content_urls'
    $url = "https://api.openalex.org/works?search=$query&per-page=5&select=$select"
    $data = Invoke-JsonRequest -Url $url
    if (-not $data -or -not $data.results) {
        return $null
    }

    return $data.results | Select-Object -First 1
}

function Find-OpenAlexByDoi {
    param([string]$Doi)

    if (-not $Doi) { return $null }

    $encoded = [Uri]::EscapeDataString("https://doi.org/$Doi")
    $select = 'title,open_access,best_oa_location,primary_location,locations,content_urls'
    return Invoke-JsonRequest -Url "https://api.openalex.org/works/$encoded?select=$select"
}

function Get-LinksFromHtml {
    param([string]$Html)

    if (-not $Html) { return @() }

    $results = New-Object System.Collections.Generic.List[string]
    foreach ($pattern in @(
        'citation_pdf_url"\s+content="([^"]+)"',
        'name="dc\.identifier"\s+content="([^"]+\.pdf[^"]*)"',
        'href="([^"]+\.pdf[^"]*)"',
        'href="([^"]+/pdf[^"]*)"'
    )) {
        foreach ($match in [Regex]::Matches($Html, $pattern, 'IgnoreCase')) {
            if ($match.Groups.Count -gt 1) {
                $results.Add($match.Groups[1].Value)
            }
        }
    }

    return $results | Select-Object -Unique
}

function Resolve-AbsoluteUrl {
    param(
        [string]$BaseUrl,
        [string]$Candidate
    )

    try {
        return ([Uri](New-Object System.Uri((New-Object System.Uri($BaseUrl)), $Candidate))).AbsoluteUri
    } catch {
        return $Candidate
    }
}

function Get-CandidateSources {
    param(
        [int]$Number,
        [string]$ReferenceText,
        [string]$Title
    )

    $candidates = New-Object System.Collections.Generic.List[object]
    $urls = [Regex]::Matches($ReferenceText, 'https?://\S+') | ForEach-Object { $_.Value.TrimEnd('.', ')') }
    foreach ($url in $urls) {
        $type = if ($url -match '\.pdf($|\?)') { 'direct-url' } else { 'landing-url' }
        $priority = if ($type -eq 'direct-url') { 10 } else { 60 }
        $candidates.Add([pscustomobject]@{ Url = $url; Type = $type; Note = 'reference-url'; Priority = $priority })
    }

    $doi = Get-DoiFromReference -ReferenceText $ReferenceText
    if (-not $doi) {
        $crossref = Find-CrossrefMatch -ReferenceText $ReferenceText
        if ($crossref -and $crossref.DOI) {
            $doi = $crossref.DOI
            if ($crossref.URL) {
                $candidates.Add([pscustomobject]@{ Url = $crossref.URL; Type = 'landing-url'; Note = 'crossref-url'; Priority = 70 })
            }
        }
    }

    $openAlex = Find-OpenAlexByDoi -Doi $doi
    if (-not $openAlex) {
        $openAlex = Find-OpenAlexMatch -Title $Title
    }

    if ($openAlex) {
        if ($openAlex.content_urls -and $openAlex.content_urls.pdf) {
            $candidates.Add([pscustomobject]@{ Url = $openAlex.content_urls.pdf; Type = 'direct-url'; Note = 'openalex-content-pdf'; Priority = 5 })
        }

        if ($openAlex.open_access -and $openAlex.open_access.oa_url) {
            $type = if ($openAlex.open_access.oa_url -match '\.pdf($|\?)') { 'direct-url' } else { 'landing-url' }
            $priority = if ($type -eq 'direct-url') { 15 } else { 55 }
            $candidates.Add([pscustomobject]@{ Url = $openAlex.open_access.oa_url; Type = $type; Note = 'openalex-oa'; Priority = $priority })
        }

        if ($openAlex.best_oa_location -and $openAlex.best_oa_location.pdf_url) {
            $candidates.Add([pscustomobject]@{ Url = $openAlex.best_oa_location.pdf_url; Type = 'direct-url'; Note = 'openalex-best-oa-pdf'; Priority = 20 })
        }

        if ($openAlex.primary_location) {
            if ($openAlex.primary_location.pdf_url) {
                $candidates.Add([pscustomobject]@{ Url = $openAlex.primary_location.pdf_url; Type = 'direct-url'; Note = 'openalex-pdf'; Priority = 25 })
            }
            if ($openAlex.primary_location.landing_page_url) {
                $candidates.Add([pscustomobject]@{ Url = $openAlex.primary_location.landing_page_url; Type = 'landing-url'; Note = 'openalex-landing'; Priority = 65 })
            }
        }

        foreach ($location in @($openAlex.locations)) {
            if ($location.pdf_url) {
                $priority = if ($location.pdf_url -match 'pmc|ncbi|repository|arxiv|hal\.|techrxiv|zenodo|osf|figshare|handle\.net') { 12 } else { 30 }
                $candidates.Add([pscustomobject]@{ Url = $location.pdf_url; Type = 'direct-url'; Note = 'openalex-location-pdf'; Priority = $priority })
            }
            if ($location.landing_page_url) {
                $priority = if ($location.landing_page_url -match 'pmc|ncbi|repository|arxiv|hal\.|techrxiv|zenodo|osf|figshare|handle\.net') { 50 } else { 75 }
                $candidates.Add([pscustomobject]@{ Url = $location.landing_page_url; Type = 'landing-url'; Note = 'openalex-location-landing'; Priority = $priority })
            }
        }
    }

    if ($doi) {
        $candidates.Add([pscustomobject]@{ Url = "https://doi.org/$doi"; Type = 'landing-url'; Note = 'doi'; Priority = 80 })
    }

    return @(
        $candidates |
            Group-Object Url |
            ForEach-Object { $_.Group | Sort-Object Priority | Select-Object -First 1 } |
            Sort-Object Priority, Note, Url
    )
}

function Test-PdfResponse {
    param([string]$Url)

    try {
        $response = Invoke-WebRequest -Uri $Url -Method Head -MaximumRedirection 5 -Headers $RequestHeaders -TimeoutSec 10
        $contentType = $response.Headers['Content-Type']
        if ($contentType -and $contentType -match 'pdf') {
            return $true
        }
    } catch {}

    return $false
}

function Save-Pdf {
    param(
        [string]$Url,
        [string]$Destination
    )

    try {
        $destinationPath = [System.IO.Path]::GetFullPath($Destination)
        & curl.exe -L --fail --silent --show-error --connect-timeout 15 --max-time 45 --output $destinationPath --user-agent $RequestHeaders['User-Agent'] --header "Accept: $($RequestHeaders['Accept'])" --header "Accept-Language: $($RequestHeaders['Accept-Language'])" $Url | Out-Null
        if ($LASTEXITCODE -ne 0) {
            Remove-Item -LiteralPath $Destination -Force -ErrorAction SilentlyContinue
            return $false
        }

        $bytes = [System.IO.File]::ReadAllBytes((Resolve-Path -LiteralPath $Destination))
        if ($bytes.Length -lt 4) {
            Remove-Item -LiteralPath $Destination -Force -ErrorAction SilentlyContinue
            return $false
        }

        $signature = [System.Text.Encoding]::ASCII.GetString($bytes[0..3])
        if ($signature -ne '%PDF') {
            Remove-Item -LiteralPath $Destination -Force -ErrorAction SilentlyContinue
            return $false
        }

        return $true
    } catch {
        Remove-Item -LiteralPath $Destination -Force -ErrorAction SilentlyContinue
        return $false
    }
}

function Try-DownloadReference {
    param(
        [pscustomobject]$Reference,
        [string]$OutputDir
    )

    $fileBase = '{0:D2}-{1}' -f $Reference.Number, (Get-Slug -Value $Reference.Title)
    $destination = Join-Path $OutputDir ($fileBase + '.pdf')
    $sources = Get-CandidateSources -Number $Reference.Number -ReferenceText $Reference.Text -Title $Reference.Title

    foreach ($source in $sources) {
        if (-not $source.Url) { continue }
        $url = $source.Url

        if ($source.Type -eq 'direct-url' -or (Test-PdfResponse -Url $url)) {
            if (Save-Pdf -Url $url -Destination $destination) {
                return [pscustomobject]@{
                    Number = $Reference.Number
                    Title = $Reference.Title
                    Filename = [System.IO.Path]::GetFileName($destination)
                    Status = if ($source.Note -match 'openalex|doi|crossref') { 'downloaded-preprint' } else { 'downloaded' }
                    SourceType = $source.Note
                    SourceUrl = $url
                }
            }
            continue
        }

        if ($source.Type -eq 'landing-url') {
            $page = Invoke-TextRequest -Url $url
            if (-not $page) { continue }

            foreach ($pdfLink in Get-LinksFromHtml -Html $page.Content) {
                $resolved = Resolve-AbsoluteUrl -BaseUrl $url -Candidate $pdfLink
                if (Save-Pdf -Url $resolved -Destination $destination) {
                    return [pscustomobject]@{
                        Number = $Reference.Number
                        Title = $Reference.Title
                        Filename = [System.IO.Path]::GetFileName($destination)
                        Status = if ($resolved -match 'arxiv|repository|handle|hal\.|researchgate') { 'downloaded-preprint' } else { 'downloaded' }
                        SourceType = 'landing-derived'
                        SourceUrl = $resolved
                    }
                }
            }
        }
    }

    return [pscustomobject]@{
        Number = $Reference.Number
        Title = $Reference.Title
        Filename = ''
        Status = if ($sources.Count -gt 0) { 'no public pdf' } else { 'not found' }
        SourceType = ''
        SourceUrl = ($sources | Select-Object -First 1 -ExpandProperty Url -ErrorAction SilentlyContinue)
    }
}

if (-not (Test-Path -LiteralPath $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
}

$references = foreach ($line in Get-ReferenceLines -Path $DocumentPath) {
    $number = [int]([Regex]::Match($line, '^([0-9]+)').Groups[1].Value)
    [pscustomobject]@{
        Number = $number
        Text = $line
        Title = Get-TitleFromReference -Text $line
    }
}

$results = foreach ($reference in $references) {
    Try-DownloadReference -Reference $reference -OutputDir $OutputDir
}

$jsonPath = Join-Path $OutputDir 'references-summary.json'
$csvPath = Join-Path $OutputDir 'references-summary.csv'
$results | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath $jsonPath -Encoding UTF8
$results | Export-Csv -LiteralPath $csvPath -NoTypeInformation -Encoding UTF8

$downloaded = ($results | Where-Object { $_.Status -like 'downloaded*' }).Count
$total = $results.Count
"Downloaded $downloaded of $total references. Summary: $csvPath"
