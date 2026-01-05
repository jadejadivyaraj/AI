Param(
    [string]$Root = ""
)

if (-not $Root) {
    $Root = (Resolve-Path (Join-Path $PSScriptRoot (Join-Path '..' '..'))).Path
}
# Simple relative link validator for markdown files.
Write-Host "Validating relative markdown links under $Root" -ForegroundColor Cyan
$mdFiles = Get-ChildItem -Path $Root -Filter *.md -Recurse | Where-Object {
    $_.FullName -notmatch 'Standards\\Templates' -and $_.Name -notmatch 'NavigationHeaderTemplate\\.md$'
}
$linkPattern = '\]\((\.\./|\./)[^\)]+\)'
$missing = @()
foreach ($file in $mdFiles) {
    $content = Get-Content $file.FullName -Raw
    if (-not $content) { continue }  # Skip empty files
    $linkMatches = [regex]::Matches($content, $linkPattern)
    foreach ($m in $linkMatches) {
        $target = $m.Value.Substring(2, $m.Value.Length - 3) # strip starting '](' and trailing ')'
        $pathPart = $target.Trim(')')
        if ($pathPart -match '^(\.\./|\./)') {
            $resolved = Resolve-Path -Path (Join-Path (Split-Path $file.FullName) $pathPart) -ErrorAction SilentlyContinue
            if (-not $resolved) { $missing += "${pathPart} -> $($file.FullName)" }
        }
    }
}
if ($missing.Count -gt 0) {
    Write-Host "Broken relative links:" -ForegroundColor Red
    $missing | Sort-Object | ForEach-Object { Write-Host " - $_" -ForegroundColor Yellow }
    Write-Error "Link validation failed." -ErrorAction Stop
} else {
    Write-Host "OK: All relative links resolved." -ForegroundColor Green
}
