# Navigation Header Template

Status: Active
Version: 2.0.0
Last Reviewed: 2025-10-30
Owner: Divyarajsinh Jadeja

Canonical snippet for standardized navigation blocks across assessment and architecture artifacts.

## Overview

This template supports two artifact patterns:

1. **Single-File Artifacts** (< 3,000 lines): Use standard navigation header
2. **Modular Folder Artifacts** (> 3,000 lines): Convert to folder structure with index + sub-modules

**When to Split**: Any artifact exceeding 3,000 lines should be converted to a modular folder structure for better maintainability and navigation.

## General Assessment Variant
```markdown
# [Document Title]

[Back to Index](./01_Index.md) | [Back to Main Navigation](../README.md)

---
## Document Navigation

### Current Assessment
- [Functional Requirements](./02_FunctionalRequirements.md)
- [User Journeys](./03_UserJourneys.md)
- [Workflow](./04_Workflow.md)
- [Database Entities & ER](./05_DatabaseEntities_ER.md)
- [Presentation Events](./06_PresentationEvents.md)
- [DTOs & CRC](./07_DTOs_CRC.md)
- [Backend Commands](./08_BackendCommands.md)
- [Dependencies](./09_Dependencies.md)
- [Physical Deployment](./10_PhysicalDeployment.md)
- [Non-Functional Requirements](./11_NonFunctionalRequirements.md)
- [Risks & Recommendations](./12_RisksRecommendations.md)
- [Security Considerations](./13_SecurityConsiderations.md)
- [Data Retention](./14_DataRetention.md)
- [Appendix](./15_Appendix.md)

### Other Documentation
- [Architecture Documentation](../../Architecture/00_Index.md)
- [Current Assessment](../../Assessments/Current/ArchAssessment/01_Index.md)
- [All Assessments](../../Assessments/README.md)
- [Implementation Specs](../../Implementation/Active/README.md)
- [Architectural Decisions](../../Architecture/decisions/README.md)
- [Performance Assessment](../../Reports/PerformanceAssessment/README.md)

---
```

## Solution Architecture Variant
```markdown
# [Document Title]

[Back to Index](./00_Index.md) | [Back to Main Navigation](../README.md)

---
## Document Navigation

### Current Architecture
- [System Context](./01_SystemContext.md)
- [Domain Model](./02_DomainModel.md)
- [Solution Overview](./03_SolutionOverview.md)
- [Logical Architecture](./04_LogicalArchitecture.md)
- [Container Architecture](./05_ContainerArchitecture.md)
- [Component Views](./06_ComponentViews.md)
- [Data Architecture](./07_DataArchitecture.md)
- [Security Architecture](./08_SecurityArchitecture.md)
- [Integration Architecture](./09_IntegrationArchitecture.md)
- [Deployment Architecture](./10_DeploymentArchitecture.md)
- [Operational Architecture](./11_OperationalArchitecture.md)
- [Sequence Diagrams](./12_SequenceDiagrams.md)
- [Decision Log](./13_DecisionLog.md)
- [Non-Functional Requirements](./14_NonFunctionalRequirements.md)
- [Glossary](./15_Glossary.md)

---
```

## Modular Folder Structure Pattern

When artifacts exceed 3,000 lines, convert to folder structure:

```
03_UserJourneys/
├── README.md (Index/Navigation Hub)
├── 01_[LogicalCategory].md
├── 02_[LogicalCategory].md
├── 03_[LogicalCategory].md
└── ...
```

**Example** (actual names based on content analysis):
```
03_UserJourneys/
├── README.md
├── 01_IntegrationAPIs.md          (if journeys cover external API endpoints)
├── 02_SystemAdministration.md     (if journeys cover admin functions)
├── 03_AuthenticationSecurity.md   (if journeys cover auth flows)
└── 04_CoreBusinessOperations.md   (if journeys cover main business logic)
```

**Naming Guidance**:
- Analyze artifact content to identify **natural logical groupings**
- Group by domain area, feature set, controller, or functional cohesion
- Aim for 5-15 journeys per module (adjust based on complexity)
- Use descriptive names that reflect the module's purpose
- Keep names concise but meaningful (2-4 words max)

### Modular Index Template (README.md)

