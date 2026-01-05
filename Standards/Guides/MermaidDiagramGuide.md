# Mermaid Diagrams - Azure DevOps Wiki Format

Status: Active
Version: 1.1.0
Last Reviewed: 2025-09-23
Owner: Divyarajsinh Jadeja

## Issue
Mermaid diagrams in our documentation may not render correctly in Azure DevOps Wiki pages when using standard fenced code block syntax.

## Standard
Use the Azure DevOps specific directive block syntax exclusively for all Mermaid diagrams:
```markdown
::: mermaid
graph TD
    A[Start] --> B{Decision}
    B -->|Yes| C[Action]
    B -->|No| D[Another Action]
:::
```
No alternative fenced ```mermaid blocks should appear in committed documentation.

## Benefits
1. Clean presentation without duplicated code blocks
2. Consistent rendering across all wiki pages
3. Simplified maintenance and automated validation

## Conversion Script (PowerShell)
```powershell
$root = "repositoryRoot\docs"
$files = Get-ChildItem -Path $root -Filter "*.md" -Recurse
foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    $pattern = '```mermaid\r?\n([\s\S]*?)```'
    $newContent = [System.Text.RegularExpressions.Regex]::Replace($content, $pattern, '::: mermaid`n$1:::')
    if ($content -ne $newContent) {
        Set-Content $file.FullName $newContent
        Write-Host "Updated $($file.FullName)"
    }
}
```

## Planned Automation
- Add CI job to fail build if any ```mermaid fenced blocks are detected.
- Optional pre-commit hook using the same regex replacement.

## Example
Before:
```markdown
::: mermaid`ngraph TD; A-->B
:::
```
After:
```markdown
::: mermaid
graph TD; A-->B
:::
```

## References
- Azure DevOps Wiki Markdown Syntax
- Mermaid Official Documentation

