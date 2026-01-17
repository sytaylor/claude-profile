# Simon Taylor - Developer Profile & Preferences

**Generated:** 2026-01-17
**Purpose:** Universal profile for all Claude instances to understand user preferences and patterns

---

## Executive Summary

Simon is a full-stack developer focused on fintech, social media tools, and AI-powered applications. He works across 14+ active projects with a strong preference for JavaScript/TypeScript and Python ecosystems.

### Key Statistics
- **Active Projects:** 14 repositories
- **GitHub Integration:** 86% of projects (12/14 have remotes)
- **Primary Languages:** JavaScript/TypeScript (4 projects), Python (3 projects)
- **Primary Framework:** React (4 projects)
- **Security Status:** 8 projects need attention for sensitive data

---

## Technology Stack Preferences

### Languages (in order of usage)
1. **JavaScript/TypeScript** - 4 projects
   - Modern ES6+ syntax
   - TypeScript for type safety

2. **Python** - 3 projects
   - Backend services
   - AI/ML integrations
   - Automation scripts

### Frameworks & Libraries
1. **React** - 4 projects (primary frontend framework)
2. **Next.js** - 2 projects (preferred for full-stack React apps)
3. **Express** - Backend APIs

### Development Tools
- **Version Control:** Git (100% of projects)
- **Package Managers:** npm (JavaScript), pip/poetry (Python)
- **CI/CD:** GitHub Actions (2 projects)
- **Containerization:** Docker (detected in some projects)

---

## Project Categories

### 1. Fintech & Financial Tools
- **brainfood-app** - Fintech newsletter bot with AI capabilities
- **stablecoin-dashboard** - Dashboard for tracking stablecoins
- **tempo-passkey-wallet** - Wallet with passkey authentication
- **blackrock-body** - Financial analysis tool

### 2. Social Media & Content Creation
- **brainfood-social-studio** - Social media content management
- **social-posts-plugin** - Plugin for social media posting
- **vanillawebprojects** - Learning/demo projects

### 3. AI & Automation
- **email-assistant** - AI-powered email management
- **brainfood-app** - Uses AI for content generation
- Various Claude skills and plugins

### 4. Development Tools & Plugins
- Claude Code skills repositories (4 projects)
- Plugin development projects

---

## Security Findings & Action Items

### Critical Issues

#### Projects WITHOUT GitHub Remotes (PRIORITY)
1. **blackrock-body** - No backup/version control on GitHub
2. **email-assistant** - No backup/version control on GitHub

**Action Required:** Set up GitHub remotes for these projects immediately.

#### Projects with Exposed Sensitive Data

1. **blackrock-body** ⚠️⚠️
   - API keys in `.env` file
   - API keys in source code (`src/services/gemini.ts:27`)
   - **Action:** Move to environment variables, add to .gitignore

2. **brainfood-app** ⚠️⚠️
   - 12 API key references (mostly in documentation)
   - Email addresses in setup docs
   - **Action:** Review documentation, ensure no real keys committed

3. **brainfood-social-studio** ⚠️⚠️
   - API keys in `.env.production` and `.env.local`
   - **Action:** Remove from git, add to .gitignore, use .env.example

4. **stablecoin-dashboard** ⚠️
   - API keys and tokens in `.env.local`
   - **Action:** Remove from git, ensure .env.local in .gitignore

5. **email-assistant** ⚠️
   - Email addresses in config (likely examples)
   - API key reference in documentation
   - **Action:** Review and sanitize

---

## Universal Patterns & Preferences

### File Structure Patterns
Simon's projects typically include:
- `.gitignore` files (consistent use)
- `README.md` documentation
- Environment variable patterns (`.env`, `.env.local`, `.env.example`)
- GitHub Actions for CI/CD

### Code Style Preferences
- Modern JavaScript (ES6+)
- React functional components (based on React usage)
- Modular architecture with separate service files
- Configuration management via environment variables

### Project Setup Patterns
- Uses `package.json` for Node projects
- Uses `requirements.txt` for Python projects
- Includes setup documentation (SETUP_INSTRUCTIONS.md, QUICKSTART.md)
- Comprehensive README files

### Security Practices (Areas for Improvement)
- Currently: Some .env files committed to repositories
- Needed: Consistent use of .env.example pattern
- Needed: Pre-commit hooks to prevent sensitive data commits
- Needed: Security scanning in CI/CD pipeline

---

## Recommended Skills & Tools

### 1. Security Scanning Skill
**Purpose:** Automatically scan projects for sensitive data before commits

**Features:**
- Pre-commit hook integration
- Scan for API keys, tokens, passwords
- Check .env files aren't committed
- Integration with the security_audit.py script

**Use Case:** Every commit across all projects

### 2. GitHub Sync Checker
**Purpose:** Ensure all projects have GitHub remotes and are backed up

