# Architectural Assessment Template

## Copilot/LLM Usage Guidance
- Always follow the artifact structure and tagging conventions described below.
- After each analysis iteration, update the relevant artifact and refresh context for subsequent steps.
- If information is missing or unclear, flag it and suggest next steps for deeper analysis.
- Use Markdown for documentation, and include diagrams/tables where appropriate. Prefer text-based diagrams (e.g., Mermaid).
- Ensure all artifacts are interlinked for easy navigation and traceability.
- When automating artifact creation, use the naming conventions and folder structure specified in Usage Instructions. If an artifact is missing, create it with the correct initial structure.
- Follow consistent conventions for all items within each artifact (e.g., section structure, property naming) and across artifacts (e.g., unique IDs, cross-references).

## Usage Instructions

- **Parameter:** Set `AssessmentName` to the name of your assessment (e.g., `UserProvidedNameOrAnyRelevantNameBasedOnAssement`).
- **Folder Creation:** Create a folder named `{AssessmentName}` in the docs folder, usually in your project root if no standard defined but otherwise follow guidelines available in `docs/Standards/` folder.
- **Artifact Generation:** Generate all artifact files listed below inside `{AssessmentName}`:
  - `01_Index.md`
  - `02_FunctionalRequirements.md`
  - `03_UserJourneys.md`
  - `04_Workflow.md`
  - `05_DatabaseEntities_ER.md`
  - `06_PresentationEvents.md`
  - `07_DTOs_CRC.md`
  - `08_BackendCommands.md`
  - `09_Dependencies.md`
  - `10_PhysicalDeployment.md`
  - `11_NonFunctionalRequirements.md`
  - `12_RisksRecommendations.md`
  - `13_SecurityConsiderations.md`
  - `14_DataRetention.md`
  - `15_Appendix.md`
- **Tagging:** Assign unique Tag/Label id to each item listed in all of the above artifacts with a short prefix related to artifact type. E.g., for artifact 03_UserJourneys.md, prefix could be UJ-001, UJ-002, etc.
- **Repeat:** For each new assessment, repeat the process with a new `AssessmentName` and folder.
- **ChangeLog:** Maintain a separate `ChangeLog` file for each artifact (e.g., `01_Index_ChangeLog.md`, `02_FunctionalRequirements_ChangeLog.md`).
  - Ensure each ChangeLog entry is concise yet descriptive, capturing the essence of changes made.
  - To avoid cluttering the main artifacts folder logs can be created in `.state`  described later in this page
- **Template Reference:** Maintain a link to this template in the index artifact for easy access and reference.
- **Navigation:** Maintain a comprehensive navigation section at the top section of each artifact to support navigation from one to another artifact as well as within the sub-sections of the page. All artifacts must have a link to navigate to the index. Use navigatoin template format if available in `docs/Standards/Templates/`.

## Assessment Workflow Steps

For each assessment:
- Conduct the assessment in several iterations or reverse engineering steps.
  - At the end of each step, update all relevant artifacts with new findings.
  - Before beginning the next iteration, refresh the context to use the latest version of facts from each artifact.
- Repeat until the assessment is complete and all artifacts are comprehensive.

## .state Folder Conventions
Purpose: Keep transient process artifacts separate from enduring architectural knowledge.

Recommended contents:
- `IterationPlan_Current.md` (active plan) + `IterationPlan_Current_ChangeLog.md`
- `Iterations_Log.md` (historic summary of completed iterations)
- Archived prior iteration plans (e.g., `IterationPlan_Iteration8_QualityAttributes_ChangeLog.md`)
- Spike / exploratory notes (short-lived)
- Checklist drafts / work-in-progress tables prior to promotion into numbered artifacts

Avoid placing in `.state/`:
- Numbered core artifacts (`01_..` through `15_..`)
- ADRs (should reside in a `decisions/` or `adr/` folder)
- Remediation specs / RFCs (their own folder)
- Final diagrams that belong in Appendix or primary views

Lifecycle & hygiene:
- Keep only one active iteration plan at root of `.state/`; archive previous with a date or iteration descriptor.

## Description about artifact

