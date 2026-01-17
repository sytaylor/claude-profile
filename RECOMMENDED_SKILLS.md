# Recommended Claude Skills & Tools

**Based on:** Security audit and pattern analysis of 14 projects
**Generated:** 2026-01-17

---

## Overview

This document outlines recommended Claude Code skills and tools that would benefit Simon's workflow across all projects. These are derived from common patterns, security findings, and repetitive tasks identified in the codebase analysis.

---

## 1. Security Scanner Skill

**Priority:** 🔴 CRITICAL

### Purpose
Prevent accidental commits of sensitive data (API keys, tokens, credentials, PII) to repositories.

### Current Problem
- 8 out of 14 projects have exposed sensitive data
- API keys found in .env files, source code, and documentation
- No automated checking before commits

### Proposed Implementation

**Skill Name:** `security-scan` or `/scan`

**Functionality:**
```bash
# Pre-commit hook mode
/scan --pre-commit

# Full project scan
/scan --full

# Specific file scan
/scan --file path/to/file.js

# Fix mode (auto-remediate common issues)
/scan --fix
```

**Features:**
- Scan for regex patterns matching API keys, tokens, passwords
- Check .env files not in .gitignore
- Validate .env.example exists when .env exists
- Scan git diff before commits
- Integration with existing security_audit.py
- Auto-add files to .gitignore
- Generate reports

**Integration Points:**
- Git pre-commit hook
- GitHub Actions workflow
- Manual CLI invocation

**Technical Details:**
```python
# Leverage existing security_audit.py
# Add git integration
# Create pre-commit hook installer
# Add auto-remediation features
```

---

## 2. GitHub Sync Monitor

**Priority:** 🟠 HIGH

### Purpose
Ensure all projects are backed up to GitHub and changes are synchronized.

### Current Problem
- 2 projects have no GitHub remote (blackrock-body, email-assistant)
- No visibility into which projects have unpushed changes
- Risk of data loss

### Proposed Implementation

**Skill Name:** `github-sync` or `/sync`

**Functionality:**
```bash
# Check all projects
/sync --check-all

# Sync a specific project
/sync --project email-assistant

# Create GitHub repo for project without remote
/sync --create-remote

# Show status dashboard
/sync --status
```

**Features:**
- Scan all git repos for GitHub remotes
- Check for unpushed commits
- Check for uncommitted changes
- Auto-create GitHub repos via `gh` CLI
- Generate sync status dashboard
- Alert on projects without backups
- Option to push all projects at once

**Output Example:**
```
GitHub Sync Status:

✓ brainfood-app (synced, last push: 2 hours ago)
✓ stablecoin-dashboard (synced, last push: 1 day ago)
⚠️ blackrock-body (NO REMOTE - Action required!)
⚠️ email-assistant (NO REMOTE - Action required!)
⚠️ brainfood-social-studio (unpushed commits: 3)

Summary: 12/14 have remotes, 2 need attention, 1 has unpushed work
```

---

## 3. Environment Variable Manager

**Priority:** 🟠 HIGH

### Purpose
Standardize environment variable management across all projects.

### Current Problem
- .env files committed to repositories
- Inconsistent .env.example usage
- No standardized env var documentation

### Proposed Implementation

**Skill Name:** `env-manager` or `/env`

**Functionality:**
```bash
# Generate .env.example from .env
/env --generate-example

# Validate .env against .env.example
/env --validate

# Check .env in .gitignore
/env --check-gitignore

# Document all env vars
/env --document

# Setup new project
/env --init
```

**Features:**
- Parse .env files and create sanitized .env.example
- Validate required variables are set
- Check .env in .gitignore
- Generate documentation of all env vars
- Template generation for common services (OpenAI, AWS, etc.)
- Cross-project env var consistency checking

**Example .env.example Generation:**
```bash
# Input: .env
OPENAI_API_KEY=sk-proj-abc123...
DATABASE_URL=postgresql://user:pass@localhost/db

# Output: .env.example
OPENAI_API_KEY=your_openai_api_key_here
DATABASE_URL=postgresql://username:password@host:port/database_name

# Also generates: ENV_VARS.md
# OPENAI_API_KEY - Required: Yes - Description: OpenAI API key for GPT models
# DATABASE_URL - Required: Yes - Description: PostgreSQL database connection string
```

---

## 4. Project Template Generator

**Priority:** 🟡 MEDIUM

### Purpose
Bootstrap new projects with Simon's preferred structure and security best practices.

### Current Problem
- Inconsistent project setup
- Security configurations added after the fact
- Repetitive setup tasks

### Proposed Implementation

**Skill Name:** `new-project` or `/create`

**Functionality:**
```bash
# Create new React project
/create --template react-ts --name my-new-app

# Create new Python project
/create --template python-api --name my-api

# Create new Next.js project
/create --template nextjs --name my-nextjs-app

# List available templates
/create --list-templates
```

**Templates to Include:**

1. **react-ts**: React + TypeScript + Vite
2. **nextjs**: Next.js + TypeScript + Tailwind
3. **python-api**: Python + FastAPI + Poetry
4. **python-ml**: Python + ML libraries + Jupyter
5. **fullstack**: Next.js + Python backend

**Each Template Includes:**
- Pre-configured .gitignore
- .env.example
- README.md template
- Security scanning pre-commit hook
- GitHub Actions workflow
- ESLint/Prettier (for JS/TS)
- Black/Ruff (for Python)
- License file
- Contributing guide template

