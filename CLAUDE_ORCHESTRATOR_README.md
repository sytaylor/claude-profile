# Claude Orchestrator Profile - Interface Guide

**Version:** 1.0.0
**Generated:** 2026-01-17
**Purpose:** Enable all Claude instances to access Simon's universal preferences and project knowledge

---

## Overview

This orchestrator profile provides a centralized knowledge base for all Claude instances working on Simon Taylor's projects. It contains:

1. Universal preferences and patterns
2. Security audit findings
3. Project categorization and priorities
4. Recommended skills and tools
5. Integration guidelines

---

## Files in This Profile

### 1. **SIMON_PROFILE.md** (Human-Readable)
**Location:** `/Users/simontaylor/SIMON_PROFILE.md`

Comprehensive profile including:
- Technology stack preferences
- Project categories and descriptions
- Security findings and action items
- Universal patterns across projects
- Communication preferences
- Immediate action items

**When to use:** When you need detailed context about Simon's preferences, project history, or need to understand the "why" behind decisions.

### 2. **claude_profile.json** (Machine-Readable)
**Location:** `/Users/simontaylor/claude_profile.json`

Structured JSON data including:
- Technology preferences with usage statistics
- Complete project inventory with metadata
- Security summary and action items
- Code patterns and preferences
- Recommended skills with commands
- Integration guidelines

**When to use:** When you need to programmatically access profile data, filter projects, or integrate with tools.

### 3. **RECOMMENDED_SKILLS.md** (Implementation Guide)
**Location:** `/Users/simontaylor/RECOMMENDED_SKILLS.md`

Detailed specifications for:
- 8 recommended Claude Code skills
- Implementation priorities
- Technical architecture
- Success metrics

**When to use:** When implementing new skills, understanding priorities, or planning tool development.

### 4. **security_audit_report.txt** (Audit Results)
**Location:** `/Users/simontaylor/security_audit_report.txt`

Detailed security findings per project including:
- GitHub remote status
- Sensitive data findings
- Languages and frameworks
- Specific file and line numbers for issues

**When to use:** When working on security remediations or need specific details about security issues in a project.

### 5. **security_audit_data.json** (Raw Data)
**Location:** `/Users/simontaylor/security_audit_data.json`

Complete machine-readable audit data:
- Per-project findings
- Pattern analysis
- File type distributions

**When to use:** For programmatic access to audit data, building dashboards, or creating automated reports.

### 6. **universal_patterns.txt** (Quick Reference)
**Location:** `/Users/simontaylor/universal_patterns.txt`

Summary of common patterns:
- Most common languages
- Most common frameworks
- Most common tools
- File type distribution

**When to use:** Quick reference for technology choices when starting new projects.

### 7. **security_audit.py** (Audit Tool)
**Location:** `/Users/simontaylor/email-assistant/security_audit.py`

Python script for running security audits:
- Scans all projects
- Detects sensitive patterns
- Generates reports

**When to use:** Run weekly or before major commits to update security findings.

---

## How Claude Instances Should Use This Profile

### On First Interaction

When a Claude instance starts working with Simon:

1. **Load the profile:**
   ```python
   import json
   with open('/Users/simontaylor/claude_profile.json') as f:
       profile = json.load(f)
   ```

2. **Review key preferences:**
   - Preferred languages: JavaScript/TypeScript, Python
   - Preferred framework: React for frontend
   - Documentation style: Detailed step-by-step
   - Security priority: High

3. **Check current project context:**
   - Is it in the profile?
   - Does it have a GitHub remote?
   - Are there security issues?

### Before Starting Any Task

**Checklist for Claude instances:**

- [ ] Read relevant sections of SIMON_PROFILE.md
- [ ] Check if project has GitHub remote
- [ ] Review security findings for this project
- [ ] Understand project category (fintech, social media, AI, etc.)
- [ ] Apply appropriate technology preferences
- [ ] Use documented communication style

### For Specific Task Types

#### New Project Creation

1. **Check profile:** `profile.integration_guidelines.new_project_setup`
2. **Use preferences:**
   - Frontend: React + TypeScript
   - Backend: Python
   - Include: README, SETUP_INSTRUCTIONS, QUICKSTART
   - Security: .env.example from day 1
3. **Apply recommended skill:** Use project template generator (when available)

#### Security Work

1. **Review:** `security_audit_report.txt` for specific project
2. **Apply security checks:** `profile.integration_guidelines.security_checks`
3. **Use recommended skill:** Security scanner (when available)
4. **Follow action items:** From `SIMON_PROFILE.md`