### 1. Index
- The index should:
   - Link to all artifact files for quick navigation
   - Be updated as new discoveries are made
   - Reference the template used for the standards

### 2. Functional Requirements
- Document high-level requirements discovered from all user journeys, workflows, etc.
- Each functional requirement must be scope to some specific functionality or feature.
- Tag or label each scoped feature  with a unique number so it can be referenced in different artifacts for co-relation & across each artifact.
- Provide associated links for each requirement to co-relate it with other artifacts.
- Refine the functional requirement to include domain context as  discovered during assessment or discovered by a human input.

### 3. User Journey & Entry Point Capture
- Identify and list all main entry points in the application (e.g., servlets, controllers, main classes, API endpoints, etc. as application based on type of the project). The list should be comprehensive and cover all ways users or systems can interact with the application.
- For each entry point:
  - Describe its purpose and how it is triggered (e.g., user action, scheduled job, external call).
  - Map out all possible user journeys or workflows initiated from this entry point.
  - For each journey:
    - **Journey Structure & Visualization:**
      - Document the complete sequence of steps from entry point to terminal dependencies (databases, message brokers, external APIs, file systems).
      - Create visual flow diagrams using Mermaid or similar text-based notation to illustrate:
        - Main flow paths and alternative branches
        - Decision points with conditions and outcomes
        - Parallel execution paths and synchronization points
        - Error handling and exception flows
        - Loops and iterative processes
      - Use hierarchical numbering for nested journeys (e.g., UJ-001, UJ-001.1, UJ-001.1.a)
    - **Branch Documentation:**
      - For each decision point, document all possible branches with:
        - Branch conditions and trigger criteria
        - Expected outcomes and side effects
        - Probability or frequency of each branch being taken
        - Dependencies and prerequisites for each path
      - Cross-reference branches that converge or diverge to other journeys
    - **Dependency Tracing:**
      - Trace each journey path until reaching terminal dependencies that cannot be further decomposed:
        - **Database operations:** Specific tables, queries, transactions
        - **Message brokers:** Queues, topics, message formats
        - **External APIs:** Endpoints, authentication, data contracts
        - **File systems:** File paths, formats, access patterns
        - **Cache systems:** Keys, expiration policies, invalidation triggers
        - **Third-party services:** Service boundaries, integration points
      - Document the data flow and transformation at each dependency boundary
      - Note any asynchronous or delayed processing that continues beyond the immediate journey
    - **Journey Metadata:**
      - Note any external calls, integrations, or dependencies invoked.
      - Reference related artifacts as can be identified with code analysis (requirements, workflow diagrams, database entities, etc.) using tags/labels ids.
      - Include navigation links to relevant code (file paths, line numbers) and other artifacts.
      - Assign a unique tag or label to each journey and sub-journey for cross-referencing.
      - Capture performance characteristics, expected volumes, and critical timing requirements.
    - **Journey Relationships:**
      - Document how journeys relate to each other (sequential, parallel, conditional)
      - Identify shared sub-journeys and common dependency patterns
      - Map journey variants and their differentiating factors
- **Visualization Guidelines:**
  - Create comprehensive flow diagrams showing the complete journey tree with all branches
  - Use consistent symbols and notation across all journey documentation
  - Include swimlane diagrams when multiple actors or systems are involved
  - Provide both high-level overview diagrams and detailed step-by-step flows
- Summarize how entry points relate to overall system functionality and user experience.