**Features:**
- Check for GitHub remote existence
- Verify last push date
- Alert if local changes not pushed
- Auto-create GitHub repos for new projects

**Use Case:** Weekly/daily checks across all projects

### 3. Environment Variable Manager
**Purpose:** Consistent .env file management

**Features:**
- Generate .env.example from .env
- Validate required environment variables
- Template generation for new projects
- Documentation of all env vars

**Use Case:** New project setup and ongoing maintenance

### 4. Project Template Generator
**Purpose:** Bootstrap new projects with Simon's preferred structure

**Features:**
- React + TypeScript template
- Python + FastAPI template
- Next.js template
- Includes: .gitignore, README template, .env.example, security configs

**Use Case:** Starting new projects

### 5. Fintech Data Integration Tool
**Purpose:** Common patterns for fintech data fetching and processing

**Features:**
- API client templates
- Data transformation utilities
- Caching strategies
- Rate limiting helpers

**Use Case:** Multiple fintech projects

---

## Communication Preferences

Based on project documentation style:
- Detailed setup instructions preferred (SETUP_INSTRUCTIONS.md pattern)
- Quick start guides for rapid onboarding
- Clear README files with usage examples
- Step-by-step guides over terse documentation

---

## Git & Version Control Patterns

### Branch Strategy
- Primary branch: `main` (as seen in email-assistant)
- Feature branches likely used (standard Git workflow)

### Commit Patterns
- Not enough data from initial scan
- TODO: Analyze commit history for patterns

### Documentation
- README.md in all projects
- Additional docs: SETUP_INSTRUCTIONS.md, QUICKSTART.md, OAUTH_SETUP.md
- In-code documentation preferences TBD

---

## Immediate Action Items

### High Priority
1. **Set up GitHub remotes for:**
   - blackrock-body
   - email-assistant

2. **Security cleanup:**
   - Remove .env files from git history
   - Add .env.example files
   - Update .gitignore files
   - Rotate any exposed API keys

3. **Standardize security:**
   - Install pre-commit hooks
   - Add security scanning to CI/CD
   - Create environment variable standards document

### Medium Priority
4. **Create reusable skills:**
   - Security scanner skill
   - GitHub sync checker
   - Environment variable manager

5. **Project organization:**
   - Consolidate duplicate project (my-first-vibe-project has nested duplicate)
   - Archive or delete abandoned projects in Downloads folder

6. **Documentation:**
   - Create universal .gitignore template
   - Create project setup checklist
   - Document environment variable naming conventions

---

## File Type Distribution

Most common file types across all projects:
- `.js`: 60,978 files
- `.ts`: 35,941 files
- `.py`: 19,656 files
- `.json`: 8,032 files
- `.md`: 3,966 files

This suggests:
- Heavy use of modern JavaScript/TypeScript
- Significant Python development
- Good documentation practices (many .md files)
- Configuration-heavy projects (many .json files)

---

## Integration Points for Other Claude Instances

### How Other Claudes Should Use This Profile

1. **For New Projects:**
   - Use React + TypeScript for frontend
   - Use Python for AI/backend services
   - Include comprehensive README and setup docs
   - Set up .env.example pattern from day 1

2. **For Security:**
   - Always check for exposed secrets
   - Verify GitHub remote exists
   - Ensure .env files in .gitignore
   - Run security_audit.py before major commits

3. **For Communication:**
   - Provide detailed setup instructions
   - Include quickstart guides
   - Explain OAuth/auth setup clearly
   - Step-by-step approach preferred

4. **For Code Style:**
   - Modern JavaScript/TypeScript patterns
   - Functional React components
   - Modular service architecture
   - Environment-based configuration

### Profile Location
This profile should be referenced by all Claude instances working on Simon's projects. Store at:
- Primary: `/Users/simontaylor/SIMON_PROFILE.md`
- Backup: Include in each project's CLAUDE.md or similar

### Update Frequency
- Run security audit: Weekly
- Update profile: When new patterns emerge
- Review action items: Monthly

---

## Notes for Future Analysis

### To Investigate Further:
1. Commit message patterns (need git log analysis)
2. Code review preferences
3. Testing patterns (unit/integration/e2e)
4. Deployment strategies
5. API design patterns
6. Database preferences (not clearly detected)
7. State management patterns (Redux, Context, etc.)

### Questions to Ask Simon:
1. Preferred testing framework?
2. Database preferences (SQL vs NoSQL)?
3. Deployment platforms (Vercel, AWS, etc.)?
4. Code review process?
5. CI/CD preferences beyond GitHub Actions?

---

## Version History

- **v1.0** (2026-01-17): Initial profile generated from security audit
  - Analyzed 14 projects
  - Identified security issues
  - Documented technology preferences
  - Created action items and recommendations

---

*This profile is automatically generated and should be updated regularly as patterns emerge.*
