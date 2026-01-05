# Documentation Tooling

![Status: Active](https://img.shields.io/badge/Status-Active-brightgreen)

**Purpose:** Automated validation and quality assurance tools for documentation.

**Last Updated:** October 21, 2025

---

## 🛠️ Available Tools

### [Validate-All.ps1](Validate-All.ps1)
**Purpose:** Master script that runs all validation checks.

**When to use:**
- Before committing documentation changes
- As part of CI/CD pipeline
- During documentation reviews
- For comprehensive quality checks

**What it validates:**
- Runs all individual validation scripts
- Provides consolidated report
- Returns exit code for automation

**Usage:**
```powershell
.\Validate-All.ps1
```

**Status:** ✅ Active

---

### [Validate-CrossReferences.ps1](Validate-CrossReferences.ps1)
**Purpose:** Validates cross-references between documents.

**When to use:**
- After adding new documents
- After restructuring documentation
- When updating links
- Before releases

**What it validates:**
- Internal document links
- Reference integrity
- Broken cross-references
- Orphaned documents

**Usage:**
```powershell
.\Validate-CrossReferences.ps1 -Path "path/to/docs"
```

**Status:** ✅ Active

---

### [Validate-Links.ps1](Validate-Links.ps1)
**Purpose:** Validates all hyperlinks in documentation.

**When to use:**
- Before publishing documentation
- During periodic maintenance
- After updating external references
- As part of CI/CD

**What it validates:**
- External URL availability (HTTP status codes)
- Internal file links
- Anchor links
- Image references

**Usage:**
```powershell
.\Validate-Links.ps1 -Path "path/to/docs" [-CheckExternal]
```

**Options:**
- `-CheckExternal`: Also validate external URLs (may be slow)

**Status:** ✅ Active

---

### [Validate-MermaidSyntax.ps1](Validate-MermaidSyntax.ps1)
**Purpose:** Validates Mermaid diagram syntax and Azure DevOps Wiki compatibility.

**When to use:**
- After creating or editing diagrams
- Before publishing to Azure DevOps Wiki
- During documentation reviews

**What it validates:**
- Mermaid syntax correctness
- Azure DevOps Wiki format (`::: mermaid` blocks)
- Detects disallowed fenced code blocks (````mermaid```)
- Common syntax errors
- Diagram type compatibility

**Usage:**
```powershell
.\Validate-MermaidSyntax.ps1 -Path "path/to/docs"
```

**Status:** ✅ Active

---

### [Convert-MermaidToADOWikiSyntax.ps1](Convert-MermaidToADOWikiSyntax.ps1)
**Purpose:** Converts Mermaid diagrams from standard Markdown syntax to Azure DevOps Wiki syntax.

**When to use:**
- Converting existing documentation for ADO Wiki
- After importing documentation from external sources
- Before initial ADO Wiki deployment
- When migrating from standard Markdown to ADO Wiki

**What it does:**
- Converts ````mermaid / ```` blocks to `::: mermaid` / `:::`
- Preserves all other code blocks (csharp, sql, xaml, etc.)
- Uses targeted regex to avoid corrupting non-Mermaid content
- Provides detailed conversion report

**Usage:**
```powershell
# Preview changes without modifying files
.\Convert-MermaidToADOWikiSyntax.ps1 -WhatIf

# Convert all Mermaid blocks in docs directory
.\Convert-MermaidToADOWikiSyntax.ps1

# Convert specific directory
.\Convert-MermaidToADOWikiSyntax.ps1 -Root "path/to/docs"
```

**Technical Details:**
- Uses regex pattern: ````mermaid(\r?\n[\s\S]*?\r?\n)```
- Replaces with: `::: mermaid$1:::`
- Non-greedy matching ensures complete block capture
- Preserves newlines and formatting

**Status:** ✅ Active

---

### [Validate-NavigationHeader.ps1](Validate-NavigationHeader.ps1)
**Purpose:** Validates navigation headers in documentation files.

**When to use:**
- After creating new documents
- After restructuring documentation
- During template compliance checks

**What it validates:**
- Presence of navigation headers
- Header format consistency
- Breadcrumb accuracy
- Navigation link validity

**Usage:**
```powershell
.\Validate-NavigationHeader.ps1 -Path "path/to/docs"
```

**Status:** ✅ Active

---

### [Validate-Tags.ps1](Validate-Tags.ps1)
**Purpose:** Validates metadata tags and status badges.

**When to use:**
- Before committing new documentation
- During documentation reviews
- For metadata compliance checks

**What it validates:**
- Status badge presence and format
- Required metadata fields
- Tag consistency
- Version information

**Usage:**
```powershell
.\Validate-Tags.ps1 -Path "path/to/docs"
```

**Status:** ✅ Active

---

## 🎯 Validation Categories

### Link & Reference Validation
- **Validate-Links.ps1** - Hyperlink validation
- **Validate-CrossReferences.ps1** - Internal reference validation

### Diagram Validation & Conversion
- **Validate-MermaidSyntax.ps1** - Mermaid diagram syntax checking
- **Convert-MermaidToADOWikiSyntax.ps1** - Convert Mermaid to ADO Wiki format

### Structure Validation
- **Validate-NavigationHeader.ps1** - Navigation header validation
- **Validate-Tags.ps1** - Metadata and tag validation

### Comprehensive Validation
- **Validate-All.ps1** - All validations combined

---

## 🔍 How to Use Validation Tools

### Before Committing Changes
```powershell
# Navigate to the Tooling directory
cd docs/Standards/Tooling

# Run comprehensive validation
.\Validate-All.ps1

# Review any errors or warnings
# Fix issues before committing
```

### For Specific Validation
```powershell
# Validate only Mermaid diagrams
.\Validate-MermaidSyntax.ps1 -Path "..\..\Architecture"

# Validate only links in a specific area
.\Validate-Links.ps1 -Path "..\..\Assessments"

# Validate cross-references
.\Validate-CrossReferences.ps1 -Path "..\..\"
```

### In CI/CD Pipeline
```yaml
# Example Azure DevOps pipeline step
- task: PowerShell@2
  displayName: 'Validate Documentation'
  inputs:
    filePath: 'docs/Standards/Tooling/Validate-All.ps1'
    failOnStderr: true
```

---

## 📊 Validation Script Features

### Common Features
All validation scripts provide:
- **Color-coded output:** Errors (red), warnings (yellow), success (green)
- **Exit codes:** Non-zero on failure for automation
- **Detailed reporting:** What passed, what failed, and where
- **File/line references:** Precise location of issues

### Output Format
```
Validating: [Validation Type]
✅ Check passed: [Description]
⚠️  Warning: [Description]
❌ Error: [Description] at [File]:[Line]

Summary:
Total Checks: X
Passed: Y
Warnings: W
Errors: Z
```

---

## 🔄 Tool Maintenance

### Adding New Validation Rules
1. Identify validation need
2. Choose appropriate script or create new one
3. Implement validation logic
4. Test thoroughly
5. Update documentation
6. Add to Validate-All.ps1 if applicable

### Updating Existing Tools
1. Document enhancement need
2. Implement changes
3. Test with existing documentation
4. Update version and changelog
5. Communicate changes to team

---

## 💡 Creating New Validation Tools

### When to Create New Tools
- Recurring documentation quality issues
- New template or convention requirements
- Automation opportunities identified
- Manual checks are time-consuming

### Tool Creation Guidelines

**Script Template:**
```powershell
<#
.SYNOPSIS
    [Brief description]

.DESCRIPTION
    [Detailed description]

.PARAMETER Path
    Path to documentation directory

.EXAMPLE
    .\Validate-[Name].ps1 -Path "path/to/docs"

.NOTES
    Version: 1.0.0
    Author: [Name]
    Last Updated: [Date]
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$Path
)

# Validation logic here

# Return appropriate exit code
exit $exitCode
```

**Requirements for New Tools:**
1. PowerShell script (.ps1)
2. Comment-based help
3. Error handling
4. Color-coded output
5. Clear exit codes
6. Unit tests (if complex)
7. Documentation in this README

---

## 📚 Validation Best Practices

### For Documentation Authors
1. Run validation before committing
2. Fix all errors (don't ignore them)
3. Address warnings when possible
4. Use validation to learn standards
5. Report false positives

### For Reviewers
1. Require clean validation passes
2. Don't approve with unresolved errors
3. Use validation reports in review
4. Suggest validation improvements

### For CI/CD
1. Run Validate-All.ps1 on every PR
2. Block merges with validation failures
3. Generate validation reports as artifacts
4. Track validation metrics over time

---

## 🔗 Related Resources

- [Documentation Standards](../README.md) - Overview of standards
- [Templates](../Templates/) - Document templates these tools validate
- [Guides](../Guides/) - Best practices these tools enforce
- [Conventions](../Conventions/) - Standards these tools check

---

## 🐛 Troubleshooting

### Common Issues

**Script Execution Policy Error**
```powershell
# Set execution policy for current user
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

**False Positives**
- Report to Documentation Standards Team
- Provide specific example
- May require tool refinement

**Performance Issues**
- Use specific paths instead of full repository
- Skip external link validation if not needed
- Run specific validators instead of Validate-All

---

## 📈 Validation Metrics

### Tracking Quality
Consider tracking:
- Validation pass rate over time
- Common error types
- Time to fix validation issues
- Documentation quality trends

### Continuous Improvement
- Review validation failures
- Identify patterns
- Update templates/guides
- Enhance automation

---

## 📞 Support

**Tool Issues:** Report bugs or problems with validation tools  
**Feature Requests:** Suggest new validations or improvements  
**Questions:** Contact Documentation Standards Team  
**Contributions:** Submit improvements via pull request

---

## 🔮 Planned Enhancements

### Near-Term
- Integration with pre-commit hooks
- HTML report generation
- Dashboard for validation metrics
- VS Code extension for real-time validation

### Long-Term
- Automated fixing of common issues
- AI-powered content quality checks
- Integration with Azure DevOps Wiki
- Custom rule configuration

---

**Status:** Active  
**Owner:** Documentation Standards Team  
**Maintainer:** DevOps Team  
**Review Frequency:** Quarterly

---

**Version:** 1.0.0  
**Last Updated:** October 21, 2025  
**Next Review:** January 2026

## 📋 Quick Reference

| Tool | Primary Use | Frequency | Required |
|------|-------------|-----------|----------|
| Validate-All.ps1 | Comprehensive check | Before commit | Yes |
| Validate-Links.ps1 | Link verification | Weekly/Before release | Yes |
| Validate-CrossReferences.ps1 | Reference integrity | After restructure | Yes |
| Validate-MermaidSyntax.ps1 | Diagram syntax | After diagram changes | Yes |
| Validate-NavigationHeader.ps1 | Header compliance | For new docs | Recommended |
| Validate-Tags.ps1 | Metadata check | Before commit | Recommended |