### 4. Workflow Documentation
- For each user journey or entry point identified:
  - List all workflows triggered, including branches, conditionals, and alternate paths.
  - For each workflow:
    - **Core Workflow Structure:**
      - Document the sequence of steps in clear pseudo code and/or as a sequence diagram.
      - Highlight all decision points, loops, and error handling.
      - Note any external calls, integrations, or dependencies (e.g., database, APIs, services).
    - **Nested Workflow Handling:**
      - **Hierarchical Decomposition:** Break down complex workflows into nested sub-workflows with clear parent-child relationships
      - **Sub-workflow Identification:** For each nested workflow, document:
        - Trigger conditions and input parameters
        - Expected outputs and side effects
        - Rollback or compensation logic if applicable
        - Independent execution capabilities vs. parent workflow dependencies
      - **Workflow Composition Patterns:**
        - **Sequential Composition:** Sub-workflows executed in order
        - **Parallel Composition:** Sub-workflows executed concurrently
        - **Conditional Composition:** Sub-workflows executed based on runtime conditions
        - **Loop Composition:** Sub-workflows executed iteratively
      - **Cross-workflow Dependencies:** Document shared resources, data, or state between nested workflows
    - **Branch Management & Visualization:**
      - **Branch Classification:**
        - **Conditional Branches:** Based on business logic, data validation, or system state
        - **Exception Branches:** Error handling, timeout scenarios, rollback procedures
        - **Parallel Branches:** Concurrent execution paths that may or may not synchronize
        - **Alternative Branches:** Different implementation paths for the same logical outcome
      - **Branch Documentation:**
        - Condition expressions and evaluation criteria for each branch
        - Data transformations specific to each branch
        - Resource requirements and performance characteristics per branch
        - Merge points where branches reconverge
        - Dead-end branches and their terminal conditions
      - **Branch Visualization:**
        - Use flowcharts with clear branch labeling and condition annotations
        - Employ swimlane diagrams for workflows spanning multiple systems or actors
        - Create decision tables for complex branching logic with multiple conditions
        - Provide branch probability matrices for performance and capacity planning
    - **Workflow Traceability & Integration:**
      - Reference related requirements, user journeys, and other artifacts using tags/labels.
      - Include navigation links to relevant code (file paths, line numbers) and supporting documentation.
      - Assign unique tags/labels using hierarchical naming (e.g., WF-001, WF-001.1, WF-001.1.a) for nested workflows.
      - Cross-reference parent workflows, child workflows, and sibling workflows.
    - **Workflow Metadata & Analysis:**
      - Capture any assumptions, rationale, or technical debt discovered during analysis.
      - Document workflow execution patterns, frequency, and typical data volumes.
      - Identify workflow optimization opportunities and performance bottlenecks.
      - Note any temporal dependencies, scheduling requirements, or time-sensitive operations.
    - **Error Handling & Resilience:**
      - Document comprehensive error scenarios for each workflow and nested sub-workflow.
      - Specify retry logic, circuit breaker patterns, and graceful degradation strategies.
      - Map error propagation patterns between parent and child workflows.
      - Define rollback and compensation procedures for failed workflow executions.
- **Workflow Relationship Mapping:**
  - Create workflow dependency graphs showing relationships between all workflows
  - Document shared sub-workflows and their reuse patterns across different parent workflows
  - Identify workflow orchestration patterns and coordination mechanisms
- Summarize how workflows support business processes and system functionality.

### 5. Database Entities & ER Diagram
For each workflow and user journey:
- Identify all database entities (tables, views, collections, etc.) accessed, modified, or created.
- For each entity:
  - Document its attributes/fields, data types, and constraints (e.g., primary key, foreign key, unique).
  - Describe its role in the workflow and how it is used (read, write, update, delete).
  - Note relationships to other entities (one-to-one, one-to-many, many-to-many), including join conditions and referential integrity.
  - Reference related workflows, requirements, and code locations using tags/labels.
  - Include navigation links to relevant code (file paths, line numbers) and database scripts or schema files.
  - Capture any assumptions, legacy issues, or technical debt related to the entity.

Create an ER (Entity-Relationship) diagram visualizing all entities and their relationships, with clear multiplicity and direction.

Summarize how the data model supports business processes and system functionality.

### 6. Presentation Layer Pages, Events & Actions
For each user journey and workflow:
 - Assign a unique ID to each page, view, or UI component. Use this ID for traceability, associating it with other artifacts, and conveying reusability across multiple user journeys.
 - List all front-end pages, screens, views, and UI components involved.
- For each page or view:
 - Document its purpose, layout, and key UI elements (forms, buttons, tables, etc.).
 - List all user-triggered events and actions (e.g., button clicks, form submissions, navigation).
  - For each event/action:
    - Describe the trigger, expected behavior, and validation rules.
    - Map the event/action to the corresponding backend workflow, command, or service.
    - Reference related requirements, workflows, DTOs, and code locations using tags/labels.
    - Include navigation links to relevant frontend and backend code (file paths, line numbers).
    - Capture any assumptions, usability issues, or technical debt.