#### Feature Development

1. **Review existing patterns:** Check similar projects in profile
2. **Match code style:** `profile.integration_guidelines.code_style`
3. **Documentation:** Step-by-step with examples
4. **Security:** Always scan for secrets before committing

#### Bug Fixes

1. **Explain root cause:** Detailed analysis preferred
2. **Provide detailed fix:** Step-by-step explanation
3. **Update docs if needed:** Especially if OAuth/setup related

---

## Profile Update Workflow

### When to Update the Profile

- **Weekly:** Run security audit and update security findings
- **On new project:** Add to project inventory
- **When patterns change:** Update technology preferences
- **After implementing skills:** Update recommended skills status

### How to Update the Profile

1. **Run security audit:**
   ```bash
   cd /Users/simontaylor/email-assistant
   python3 security_audit.py
   ```

2. **Review generated reports:**
   - Check for new security issues
   - Identify new projects
   - Note pattern changes

3. **Update profile files:**
   - Modify `SIMON_PROFILE.md` with new findings
   - Update `claude_profile.json` with new data
   - Adjust priorities in `RECOMMENDED_SKILLS.md`

4. **Increment version:**
   - Update version number in all files
   - Add to version history in SIMON_PROFILE.md

### Automated Updates (Future)

Recommended automation:
- Cron job to run security_audit.py weekly
- GitHub Actions to detect new projects
- Auto-update profile on project changes

---

## Integration Patterns

### Pattern 1: Quick Context Loading

```python
# Quick load for common scenarios
import json

def load_simon_profile():
    """Load Simon's profile with key preferences"""
    with open('/Users/simontaylor/claude_profile.json') as f:
        profile = json.load(f)

    return {
        'frontend_preference': profile['technology_preferences']['frameworks']['frontend']['primary'],
        'backend_languages': profile['technology_preferences']['languages']['primary'],
        'security_critical_projects': profile['security']['summary']['critical_projects'],
        'doc_style': profile['communication_preferences']['instruction_format']
    }

# Usage
prefs = load_simon_profile()
# Now you know: Use React, Python, check security for critical projects, write step-by-step docs
```

### Pattern 2: Project-Specific Context

```python
def get_project_context(project_name):
    """Get all context for a specific project"""
    with open('/Users/simontaylor/claude_profile.json') as f:
        profile = json.load(f)

    # Search all categories
    for category, projects in profile['projects']['categories'].items():
        for project in projects:
            if project['name'] == project_name:
                return {
                    'project': project,
                    'category': category,
                    'has_security_issues': project.get('security_issues', False),
                    'priority': project.get('priority', 'medium')
                }
    return None

# Usage
ctx = get_project_context('email-assistant')
# Returns: category, security status, priority, languages, etc.
```

### Pattern 3: Security Check

```python
def check_security_status(project_name):
    """Check if project has security issues before working on it"""
    with open('/Users/simontaylor/security_audit_data.json') as f:
        data = json.load(f)

    if project_name in data['findings']:
        findings = data['findings'][project_name]
        return {
            'has_github': findings['has_github'],
            'sensitive_findings': findings['sensitive_findings'],
            'needs_attention': bool(findings['sensitive_findings']) or not findings['has_github']
        }
    return None

# Usage
security = check_security_status('blackrock-body')
if security['needs_attention']:
    print("⚠️ Security issues found - review before proceeding")
```

---

## Common Scenarios & Responses

### Scenario 1: User asks to create a new web app

**Claude Response Pattern:**
1. Check profile for frontend preference → React + TypeScript
2. Check for recommended templates → Use react-ts or nextjs template
3. Apply security best practices → .env.example, pre-commit hooks
4. Use documentation style → Create comprehensive README
5. Set up GitHub → Initialize repo and create remote immediately

### Scenario 2: User reports a bug in a project

**Claude Response Pattern:**
1. Load project context from profile
2. Check if project has security issues → Address if related
3. Investigate with detailed analysis
4. Explain root cause thoroughly (Simon prefers detailed explanations)
5. Provide step-by-step fix
6. Update documentation if needed

### Scenario 3: User wants to add a feature to existing project

**Claude Response Pattern:**
1. Check project patterns from profile
2. Review similar projects for consistent patterns
3. Verify GitHub remote exists and is synced
4. Implement using existing code style
5. Add comprehensive documentation
6. Run security scan before committing

### Scenario 4: User asks about authentication setup

