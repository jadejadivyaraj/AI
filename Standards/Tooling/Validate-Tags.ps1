Param(
    [string]$Root = "",
    [switch]$FailOnUnknown = $false,
    [switch]$CheckSequential = $false
)

if (-not $Root) {
    $Root = (Resolve-Path (Join-Path $PSScriptRoot (Join-Path '..' '..'))).Path
}

# Scans for tag identifiers and reports unknown patterns.
$validPrefixes = 'FR','UJ','CMD','DEP','ADR','NFR','RISK','SPEC'
$tagRegex = '\b([A-Z]{2,4})-([0-9]{3,4})\b'
Write-Host "Validating tag patterns under $Root" -ForegroundColor Cyan
$mdFiles = Get-ChildItem -Path $Root -Filter *.md -Recurse
$unknown = @{}
$allTags = @{}
$duplicates = @{}

foreach ($file in $mdFiles) {
    $content = Get-Content $file.FullName -Raw
    if (-not $content) { continue }  # Skip empty files
    
    $tagMatches = [regex]::Matches($content, $tagRegex)
    foreach ($m in $tagMatches) {
        $prefix = $m.Groups[1].Value
        $number = [int]$m.Groups[2].Value
        $fullTag = "$prefix-$($m.Groups[2].Value)"
        
        # Track unknown prefixes
        if ($validPrefixes -notcontains $prefix) {
            if (-not $unknown.ContainsKey($prefix)) { $unknown[$prefix] = @() }
            $unknown[$prefix] += $file.FullName
        }
        
        # Track all tags for sequential/duplicate checking
        if ($CheckSequential) {
            if (-not $allTags.ContainsKey($prefix)) { $allTags[$prefix] = @() }
            $allTags[$prefix] += $number
            
            # Check for duplicates
            if ($duplicates.ContainsKey($fullTag)) {
                $duplicates[$fullTag] += $file.FullName
            } else {
                $duplicates[$fullTag] = @($file.FullName)
            }
        }
    }
}

$hasErrors = $false

# Check unknown prefixes
if ($unknown.Keys.Count -gt 0) {
    Write-Host "Unknown tag prefixes detected:" -ForegroundColor Yellow
    foreach ($k in $unknown.Keys) {
        Write-Host " ${k} -> $(@($unknown[$k]) | Select-Object -Unique | Measure-Object | Select-Object -ExpandProperty Count) file(s)" -ForegroundColor Yellow
    }
    if ($FailOnUnknown) {
        $hasErrors = $true
    }
} else {
    Write-Host "OK: All tags use approved prefixes." -ForegroundColor Green
}

# Check sequential numbering and duplicates if requested
if ($CheckSequential) {
    # Check for duplicate tags
    $actualDuplicates = $duplicates.GetEnumerator() | Where-Object { $_.Value.Count -gt 1 }
    if ($actualDuplicates) {
        Write-Host "Duplicate tags detected:" -ForegroundColor Red
        foreach ($dup in $actualDuplicates) {
            $fileList = $dup.Value
            if ($fileList.Count -gt 3) {
                $displayFiles = ($fileList[0..2] -join ', ') + ", ... and $($fileList.Count - 3) more files"
            } else {
                $displayFiles = $fileList -join ', '
            }
            Write-Host " $($dup.Key) appears in: $displayFiles" -ForegroundColor Yellow
        }
        $hasErrors = $true
    }
    
    # Check sequential numbering within each prefix
    foreach ($prefix in ($allTags.Keys | Where-Object { $validPrefixes -contains $_ })) {
        $numbers = $allTags[$prefix] | Sort-Object -Unique
        $gaps = @()
        
        if ($numbers.Count -gt 0) {
            $min = $numbers[0]
            $max = $numbers[-1]
            
            for ($i = $min; $i -le $max; $i++) {
                if ($numbers -notcontains $i) {
                    $gaps += $i
                }
            }
            
            if ($gaps.Count -gt 0) {
                Write-Host "Sequential gaps in $prefix tags: $($gaps -join ', ')" -ForegroundColor Yellow
                # Note: gaps might be intentional, so don't fail by default
            }
        }
    }
    
    if (-not $actualDuplicates) {
        Write-Host "OK: No duplicate tags found." -ForegroundColor Green
    }
}

if ($hasErrors) {
    Write-Error "Tag validation failed." -ErrorAction Stop
}