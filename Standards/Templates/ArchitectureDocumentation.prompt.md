# Architecture Documentation Template

Status: Active
Version: 1.0.0
Last Reviewed: 2025-09-30
Owner: Divyarajsinh Jadeja

(This template provides comprehensive guidance for generating solution architecture documentation using the C4 model approach with standardized artifacts and conventions.)

## Copilot/LLM Usage Guidance
- Follow the C4 model structure (Context, Containers, Components, Code) for progressive architectural detail.
- Create all specified artifacts in the correct sequence, building from high-level to detailed views.
- Ensure all artifacts maintain proper cross-references and traceability to related documents.
- Use Markdown for documentation and include Mermaid diagrams where appropriate.
- Maintain status indicators for all artifacts (Draft, In Review, Approved, Current).
- When adding architectural decisions, follow the ADR template and link to relevant architecture views.
- Follow consistent conventions across all artifacts (numbering, status badges, navigation headers).
- Create appropriate .state files to track architecture evolution without cluttering main artifacts.

## Usage Instructions

- **Parameter:** Set `ArchitectureName` to the name of your architecture documentation (e.g., `SolutionName`).
- **Folder Creation:** Create a folder named `{ArchitectureName}` in the docs folder.
- **Artifact Generation:** Generate all artifact files listed below inside `{ArchitectureName}`:
  - `README.md` (Introduction and navigation)
  - `00_Index.md` (Complete table of contents)
  - `01_SystemContext.md` (C4 Level 1)
  - `02_DomainModel.md`
  - `03_SolutionOverview.md`
  - `04_LogicalArchitecture.md`
  - `05_ContainerArchitecture.md` (C4 Level 2)
  - `06_ComponentViews.md` (C4 Level 3)
  - `07_DataArchitecture.md`
  - `08_SecurityArchitecture.md`
  - `09_IntegrationArchitecture.md`
  - `10_DeploymentArchitecture.md`
  - `11_OperationalArchitecture.md`
  - `12_SequenceDiagrams.md`
  - `13_DecisionLog.md` (ADR summary)
  - `14_NonFunctionalRequirements.md`
  - `15_Glossary.md`
  - `decisions/README.md` (ADR index)
  - `.state/` folder structure:
    - `.state/README.md` (Process artifacts explanation)
    - `.state/ARCHITECTURE_PLAN.md` (Authoring plan with execution status)
    - `.state/changelogs/` (Directory for detailed change logs)