**Claude Response Pattern:**
1. Check communication preferences → Step-by-step, detailed
2. Review OAUTH_SETUP.md pattern from profile
3. Provide comprehensive guide with:
   - Prerequisites
   - Step-by-step instructions
   - Code examples
   - Troubleshooting section
4. Include .env.example setup

---

## Skills Integration

### Current Skills Status

| Skill | Status | Priority | Integration Point |
|-------|--------|----------|-------------------|
| security-scanner | Not implemented | Critical | Pre-commit hooks |
| github-sync | Not implemented | High | Daily checks |
| env-manager | Not implemented | High | Project init |
| new-project | Not implemented | Medium | Template system |
| fintech-tools | Not implemented | Medium | Fintech projects |
| skills-manager | Not implemented | Medium | Skills ecosystem |
| doc-gen | Not implemented | Low | Documentation |
| pattern-check | Not implemented | Low | Code review |

### When Skills Are Implemented

Claude instances should:
1. **Reference this profile** for skill configuration
2. **Use profile data** to customize skill behavior
3. **Update profile** when skills are used (e.g., mark security issues as resolved)

---

## Best Practices for Claude Instances

### DO:
✅ Always read the profile before starting work
✅ Check for security issues in the project
✅ Use Simon's preferred technologies
✅ Provide detailed, step-by-step explanations
✅ Verify GitHub remote exists
✅ Run security scans before commits
✅ Update profile when new patterns emerge

### DON'T:
❌ Assume preferences without checking profile
❌ Commit .env files
❌ Skip security checks
❌ Use technologies not in Simon's stack
❌ Provide terse documentation
❌ Start work on projects without GitHub remotes
❌ Ignore critical security action items

---

## Profile Sharing Across Claude Instances

### Method 1: File-based (Current)

All Claude instances can read from:
```
/Users/simontaylor/SIMON_PROFILE.md
/Users/simontaylor/claude_profile.json
```

**Pros:** Simple, direct access
**Cons:** Requires file system access

### Method 2: MCP Server (Future)

Create an MCP server that:
- Serves profile data via API
- Provides real-time updates
- Tracks which Claude instances accessed what
- Enables cross-machine profile sharing

**Pros:** More flexible, shareable across machines
**Cons:** Requires MCP server implementation

### Method 3: GitHub Repository (Future)

Store profile in a private GitHub repo:
- Versioned history
- Can be cloned to any machine
- Easy to update and sync
- Supports collaboration

**Pros:** Version control, portability
**Cons:** Requires GitHub setup

---

## Troubleshooting

### Profile Not Found

**Problem:** Claude instance can't find profile files

**Solution:**
1. Check file paths:
   ```bash
   ls /Users/simontaylor/SIMON_PROFILE.md
   ls /Users/simontaylor/claude_profile.json
   ```
2. If missing, regenerate:
   ```bash
   cd /Users/simontaylor/email-assistant
   python3 security_audit.py
   ```

### Outdated Profile Data

**Problem:** Profile doesn't reflect current project state

**Solution:**
1. Run security audit to regenerate:
   ```bash
   python3 /Users/simontaylor/email-assistant/security_audit.py
   ```
2. Manually update if specific changes needed
3. Set up automated weekly updates

### Conflicting Preferences

**Problem:** Profile conflicts with user's current request

**Solution:**
1. **User request wins** - profile is guidance, not strict rules
2. Ask user if they want to update their preferences
3. Document new preference in profile

---

## Version History

- **v1.0.0** (2026-01-17)
  - Initial orchestrator profile created
  - 14 projects analyzed
  - Security audit completed
  - Recommended skills identified
  - Integration guidelines established

---

## Next Steps

### For Simon:
1. Review this profile and provide feedback
2. Prioritize which skills to implement first
3. Address critical security issues (blackrock-body, email-assistant)
4. Decide on profile update frequency

### For Claude Instances:
1. Always reference this guide before starting work
2. Apply the integration patterns
3. Use the checklists for different task types
4. Update profile as patterns emerge

### For Future Development:
1. Implement Phase 1 skills (security-scanner, github-sync)
2. Create MCP server for profile sharing
3. Automate profile updates
4. Build skill ecosystem based on recommendations

---

## Contact & Feedback

This profile is a living document. If you notice:
- Missing patterns
- Incorrect preferences
- New common tasks
- Outdated information

**Update the profile** and increment the version number.

---

**Profile Maintained By:** Orchestrator Claude Instance
**Last Updated:** 2026-01-17
**Next Review:** 2026-01-24 (Weekly)

*All Claude instances working on Simon's projects should use this profile as their primary reference for preferences, patterns, and best practices.*