- Summarize navigation flows between pages and how they support user journeys.
Ensure all pages, events, and actions are tagged and cross-referenced in related artifacts for traceability.

### 7. DTOs & CRC Class Diagram
- List all Data Transfer Objects (DTOs) used between layers, workflows, and user journeys.
- Assign a unique ID to each DTO for traceability and cross-referencing with other artifacts.
- For each DTO:
  - Document its attributes, data types, and validation rules.
  - Describe its responsibilities, collaborators, and the layers/components it interacts with.
  - Map its usage to specific workflows, user journeys, and backend commands/queries.
  - Reference related requirements, code locations, and other artifacts using tags/labels.
  - Include navigation links to relevant code (file paths, line numbers).
  - Capture any assumptions, legacy issues, or technical debt related to the DTO.
- Prepare a CRC (Class-Responsibility-Collaborator) diagram for each DTO, showing:
  - Class name and unique ID
  - Key responsibilities
  - Collaborators (other classes, services, DTOs)
- Summarize how DTOs facilitate data flow and separation of concerns across the system.

### 8. Backend Commands/Queries
- Catalog all backend commands, queries, and service calls triggered by components, pages, events, or workflows.
- Assign a unique ID to each command/query for traceability and cross-referencing with other artifacts.
- For each command/query:
  - Specify its source (component, page, event, workflow) and target (service, method, database, API).
  - Describe its purpose, expected input/output, validation logic, and error handling.
  - Map its usage to relevant user journeys, workflows, DTOs, and requirements.
  - Reference related code locations, requirements, and other artifacts using tags/labels.
  - Include navigation links to code (file paths, line numbers) and API/database documentation.
  - Capture assumptions, legacy issues, or technical debt.
- If multiple instances are identified as the same command with different parameters, merge them into a single comprehensive entry, listing all parameter variations and usage contexts. Avoid duplication by cross-referencing merged commands wherever applicable.
- Summarize how backend commands/queries enable business logic, data access, and system integration.

### 9. Component Dependencies
- List all dependencies for each component, module, or service in the system.
- Assign a unique ID to each dependency for traceability and cross-referencing with other artifacts.
- For each dependency:
  - Specify its type (e.g., database, storage, third-party API, external tool, internal module).
  - Document its purpose, usage context, and integration points.
  - Map its usage to specific workflows, user journeys, commands/queries, and requirements.
  - Reference related code locations, configuration files, and other artifacts using tags/labels.
  - Include navigation links to relevant code (file paths, line numbers), documentation, or setup scripts.
  - Capture any assumptions, legacy issues, or technical debt.
- Avoid duplication: If a dependency is used in multiple places, tag and cross-reference it in all related artifacts for traceability.
- Summarize how dependencies affect system architecture, deployment, and maintainability.
- Provide code references to validate each dependency’s usage.
- Ensure the artifact gives a comprehensive view of all system dependencies and their relationships with other artifacts.

### 10. Physical & Deployment Models
- List all physical components in the system architecture (servers, storage, network devices, cloud resources, etc.).
- Assign a unique ID to each component for traceability and cross-referencing.
- For each component:
  - Document its role, configuration, and connectivity in the deployment.
  - Map usage to relevant workflows, user journeys, and dependencies.
  - Reference related code, deployment scripts, and artifacts using tags/labels.
- Add navigation links to infrastructure code (e.g., IaC files), diagrams, and documentation.
- Capture assumptions, legacy issues, or technical debt related to deployment.
- Provide deployment diagrams showing component interactions and communication.
- Summarize how the physical and deployment models support scalability, reliability, and maintainability.
- If a component is used in multiple workflows or user journeys, tag and cross-reference it in all related artifacts to ensure traceability and avoid duplication.
- Ensure the final artifact provides a comprehensive view of all physical deployment components, their associations with each other, and traceability to other related artifacts.


