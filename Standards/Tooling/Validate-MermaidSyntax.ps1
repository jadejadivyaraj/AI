Param(
    [string]$Root = ""
)

if (-not $Root) {
    $Root = (Resolve-Path (Join-Path $PSScriptRoot (Join-Path '..' '..'))).Path
}
# Scans markdown files for disallowed fenced ```mermaid blocks.
Write-Host "Scanning for fenced mermaid code blocks outside ADO syntax under $Root" -ForegroundColor Cyan
$mdFiles = Get-ChildItem -Path $Root -Filter *.md -Recurse
$violations = @()
foreach ($f in $mdFiles) {
    $content = Get-Content $f.FullName -Raw
    if (-not $content) { continue }  # Skip empty files
    if ($content -match "```mermaid") {
        $violations += $f.FullName
    }
}
if ($violations.Count -gt 0) {
    Write-Host "Disallowed fenced mermaid blocks detected:" -ForegroundColor Red
    $violations | ForEach-Object { Write-Host " - $_" -ForegroundColor Yellow }
    Write-Error "Mermaid syntax violations found. Use ::: mermaid directive blocks." -ErrorAction Stop
} else {
    Write-Host "OK: No fenced mermaid blocks found." -ForegroundColor Green
}