---

## 5. Fintech Data Tools

**Priority:** 🟡 MEDIUM

### Purpose
Common utilities for fintech data fetching, processing, and analysis.

### Current Problem
- Multiple fintech projects with similar needs
- Repeated patterns for API clients, data transformation
- No shared utilities

### Proposed Implementation

**Skill Name:** `fintech-tools` or `/fintech`

**Functionality:**
```bash
# Fetch market data
/fintech --fetch-prices BTC,ETH,SOL

# Analyze stablecoin data
/fintech --stablecoin-metrics

# Create financial dashboard
/fintech --create-dashboard

# Fetch news/newsletter content
/fintech --fetch-news fintech
```

**Features:**
- Pre-built API clients for common fintech APIs
- Data transformation utilities
- Caching strategies for rate-limited APIs
- Charting and visualization helpers
- Newsletter content fetching
- Market data analysis tools

**Integrates With:**
- brainfood-app
- stablecoin-dashboard
- blackrock-body

---

## 6. Claude Skills Auto-Updater

**Priority:** 🟡 MEDIUM

### Purpose
Keep Claude Code skills repositories up to date and in sync.

### Current Problem
- 4 different Claude skills repositories detected
- Unclear which is canonical
- Potential for outdated skills

### Proposed Implementation

**Skill Name:** `skills-manager` or `/skills`

**Functionality:**
```bash
# Update all skills repos
/skills --update-all

# List installed skills
/skills --list

# Install skill from repo
/skills --install skill-name

# Sync skills across machines
/skills --sync
```

**Features:**
- Detect all Claude skills repos
- Pull latest updates
- Identify duplicate/conflicting skills
- Install skills from GitHub
- Backup skills configurations

---

## 7. Documentation Generator

**Priority:** 🟢 LOW

### Purpose
Auto-generate comprehensive documentation based on code analysis.

### Current Problem
- Documentation exists but may be outdated
- No automated doc generation
- Setup instructions manually maintained

### Proposed Implementation

**Skill Name:** `doc-gen` or `/docs`

**Functionality:**
```bash
# Generate README.md
/docs --readme

# Generate API documentation
/docs --api

# Generate setup instructions
/docs --setup

# Update all docs
/docs --update-all
```

**Features:**
- Parse code for API endpoints, functions, classes
- Generate API documentation
- Create README from code structure
- Generate setup instructions from dependencies
- Update existing docs with current state

---

## 8. Code Pattern Analyzer

**Priority:** 🟢 LOW

### Purpose
Identify code patterns, anti-patterns, and inconsistencies across projects.

### Current Problem
- Unclear if code style is consistent across projects
- No automated pattern detection
- Manual code reviews time-consuming

### Proposed Implementation

**Skill Name:** `pattern-check` or `/patterns`

**Functionality:**
```bash
# Analyze code patterns
/patterns --analyze

# Check for anti-patterns
/patterns --anti-patterns

# Compare project structures
/patterns --compare project1 project2

# Generate best practices doc
/patterns --best-practices
```

**Features:**
- Detect common patterns (React hooks usage, API client patterns)
- Identify anti-patterns (prop drilling, large files)
- Compare code style across projects
- Generate best practices documentation
- Suggest refactoring opportunities

---

## Implementation Priority

### Phase 1 (Immediate - Week 1)
1. **Security Scanner Skill** - Prevent further sensitive data exposure
2. **GitHub Sync Monitor** - Backup critical projects

### Phase 2 (Short-term - Week 2-3)
3. **Environment Variable Manager** - Standardize env var handling
4. **Project Template Generator** - Streamline new project creation

### Phase 3 (Medium-term - Month 1)
5. **Fintech Data Tools** - Enhance fintech project capabilities
6. **Claude Skills Auto-Updater** - Manage skills ecosystem

### Phase 4 (Long-term - As Needed)
7. **Documentation Generator** - Automate documentation
8. **Code Pattern Analyzer** - Improve code quality

---

## Technical Architecture

### Shared Components

All skills should share:
- Common configuration format (YAML/JSON)
- Shared utility library
- Consistent CLI interface
- Error handling patterns
- Logging and debugging tools

### Integration with Existing Tools

Skills should integrate with:
- Git hooks (pre-commit, pre-push)
- GitHub CLI (`gh`)
- Existing security_audit.py script
- Claude Code plugin system
- MCP servers (if applicable)

### Storage and Configuration

```
~/.claude/
  skills/
    security-scanner/
      config.yaml
      patterns.json
    github-sync/
      config.yaml
      repos.json
  profiles/
    simon/
      SIMON_PROFILE.md
      preferences.json
```

---

## Success Metrics

### Security Scanner
- Zero sensitive data commits in next 30 days
- 100% of projects with pre-commit hooks
- All .env files removed from git history

### GitHub Sync Monitor
- 100% of active projects with GitHub remotes
- <24 hour max time between local changes and GitHub backup
- Zero projects with >10 unpushed commits

### Environment Variable Manager
- 100% of projects with .env.example
- Documented environment variables
- Zero .env files in git

### Overall
- Reduced time for new project setup (target: <5 minutes)
- Improved code consistency across projects
- Enhanced security posture

---

## Next Steps

1. Review recommendations with Simon
2. Prioritize which skills to implement first
3. Create detailed specifications for Phase 1 skills
4. Develop and test skills
5. Deploy to all relevant projects
6. Document usage and best practices

---

*This document should be updated as skills are implemented and new needs are identified.*