```markdown
# [Artifact Title] - Modular Index

[Back to Assessment Index](../01_Index.md) | [Back to Main Navigation](../../README.md)

---

## Overview
[Brief description of the artifact and why it was split into modules]

**Document Statistics**:
- Total User Journeys: [count]
- Modules: [count]
- Original Size: [lines/KB]
- Last Updated: [date]

---

## Module Navigation

### [Module 1 - Category Name](./01_ModuleName.md)
**Scope**: [Brief description]  
**Journeys**: UJ-001 to UJ-010 (10 journeys)

- [UJ-001 Journey Name](./01_ModuleName.md#uj-001-journey-name)
- [UJ-002 Journey Name](./01_ModuleName.md#uj-002-journey-name)
- ...

### [Module 2 - Category Name](./02_ModuleName.md)
**Scope**: [Brief description]  
**Journeys**: UJ-011 to UJ-025 (15 journeys)

- [UJ-011 Journey Name](./02_ModuleName.md#uj-011-journey-name)
- [UJ-012 Journey Name](./02_ModuleName.md#uj-012-journey-name)
- ...

[Repeat for each module]

---

## Quick Reference

### By Journey Number
| Journey | Title | Module | Priority |
|---------|-------|--------|----------|
| UJ-001 | [Journey Name](./01_ModuleName.md#uj-001-journey-name) | [Module 1](./01_ModuleName.md) | High |
| UJ-002 | [Journey Name](./01_ModuleName.md#uj-002-journey-name) | [Module 1](./01_ModuleName.md) | Medium |
| ... | ... | ... | ... |

### By Category
- **Integration APIs**: [Module 1](./01_ModuleName.md) (UJ-001 to UJ-010)
- **System Administration**: [Module 2](./02_ModuleName.md) (UJ-011 to UJ-025)
- **Authentication & Authorization**: [Module 3](./03_ModuleName.md) (UJ-026 to UJ-040)
- [List all categories]

---

## Cross-Module Dependencies

Document relationships between journeys across modules:

- **UJ-001** (Module 1) → depends on **UJ-052** (Module 4)
- **UJ-025** (Module 2) → consumed by **UJ-040** (Module 3)
- [List significant cross-module dependencies]

---

## Assessment Navigation

### Current Assessment
- [Functional Requirements](../02_FunctionalRequirements.md)
- **[User Journeys](./README.md)** ← You are here
- [Workflow](../04_Workflow.md)
- [Database Entities & ER](../05_DatabaseEntities_ER.md)
- [DTOs & CRC](../07_DTOs_CRC.md)
- [Backend Commands](../08_BackendCommands.md)

---
```

### Module File Template

Each module file should include:

```markdown
# [Module Title]

[Back to User Journeys Index](./README.md) | [Back to Assessment Index](../01_Index.md)

---

## Module Overview
**Scope**: [Description of this module's focus area]  
**Journey Range**: UJ-XXX to UJ-YYY  
**Related Modules**: [Links to related modules]

---

## Journeys in This Module

- [UJ-XXX Journey Name](#uj-xxx-journey-name)
- [UJ-YYY Journey Name](#uj-yyy-journey-name)
- [List all journeys with anchor links]

---

## UJ-XXX Journey Name
[Full journey content]

---

## UJ-YYY Journey Name
[Full journey content]

---

## Cross-References

**Journeys in Other Modules**:
- See [UJ-AAA Journey Name](./OtherModule.md#uj-aaa-journey-name) in [Module Name](./OtherModule.md)
- See [UJ-BBB Journey Name](./AnotherModule.md#uj-bbb-journey-name) in [Module Name](./AnotherModule.md)

---

[Back to Top](#module-title) | [Back to User Journeys Index](./README.md)
```

## Determining Logical Groupings

Before splitting, analyze the artifact to identify natural module boundaries:

### Grouping Strategies

1. **By Controller/Component** (for User Journeys, Commands)
   - Group journeys from the same controller
   - Example: All `SearchOrderController` journeys → `OrderSearching.md`

2. **By Domain/Subdomain** (for domain-heavy artifacts)
   - Group by business capability
   - Example: Payment journeys, Shipping journeys, Returns journeys

3. **By Actor/Persona** (for user-focused journeys)
   - Group by who performs the action
   - Example: `AdminOperations.md`, `CustomerSelfService.md`, `APIIntegration.md`

4. **By Technical Layer** (for architecture artifacts)
   - Group by system layer
   - Example: `DataAccessLayer.md`, `BusinessLogicLayer.md`, `PresentationLayer.md`

5. **By Feature/Epic** (for feature-organized systems)
   - Group by product feature
   - Example: `OrderManagement.md`, `InventoryTracking.md`, `ReportingAnalytics.md`

6. **By Lifecycle/Workflow** (for process-oriented content)
   - Group by stages in a workflow
   - Example: `OrderCreation.md`, `OrderFulfillment.md`, `OrderCompletion.md`