- **Status Tracking:** Assign appropriate status badges to each document:
  - ![Draft](https://img.shields.io/badge/Status-Draft-lightgrey) - Initial content, subject to significant changes
  - ![In Review](https://img.shields.io/badge/Status-In%20Review-yellow) - Undergoing architectural review
  - ![Approved](https://img.shields.io/badge/Status-Approved-brightgreen) - Validated and current
  - ![Current](https://img.shields.io/badge/Status-Current-blue) - Living document, continually updated
- **Cross-References:** Ensure all artifacts reference related documents, especially:
  - Linking between architecture views at different levels
  - Referencing ADRs from affected architecture views
  - Connecting to relevant implementation specifications
  - Establishing traceability to assessment findings
- **Navigation Header:** Use the standard navigation header template at the top of each document.

## Architecture Generation Workflow Steps

For comprehensive architecture documentation:
1. Begin with high-level context and domain understanding:
   - Create `01_SystemContext.md` to establish system boundaries
   - Define domain model in `02_DomainModel.md` to establish ubiquitous language
2. Progress to solution structure:
   - Develop logical architecture (`04_LogicalArchitecture.md`)
   - Define container boundaries (`05_ContainerArchitecture.md`)
   - Decompose into components (`06_ComponentViews.md`)
3. Address specialized architectural concerns:
   - Data architecture and persistence (`07_DataArchitecture.md`)
   - Security controls and threat modeling (`08_SecurityArchitecture.md`)
   - Integration patterns (`09_IntegrationArchitecture.md`)
   - Deployment topology (`10_DeploymentArchitecture.md`)
   - Operational considerations (`11_OperationalArchitecture.md`)
4. Document dynamic behaviors:
   - Key sequence diagrams (`12_SequenceDiagrams.md`)
5. Maintain supporting documentation:
   - Decision log (`13_DecisionLog.md`)
   - Non-functional requirements (`14_NonFunctionalRequirements.md`)
   - Glossary (`15_Glossary.md`)
6. Create individual ADRs in `decisions/` folder for significant architectural decisions
7. Track architecture evolution in `.state/` folder

## .state Folder Conventions

### Purpose and Organization
The `.state` folder is a specialized directory that keeps transient process documentation separate from enduring architectural knowledge. It serves three primary functions:
1. Maintains temporary state information during architecture development
2. Tracks detailed change logs of all modifications to architecture artifacts
3. Records execution plans and their status as architecture evolves

### Recommended Directory Structure
```
{ArchitectureName}/
└── .state/                           # Process documentation folder
    ├── README.md                     # Explains purpose and organization
    ├── ARCHITECTURE_PLAN.md          # Active authoring plan with status
    ├── changelogs/                   # Change history folder
    │   ├── README.md                 # Changelog organization guide
    │   ├── 01_SystemContext_ChangeLog.md
    │   ├── 02_DomainModel_ChangeLog.md
    │   └── [etc - one per artifact]
    └── iterations/                   # Iteration snapshots
        ├── IterationSummary_YYYY-MM-DD.md
        └── [archived plans]
```

### Recommended Contents
- `README.md` - Explains folder purpose and organization
- `ARCHITECTURE_PLAN.md` - Current plan with execution status tracking
- `changelogs/*.md` - Detailed history of changes to each artifact
- `iterations/*.md` - Periodic snapshots showing architecture evolution
- Review notes, meeting minutes, and working documents
- In-progress diagrams before promotion to main artifacts
- Planning documents with task assignments and schedules

### Avoid Placing in `.state/`
- Numbered core artifacts (`01_..` through `15_..`)
- ADRs (should reside in a `decisions/` or `adr/` folder)
- Final diagrams that belong in Appendix or primary views
- Documentation that should be accessible to end users

### Lifecycle Management
- Archive older plans and logs with clear date/iteration markers
- Maintain only one active plan document at the root level
- Use consistent naming conventions for change logs and summaries
- Regularly update execution status to reflect current progress

## C4 Model Guidelines
The architecture documentation follows the C4 model approach for visualizing software architecture at different levels of abstraction:

> **Important**: For detailed guidance on creating and formatting Mermaid diagrams, refer to the [MermaidDiagramGuide.md](../Guides/MermaidDiagramGuide.md) in the Standards/Guides directory. This guide provides specific syntax requirements for Azure DevOps Wiki compatibility and other important formatting standards.

1. **Level 1: System Context Diagram**
   - Shows how the system fits within its environment
   - Includes users, external systems, and data sources
   - Emphasizes what rather than how

2. **Level 2: Container Diagram**
   - Shows major runtime elements (applications, data stores)
   - Defines technology choices and communication patterns
   - Identifies major architectural boundaries

3. **Level 3: Component Diagram**
   - Decomposes containers into components
   - Shows internal structure and responsibilities
   - Maps to implementation units

4. **Level 4: Code Diagram**
   - Optional class/entity diagrams where needed
   - Used sparingly for critical domains only

For all diagrams, use Mermaid format to ensure version control compatibility. Follow the Azure DevOps specific directive syntax as defined in the [MermaidDiagramGuide.md](../Guides/MermaidDiagramGuide.md):

::: mermaid
graph TD
    A[System Context] --> B[Container]
    B --> C[Component]
    C --> D[Code]
:::

> Note: Use the `::: mermaid` syntax (not backticks) for all diagrams to ensure proper rendering in Azure DevOps Wiki.

## Description of Artifacts

### README.md
- Introduction to architecture documentation
- Quick navigation links to key documents
- Status tracking table with badges
- Diagram standards reference
- Contribution guidelines

### 00_Index.md
- Complete table of contents for all architecture artifacts
- Links to all numbered documents and subdirectories
- Links to external references (assessments, implementation specs)
- Document status summary

### 01_SystemContext.md (C4 Level 1)
- High-level system context diagram showing external users and systems
- Description of system boundaries and key interactions
- Identification of all external dependencies
- Reference to relevant ADRs affecting system boundaries

### 02_DomainModel.md
- Core domain concepts and relationships
- Domain vocabulary (ubiquitous language)
- Domain entities and value objects
- Business rules and invariants
- Domain-driven design patterns if applicable

### 03_SolutionOverview.md
- Executive summary of the solution architecture
- High-level capabilities and features
- Architectural principles and patterns
- Technology stack overview
- Key architectural decisions summary

### 04_LogicalArchitecture.md
- Logical view independent of physical implementation
- Layered architecture representation
- Separation of concerns
- Logical components and responsibilities

### 05_ContainerArchitecture.md (C4 Level 2)
- Runtime containers (applications, services, databases)
- Technology choices for each container
- Communication patterns between containers
- API boundaries and protocols
- Infrastructure services

### 06_ComponentViews.md (C4 Level 3)
- Internal structure of key containers
- Component responsibilities and interfaces
- Dependencies between components
- Mapping to code/implementation units
- Multiple component diagrams for complex containers

### 07_DataArchitecture.md
- Data models and entity relationships
- Database technology choices
- Data flow diagrams
- Persistence strategies
- Data migration approach
- Caching strategies
- Data quality and governance

### 08_SecurityArchitecture.md
- Authentication and authorization mechanisms
- Threat modeling results
- Security controls and mitigations
- Sensitive data handling
- Compliance requirements
- Identity management
- Security monitoring approach

### 09_IntegrationArchitecture.md
- Integration patterns and standards
- API management approach
- Message formats and protocols
- Async messaging patterns
- External system integration
- Error handling and resilience

### 10_DeploymentArchitecture.md
- Physical deployment topology
- Infrastructure components
- Environment configurations
- Network architecture
- Load balancing and scaling approach
- Disaster recovery setup

### 11_OperationalArchitecture.md
- Monitoring and alerting approach
- Logging standards
- Health checks and diagnostics
- Backup and restore procedures
- Maintenance windows and procedures
- SLAs and operational metrics

### 12_SequenceDiagrams.md
- Key interaction sequences
- Critical workflows
- Timing and synchronization
- Error and exception flows
- Focus on complex or critical scenarios

### 13_DecisionLog.md
- Summary of all architectural decisions
- Status tracking of decisions
- Links to individual ADRs
- Decision timeline and evolution

### 14_NonFunctionalRequirements.md
- Performance requirements
- Scalability targets
- Availability and reliability goals
- Security requirements
- Compliance needs
- Maintainability considerations
- Traceability to architectural features

### 15_Glossary.md
- Terminology definitions
- Acronyms and abbreviations
- Domain-specific language
- Technical terms explained for different audiences

### decisions/README.md
- Architectural Decision Records (ADRs) index
- ADR lifecycle explanation
- Current status of all decisions
- Relationship to other documentation

### .state/ Process Documentation
The `.state` folder contains process documentation that should not clutter the main architecture artifacts:

#### .state/README.md
- Purpose and overview of the .state folder
- Directory structure explanation with folder organization
- Guidelines for maintaining state artifacts and naming conventions
- Lifecycle management instructions for process documentation
- Relationship to main architecture documents

#### .state/ARCHITECTURE_PLAN.md
- Master architecture documentation authoring plan
- Status tracking table showing completion status of all artifacts
- Execution progress metrics and milestone tracking
- Planned iterations with clear timelines and goals
- Resource allocation and responsibilities matrix
- Timeline with completion targets and dependencies
- Decision tracking for implementation status

#### .state/changelogs/ Directory
This directory contains individual changelog files for each artifact:

- **Naming convention**: `XX_ArtifactName_ChangeLog.md` (matching main artifact numbers)
- **Content**: Detailed revision history with dates, authors, and changes
- **Format**: Chronological entries with timestamps and contributor information
- **Purpose**: Tracking of significant updates and their rationale
- **References**: Links to related issues, discussions, or decisions

The changelogs directory should have its own README.md explaining the organization and usage of changelog files.

## Architectural Decision Records (ADRs)

Each ADR should follow this template:
```markdown
# ADR-NNN: Title

Status: [Proposed | Accepted | Deprecated | Superseded]
Date: YYYY-MM-DD
Related Gaps: [References to assessment gaps]
Related Actions: [References to implementation actions]
Related Risks: [References to identified risks]

## Context
[Problem description, forces at play, and relevant constraints]

## Decision
[The selected approach and justification]

## Options Considered
[Alternative solutions and why they weren't selected]

## Implications
[Positive and negative consequences of the decision]

## Open Questions
[Any unresolved aspects]

## Verification
[How we'll know if this decision was successful]
```

## Document Relationship Guidelines

### Architecture to Assessments
- Architecture documents provide the **canonical structure**
- Assessments analyze **implementation conformance**
- Architecture evolves based on assessment **findings**
- Both link to each other via cross-references

### Architecture to Implementation
- Architecture defines the **target state**
- Implementation specs define **how to reach** that state
- Architecture references implementation status
- Implementation references architectural decisions

### Architecture to ADRs
- Architecture views reflect **outcomes** of decisions
- ADRs explain **rationale** behind architecture
- Each view should reference relevant decisions
- Decision log summarizes all ADRs for quick access

## Using Status Indicators

Every document should prominently display its status:
- **Draft** - Initial content, major changes expected
- **In Review** - Content complete, undergoing validation
- **Approved** - Validated by architecture governance
- **Current** - Living document, regularly updated

Example markdown:
```markdown
![Status: Draft](https://img.shields.io/badge/Status-Draft-orange)
*Last Updated: September 30, 2025*
```

## Contribution Guidelines

1. Review the architecture plan to understand current priorities
2. Follow the standard document templates and conventions
3. Ensure diagrams use the correct C4 notation in Mermaid format
4. Update cross-references when adding new content
5. Maintain appropriate status indicators
6. Create or update ADRs for significant decisions
7. Document changes in .state folder as appropriate
8. Submit changes via pull requests with clear descriptions