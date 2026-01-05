Param(
    [string]$Root = ""
)

if (-not $Root) {
    $Root = (Resolve-Path (Join-Path $PSScriptRoot (Join-Path '..' '..'))).Path
}

# Cross-Reference Completeness Validator
# Checks that tagged items are properly cross-referenced in traceability matrices and related artifacts

Write-Host "Validating cross-references under $Root" -ForegroundColor Cyan

$tagRegex = '\b([A-Z]{2,4})-([0-9]{3,4})\b'
$mdFiles = Get-ChildItem -Path $Root -Filter *.md -Recurse

# Collect all tags by type
$tagsByType = @{}
$tagLocations = @{}

foreach ($file in $mdFiles) {
    $content = Get-Content $file.FullName -Raw
    if (-not $content) { continue }  # Skip empty files
    $tagMatches = [regex]::Matches($content, $tagRegex)
    
    foreach ($m in $tagMatches) {
        $prefix = $m.Groups[1].Value
        $fullTag = "$prefix-$($m.Groups[2].Value)"
        
        if (-not $tagsByType.ContainsKey($prefix)) { $tagsByType[$prefix] = @() }
        if ($tagsByType[$prefix] -notcontains $fullTag) {
            $tagsByType[$prefix] += $fullTag
        }
        
        if (-not $tagLocations.ContainsKey($fullTag)) { $tagLocations[$fullTag] = @() }
        $tagLocations[$fullTag] += $file.FullName
    }
}

# Find traceability matrix files
$traceabilityFiles = $mdFiles | Where-Object { 
    $_.Name -match "Traceability" -or 
    $_.Name -match "Matrix" -or 
    (Get-Content $_.FullName -Raw) -match "traceability|cross-reference"
}

Write-Host "Found traceability files: $($traceabilityFiles.Count)" -ForegroundColor Gray
$traceabilityFiles | ForEach-Object { Write-Host "  - $($_.FullName)" -ForegroundColor Gray }

# Check cross-reference completeness
$missingRefs = @{}
$hasErrors = $false

if ($traceabilityFiles.Count -gt 0) {
    # Collect all tags mentioned in traceability files
    $tracedTags = @()
    foreach ($tracFile in $traceabilityFiles) {
        $traceContent = Get-Content $tracFile.FullName -Raw
        if (-not $traceContent) { continue }  # Skip empty files
        $traceMatches = [regex]::Matches($traceContent, $tagRegex)
        foreach ($m in $traceMatches) {
            $fullTag = "$($m.Groups[1].Value)-$($m.Groups[2].Value)"
            if ($tracedTags -notcontains $fullTag) {
                $tracedTags += $fullTag
            }
        }
    }
    
    # Check for tags that should be in traceability but aren't
    $criticalPrefixes = @('FR', 'UJ', 'CMD', 'DEP', 'NFR')  # Tags that should be traced
    
    foreach ($prefix in $criticalPrefixes) {
        if ($tagsByType.ContainsKey($prefix)) {
            foreach ($tag in $tagsByType[$prefix]) {
                if ($tracedTags -notcontains $tag) {
                    if (-not $missingRefs.ContainsKey($prefix)) { $missingRefs[$prefix] = @() }
                    $missingRefs[$prefix] += $tag
                }
            }
        }
    }
    
    if ($missingRefs.Keys.Count -gt 0) {
        Write-Host "Tags missing from traceability matrices:" -ForegroundColor Red
        foreach ($prefix in $missingRefs.Keys) {
            Write-Host " ${prefix}: $($missingRefs[$prefix] -join ', ')" -ForegroundColor Yellow
        }
        $hasErrors = $true
    } else {
        Write-Host "OK: All critical tags appear in traceability matrices." -ForegroundColor Green
    }
} else {
    Write-Host "WARNING: No traceability matrix files found." -ForegroundColor Yellow
}

# Check for orphaned tags (tags referenced but not defined)
$definedTags = @()
$referencedTags = @()

foreach ($file in $mdFiles) {
    $content = Get-Content $file.FullName -Raw
    if (-not $content) { continue }  # Skip empty files
    $fileName = $file.Name
    
    # Heuristic: if file name suggests it defines a tag type, collect those as definitions
    if ($fileName -match '^02_FunctionalRequirements' -or $fileName -match 'Requirements') {
        $frMatches = [regex]::Matches($content, '\bFR-[0-9]{3,4}\b')
        foreach ($m in $frMatches) { if ($definedTags -notcontains $m.Value) { $definedTags += $m.Value } }
    }
    elseif ($fileName -match '^03_UserJourneys' -or $fileName -match 'Journey') {
        $ujMatches = [regex]::Matches($content, '\bUJ-[0-9]{3,4}\b')
        foreach ($m in $ujMatches) { if ($definedTags -notcontains $m.Value) { $definedTags += $m.Value } }
    }
    elseif ($fileName -match '^08_BackendCommands' -or $fileName -match 'Command') {
        $cmdMatches = [regex]::Matches($content, '\bCMD-[0-9]{3,4}\b')
        foreach ($m in $cmdMatches) { if ($definedTags -notcontains $m.Value) { $definedTags += $m.Value } }
    }
    
    # Collect all tag references (could be improved with more context analysis)
    $allMatches = [regex]::Matches($content, $tagRegex)
    foreach ($m in $allMatches) {
        $tag = "$($m.Groups[1].Value)-$($m.Groups[2].Value)"
        if ($referencedTags -notcontains $tag) { $referencedTags += $tag }
    }
}

# Summary report
Write-Host "`nCross-Reference Summary:" -ForegroundColor Cyan
Write-Host "  Tag types found: $($tagsByType.Keys.Count)" -ForegroundColor Gray
foreach ($type in ($tagsByType.Keys | Sort-Object)) {
    Write-Host "    $type`: $($tagsByType[$type].Count) tags" -ForegroundColor Gray
}

if ($traceabilityFiles.Count -gt 0) {
    Write-Host "  Traced tags: $($tracedTags.Count)" -ForegroundColor Gray
}

if ($hasErrors) {
    Write-Error "Cross-reference validation failed." -ErrorAction Stop
} else {
    Write-Host "Cross-reference validation completed." -ForegroundColor Green
}