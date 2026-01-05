#!/usr/bin/env pwsh
Param(
    [string]$Root = "",
    [switch]$FailFast = $false,
    [switch]$Verbose = $false
)

if (-not $Root) {
    $Root = (Resolve-Path (Join-Path $PSScriptRoot (Join-Path '..' '..'))).Path
}

# Aggregate Documentation Standards Validation Runner
# Runs all validation scripts and provides consolidated reporting

$ErrorActionPreference = "Continue"
$toolingDir = $PSScriptRoot
$results = @()

function Invoke-Validator {
    param(
        [string]$Name,
        [string]$Script,
        [hashtable]$Parameters = @{}
    )
    
    Write-Host "`n=== $Name ===" -ForegroundColor Cyan
    $startTime = Get-Date
    
    try {
        $paramString = ($Parameters.GetEnumerator() | ForEach-Object { "-$($_.Key) `"$($_.Value)`"" }) -join " "
        $cmd = "& `"$Script`" -Root `"$Root`" $paramString"
        if ($Verbose) { Write-Host "Executing: $cmd" -ForegroundColor Gray }
        
        Invoke-Expression $cmd
        $success = $true
        $errorMessage = $null
    }
    catch {
        $success = $false
        $errorMessage = $_.Exception.Message
        Write-Host "FAILED: $errorMessage" -ForegroundColor Red
    }
    
    $duration = (Get-Date) - $startTime
    $results += [PSCustomObject]@{
        Name = $Name
        Success = $success
        Duration = $duration
        Error = $errorMessage
    }
    
    if ($FailFast -and -not $success) {
        Write-Host "`nFail-fast enabled. Stopping validation." -ForegroundColor Red
        return $false
    }
    
    return $success
}

Write-Host "Documentation Standards Validation Suite" -ForegroundColor Green
Write-Host "Root: $Root" -ForegroundColor Gray
Write-Host "Time: $(Get-Date)" -ForegroundColor Gray

# Run all validation checks
$checks = @(
    @{ Name = "Mermaid Syntax"; Script = "$toolingDir\Validate-MermaidSyntax.ps1" },
    @{ Name = "Navigation Headers"; Script = "$toolingDir\Validate-NavigationHeader.ps1" },
    @{ Name = "Tag Patterns & Sequencing"; Script = "$toolingDir\Validate-Tags.ps1"; Parameters = @{ FailOnUnknown = $true; CheckSequential = $true } },
    @{ Name = "Relative Links"; Script = "$toolingDir\Validate-Links.ps1" },
    @{ Name = "Cross-References"; Script = "$toolingDir\Validate-CrossReferences.ps1" }
)

$allSuccess = $true
foreach ($check in $checks) {
    if (-not (Test-Path $check.Script)) {
        Write-Host "`nSKIPPED: $($check.Name) - Script not found: $($check.Script)" -ForegroundColor Yellow
        continue
    }
    
    $parameters = if ($check.Parameters) { $check.Parameters } else { @{} }
    $success = Invoke-Validator -Name $check.Name -Script $check.Script -Parameters $parameters
    $allSuccess = $allSuccess -and $success
    
    if ($FailFast -and -not $success) { break }
}

# Summary report
Write-Host "`n=== VALIDATION SUMMARY ===" -ForegroundColor Magenta
$results | ForEach-Object {
    $status = if ($_.Success) { "PASS" } else { "FAIL" }
    $color = if ($_.Success) { "Green" } else { "Red" }
    Write-Host "$status`: $($_.Name) ($($_.Duration.TotalMilliseconds.ToString('F0'))ms)" -ForegroundColor $color
    if ($_.Error) { Write-Host "  Error: $($_.Error)" -ForegroundColor Yellow }
}

$passCount = ($results | Where-Object Success).Count
$totalCount = $results.Count
Write-Host "`nResults: $passCount/$totalCount checks passed" -ForegroundColor $(if ($allSuccess) { "Green" } else { "Red" })

if (-not $allSuccess) {
    Write-Host "Documentation standards validation FAILED." -ForegroundColor Red
    exit 1
} else {
    Write-Host "All documentation standards validation checks PASSED." -ForegroundColor Green
    exit 0
}