# Convert-MermaidToADOWikiSyntax.ps1
# Converts Mermaid diagrams from standard Markdown syntax to Azure DevOps Wiki syntax
#
# USAGE:
#   .\Convert-MermaidToADOWikiSyntax.ps1 -Root "path/to/docs" -WhatIf
#   .\Convert-MermaidToADOWikiSyntax.ps1 -Root "path/to/docs"
#
# DESCRIPTION:
#   Converts: ```mermaid ... ``` to ::: mermaid ... :::
#   Preserves: All other code blocks (csharp, sql, xaml, etc.)
#
# REGEX PATTERN:
#   Search:  ```mermaid(\r?\n[\s\S]*?\r?\n)```
#   Replace: :::mermaid$1:::

Param(
    [string]$Root = "",
    [switch]$WhatIf
)

if (-not $Root) {
    $Root = (Resolve-Path (Join-Path $PSScriptRoot (Join-Path '..' '..'))).Path
}

Write-Host "Converting Mermaid diagrams to ADO Wiki syntax under $Root" -ForegroundColor Cyan

$mdFiles = Get-ChildItem -Path $Root -Filter *.md -Recurse

if ($mdFiles.Count -eq 0) {
    Write-Host "No markdown files found" -ForegroundColor Yellow
    exit 0
}

$modifiedFiles = @()
$totalConversions = 0

foreach ($file in $mdFiles) {
    $content = Get-Content $file.FullName -Raw
    
    if (-not $content) { 
        continue
    }
    
    # Build pattern dynamically to avoid PowerShell parsing issues
    $fence = '`' * 3
    $mermaidPattern = $fence + 'mermaid'
    
    if ($content -notmatch $mermaidPattern) {
        continue
    }
    
    $mermaidMatches = [regex]::Matches($content, $mermaidPattern)
    $blockCount = $mermaidMatches.Count
    
    if ($WhatIf) {
        Write-Host "Would convert $blockCount Mermaid blocks in: $($file.FullName)" -ForegroundColor Yellow
        $modifiedFiles += $file.FullName
        $totalConversions += $blockCount
        continue
    }
    
    # Apply conversion: ```mermaid...``` -> :::mermaid...:::
    $searchPattern = $fence + 'mermaid(\r?\n[\s\S]*?\r?\n)' + $fence
    $replacePattern = ':::mermaid$1:::'
    $newContent = $content -replace $searchPattern, $replacePattern
    
    if ($newContent -ne $content) {
        Set-Content -Path $file.FullName -Value $newContent -NoNewline
        Write-Host "Converted $blockCount Mermaid blocks in: $($file.FullName)" -ForegroundColor Green
        $modifiedFiles += $file.FullName
        $totalConversions += $blockCount
    }
}

# Summary
Write-Host ""
Write-Host "=== Conversion Summary ===" -ForegroundColor Cyan

if ($WhatIf) {
    Write-Host "WhatIf Mode: No files were modified" -ForegroundColor Yellow
    Write-Host "Files that would be modified: $($modifiedFiles.Count)" -ForegroundColor Yellow
    Write-Host "Total Mermaid blocks: $totalConversions" -ForegroundColor Yellow
} else {
    if ($modifiedFiles.Count -gt 0) {
        Write-Host "Files modified: $($modifiedFiles.Count)" -ForegroundColor Green
        Write-Host "Total Mermaid blocks converted: $totalConversions" -ForegroundColor Green
        Write-Host ""
        Write-Host "Modified files:" -ForegroundColor Cyan
        $modifiedFiles | ForEach-Object { Write-Host "  - $_" -ForegroundColor Gray }
    } else {
        Write-Host "No files required conversion" -ForegroundColor Green
    }
}

exit 0
