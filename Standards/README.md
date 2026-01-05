# Standards Catalog

Status: Active
Version: 1.0.0
Last Reviewed: 2025-09-30
Owner: Divyarajsinh Jadeja

Purpose: Central location for reusable documentation standards, templates, conventions, and supporting tooling that govern assessment and architecture documentation across the repositories.

## Categories

### Templates
- Reverse Engineering / Assessment Template (`Templates/ReverseEngineering.prompt.md`)
- Navigation Header Template (`Templates/NavigationHeaderTemplate.md`)
- Architecture Documentation Template (`Templates/ArchitectureDocumentation.prompt.md`)

### Guides
- Mermaid Diagram Guide (`Guides/MermaidDiagramGuide.md`) - Required for Azure DevOps Wiki compatibility

### Conventions
- (Planned) Tagging & ID Conventions

### Policies
- (Planned) Documentation Review & Versioning Policy

### Tooling
- Mermaid Diagram Converter Script (`scripts/Convert-MermaidDiagrams.ps1`) - Converts standard Mermaid blocks to Azure DevOps Wiki format
- (Planned) Navigation header linter

## Usage
- Reference standards via relative links instead of duplicating content inside assessment folders.
- Keep only the canonical versions here; any drift elsewhere should be corrected.
- For architecture documentation, follow the C4 model structure as defined in the Architecture Documentation Template.
- Ensure all Mermaid diagrams follow the Azure DevOps Wiki compatibility format (using `::: mermaid` syntax).

## Change Management
- Each standard file carries its own version header.
- Breaking changes require an ADR referencing the file path.
- Update `CHANGELOG.md` below for aggregated visibility.

## Document Status Indicators
Use the following status badges in all documentation:
- ![Draft](https://img.shields.io/badge/Status-Draft-lightgrey) - Initial content, subject to significant changes
- ![In Review](https://img.shields.io/badge/Status-In%20Review-yellow) - Undergoing architectural review
- ![Approved](https://img.shields.io/badge/Status-Approved-brightgreen) - Validated and current
- ![Current](https://img.shields.io/badge/Status-Current-blue) - Living document, continually updated

Example usage:
```markdown
![Status: Draft](https://img.shields.io/badge/Status-Draft-orange)
*Last Updated: September 30, 2025*
```

## Architecture Documentation Guidelines
- Follow the C4 model approach (Context, Containers, Components, Code) for all solution architecture.
- Use the standardized folder structure and artifact naming as defined in the Architecture Documentation Template.
- Maintain status indicators for all documents (Draft, In Review, Approved, Current).
- Use the `.state` folder for process documentation and change tracking.
- Create ADRs (Architectural Decision Records) for all significant architecture decisions.
- Follow the Mermaid Diagram Guide for all architectural diagrams.

## Roadmap
- Add link checker integration.
- Implement automated snippet injection for navigation header.
- Add MkDocs or static site generation (optional).
- Develop tooling for architecture artifact validation.
- Create additional templates for specific architectural views.
- Integrate status badge automation for document lifecycle management.
