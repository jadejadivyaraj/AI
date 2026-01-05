# Documentation Templates

![Status: Active](https://img.shields.io/badge/Status-Active-brightgreen)

**Purpose:** Reusable templates for creating consistent, high-quality documentation across the Order Dashboard project.

**Last Updated:** October 21, 2025

---

## 📄 Available Templates

### [ReverseEngineering.prompt.md](ReverseEngineering.prompt.md)
**Purpose:** Template for conducting comprehensive reverse engineering assessments of existing systems.

**When to use:**
- Analyzing existing systems or applications
- Creating assessment documentation
- Capturing current state before modernization
- Knowledge transfer and system documentation

**Key Sections:**
- Architecture overview
- Functional requirements catalog
- User journeys and workflows
- Database entity analysis
- DTOs and backend commands
- Dependencies and integrations
- Deployment architecture
- Risks and recommendations
- Security considerations

**Output:** Complete assessment document set similar to [OrderDashboard_RevEngg](../../Assessments/OrderDashboard_RevEngg/)

**Status:** ✅ Active

---

### [NavigationHeaderTemplate.md](NavigationHeaderTemplate.md)
**Purpose:** Standard navigation header for maintaining consistent document navigation.

**When to use:**
- At the top of every documentation page
- Creating breadcrumb navigation
- Linking related documents

**Features:**
- Breadcrumb navigation
- Previous/Next page links
- Related document references
- Consistent placement and formatting

**Status:** ✅ Active

---

### [ArchitectureDocumentation.prompt.md](ArchitectureDocumentation.prompt.md)
**Purpose:** Template for creating comprehensive architecture documentation following the C4 model.

**When to use:**
- Documenting new system architecture
- Refactoring existing architecture documentation
- Creating architecture for greenfield projects
- Updating architecture after significant changes

**Key Sections:**
- System context diagrams
- Container architecture
- Component views
- Deployment architecture
- Security architecture
- Integration patterns
- Architectural decision records (ADRs)
- Non-functional requirements

**Output:** Complete architecture document set similar to [Architecture/OrderDashboard](../../Architecture/OrderDashboard/)

**Status:** ✅ Active

---

## 🎯 Template Categories

### Assessment Templates
- **[ReverseEngineering.prompt.md](ReverseEngineering.prompt.md)** - System assessment and analysis

### Architecture Templates
- **[ArchitectureDocumentation.prompt.md](ArchitectureDocumentation.prompt.md)** - C4 model architecture docs

### Navigation Templates
- **[NavigationHeaderTemplate.md](NavigationHeaderTemplate.md)** - Standard document headers

### Planned Templates
- **API Documentation Template** - REST API documentation standards
- **Component Documentation Template** - Individual component documentation
- **Decision Record Template** - Architecture Decision Records (ADRs)
- **Runbook Template** - Operational runbooks
- **Troubleshooting Guide Template** - Support documentation

---

## 🔍 How to Use Templates

### Getting Started
1. **Identify Need:** Determine what type of documentation you need
2. **Select Template:** Choose the appropriate template from this directory
3. **Copy Template:** Create a new file based on the template
4. **Customize:** Fill in sections with your specific content
5. **Follow Guidelines:** Reference related [Guides](../Guides/) for best practices
6. **Validate:** Run validation scripts from [Tooling](../Tooling/)

### Template Structure
Most templates include:
- **Purpose statement:** What the template is for
- **Required sections:** Must-have content areas
- **Optional sections:** Nice-to-have additions
- **Metadata requirements:** Status, version, owner, dates
- **Examples:** Sample content for guidance
- **Instructions:** How to fill out each section

### Best Practices
1. **Don't Skip Sections:** All required sections should be completed
2. **Use Consistent Formatting:** Follow the template structure
3. **Include Diagrams:** Visual aids enhance understanding
4. **Keep Updated:** Review and revise documentation regularly
5. **Link Liberally:** Cross-reference related documents

---

## 📊 Template Comparison

| Template | Purpose | Output Type | Complexity | Time to Complete |
|----------|---------|-------------|------------|------------------|
| ReverseEngineering | System assessment | Assessment docs | High | 2-4 weeks |
| ArchitectureDocumentation | Architecture design | Architecture docs | High | 3-6 weeks |
| NavigationHeader | Document navigation | Header snippet | Low | 5 minutes |

---

## 🔄 Template Maintenance

### Version Control
Each template maintains:
- Version number
- Last updated date
- Change history
- Author/maintainer

### Update Process
1. Identify improvement need
2. Draft template changes
3. Review with Documentation Standards Team
4. Test with pilot documentation
5. Gather feedback
6. Approve and publish
7. Communicate changes

### Feedback Loop
- Collect feedback from template users
- Track common issues or questions
- Iterate based on real-world usage
- Continuously improve templates

---

## 💡 Creating New Templates

### When to Create a Template
- Recurring documentation need
- Inconsistent documentation quality
- Multiple people creating similar docs
- Need for standardization

### Template Creation Process
1. **Analyze Need:** Identify what documentation is needed repeatedly
2. **Research Best Practices:** Study existing examples and industry standards
3. **Draft Structure:** Outline required and optional sections
4. **Add Instructions:** Explain how to fill out each section
5. **Include Examples:** Provide sample content
6. **Test Template:** Have others use it and provide feedback
7. **Refine:** Improve based on feedback
8. **Publish:** Add to this directory
9. **Communicate:** Announce availability to team

### Template Requirements
New templates should include:
- Clear purpose statement
- Required metadata fields (status, version, owner, dates)
- Section structure with descriptions
- Instructions for each section
- Examples or sample content
- Related resources and references
- Status badges

---

## 🔗 Related Resources

- [Documentation Standards](../README.md) - Overview of all standards
- [Guides](../Guides/) - Best practices for using templates
  - [MermaidDiagramGuide.md](../Guides/MermaidDiagramGuide.md) - Diagram creation
- [Conventions](../Conventions/) - Naming and formatting standards
- [Tooling](../Tooling/) - Validation scripts
- [Example Outputs](../../README.md) - See how templates are used in practice

---

## 📚 Template Usage Examples

### Architecture Documentation
- See [Architecture/OrderDashboard](../../Architecture/OrderDashboard/) for a complete example of the ArchitectureDocumentation template in use

### Reverse Engineering Assessment
- See [Assessments/OrderDashboard_RevEngg](../../Assessments/OrderDashboard_RevEngg/) for a complete example of the ReverseEngineering template in use

---

## 📝 Template Customization

### When to Customize
Templates can be adapted for:
- Project-specific requirements
- Different system types
- Varying complexity levels
- Organizational standards

### Customization Guidelines
1. Start with the standard template
2. Document any deviations
3. Keep core structure intact
4. Maintain required sections
5. Add project-specific sections as needed
6. Update metadata to reflect customization

---

## 📞 Support

**Template Questions:** Contact Documentation Standards Team  
**Template Requests:** Submit to Architecture Guild  
**Issues/Bugs:** Report problems with templates  
**Suggestions:** Propose improvements or new templates

---

**Status:** Active  
**Owner:** Architecture Guild  
**Maintainer:** Documentation Standards Team  
**Review Frequency:** Quarterly

---

**Version:** 1.0.0  
**Last Updated:** October 21, 2025  
**Next Review:** January 2026
