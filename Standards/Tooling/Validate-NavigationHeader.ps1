Param(
    [string]$Root = "",
    [string]$TemplatePath = ""
)

if (-not $Root) {
    $Root = (Resolve-Path (Join-Path $PSScriptRoot (Join-Path '..' '..'))).Path
}

if (-not $TemplatePath) {
    $TemplatePath = Join-Path $PSScriptRoot (Join-Path '..' (Join-Path 'Templates' 'NavigationHeaderTemplate.md'))
}
# Validates that numbered artifact markdown files start with required navigation header markers.
Write-Host "Validating navigation headers under $Root" -ForegroundColor Cyan
if (-not (Test-Path $TemplatePath)) { throw "Template not found: $TemplatePath" }
$expectedFirstLine = '# [Document Title]'
$numberedPattern = '^[0-9]{2}_.+\.md$'
$files = Get-ChildItem -Path $Root -Recurse -File | Where-Object { $_.Name -match $numberedPattern }
$missing = @()
foreach ($file in $files) {
    $lines = Get-Content $file.FullName -TotalCount 5
    if ($lines -notcontains $expectedFirstLine) {
        $missing += $file.FullName
    }
}
if ($missing.Count -gt 0) {
    Write-Host "Files missing standardized navigation header:" -ForegroundColor Red
    $missing | ForEach-Object { Write-Host " - $_" -ForegroundColor Yellow }
    Write-Error "Navigation header validation failed." -ErrorAction Stop
} else {
    Write-Host "OK: All numbered artifacts contain navigation header placeholder." -ForegroundColor Green
}