### Grouping Guidelines

- **Cohesion**: Items in a module should be highly related
- **Size Balance**: Aim for roughly similar module sizes (unless domain dictates otherwise)
- **Independence**: Minimize cross-module dependencies where possible
- **Discoverability**: Names should help users find content quickly
- **Consistency**: Use the same grouping strategy across all modules

### Example Analysis Process

For `03_UserJourneys.md` with 44 journeys:

1. **Read journey titles and actors**: Identify patterns
2. **Note controller names**: Group by API controller
3. **Identify functional areas**: Authentication, Search, Admin, etc.
4. **Check cross-references**: Understand dependencies
5. **Draft module structure**:
   ```
   - Integration APIs (3 journeys) → 01_DynamicsIntegration.md
   - System Admin (17 journeys) → 02_SystemAdministration.md
   - Auth & Security (20 journeys) → 03_AuthenticationRBAC.md
   - Order Operations (15+ journeys) → 04_OrderOperations.md
   ```
6. **Validate**: Ensure all journeys are assigned, no overlaps

## Migration Strategy

### Step 1: Create Folder Structure
```bash
# Create modular folder
mkdir 03_UserJourneys

# Move original file as backup
mv 03_UserJourneys.md 03_UserJourneys.backup.md
```

### Step 2: Analyze and Plan Modules
1. **Read through entire artifact** to understand all content
2. **Identify natural groupings** based on:
   - Functional domains (e.g., Order Management, Customer Management)
   - Controllers or subsystems
   - Feature areas or business capabilities
   - Actor roles (e.g., Admin journeys, Customer journeys)
   - Technical layers (e.g., API journeys, UI journeys)
3. **Group related journeys** together (aim for 5-15 journeys per module)
4. **Name modules descriptively** based on their content (not generic names)
5. **Document grouping rationale** in README.md overview

### Step 3: Split Content
1. Create module files with consistent naming: `01_ActualCategoryName.md`, `02_ActualCategoryName.md`, etc.
2. Extract content sections to appropriate modules
3. Maintain journey order and numbering (never renumber journeys)
4. Keep complete journey content intact (don't split individual journeys across files)

### Step 4: Create Index
1. Create `README.md` in folder using Modular Index Template
2. List all modules with **descriptive** names and scope descriptions
3. Create quick reference tables showing journey distribution
4. Document cross-module dependencies
5. Explain the **grouping rationale** in the overview section

### Step 5: Update References
1. Update main assessment index to point to folder: `[User Journeys](./03_UserJourneys/README.md)`
2. Search for internal links to original file and update to module links
3. Update related artifacts that reference specific journeys

### Step 6: Validate
1. Test all navigation links
2. Verify anchor links work correctly
3. Ensure cross-references are accurate
4. Run link checker tools

## Naming Conventions

### Folder Names
- Use original artifact number: `03_UserJourneys/`, `07_DTOs_CRC/`
- Keep folder name aligned with single-file naming

### Module Files
- **Number sequentially**: `01_`, `02_`, `03_` (for ordering)
- **Use descriptive names** that reflect actual content: 
  - ✅ Good: `01_DynamicsIntegration.md`, `02_BarcodeInventory.md`, `03_NotificationSystem.md`
  - ❌ Avoid: `01_Module1.md`, `02_Misc.md`, `03_Other.md`
- **Derive names from content**, not from generic templates
- Use PascalCase with no spaces in filenames
- Keep names focused and concise (2-4 words)
- Reflect the domain/feature area covered by the module

### Index File
- Always name `README.md` (automatically displayed on GitHub/Azure DevOps)
- Alternative: Create both `README.md` and `00_Index.md` (symlink or duplicate)

## Implementation Notes
1. Use only the canonical snippets; do not edit locally—submit PR if change required.
2. Adjust relative paths if artifact resides in nested subfolder.
3. Keep link text synchronized with actual artifact titles.
4. Do not inline this entire file elsewhere; link to it for governance reference.
5. Validate links using link checker tooling.
6. **Module Threshold**: Split when artifact exceeds 3,000 lines or becomes unwieldy to navigate.
7. **Preserve Journey IDs**: Never renumber journeys; maintain original IDs across modules.
8. **Cross-References**: Use relative links between modules: `[UJ-052](./04_OrderManagement.md#uj-052-search-orders)`
9. **Anchor Links**: Ensure all journey headers have valid markdown anchors (lowercase, hyphens).
10. **Table of Contents**: Consider adding module-level TOC for journeys > 1,000 lines.
