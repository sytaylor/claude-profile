# Simon's Auto-Loading Profile

**This profile loads automatically in every Claude Code session.**

---

## Profile Location

Main profile: `/Users/simontaylor/claude_profile.json`

## Quick Load

```python
import json

def load_simon_profile():
    """Load Simon's preferences"""
    with open('/Users/simontaylor/claude_profile.json') as f:
        return json.load(f)

profile = load_simon_profile()
```

## Key Preferences

- **Frontend:** React + TypeScript
- **Backend:** Python
- **Full-Stack:** Next.js
- **Documentation:** Detailed, step-by-step with examples
- **Security:** High priority - always scan for secrets

## Before Starting Work

✅ Check if project has GitHub remote
✅ Review security findings
✅ Use preferred tech stack
✅ Apply detailed documentation style

## Projects

See profile for complete list of 13 active projects across:
- Fintech (4 projects)
- Social Media (2 projects)
- AI/Automation (1 project)
- Dev Tools (4+ projects)

## Secret Sync

Cross-machine .env sync available at:
`/Users/simontaylor/secret-env-sync/`

Commands:
- `cd ~/secret-env-sync && ./sync-simple.sh pull` - Sync .env files to this machine
- `cd ~/secret-env-sync && ./sync-simple.sh push` - Push .env files to GitHub

---

**Full Profile:** /Users/simontaylor/SIMON_PROFILE.md
**Machine Profile:** /Users/simontaylor/claude_profile.json
**Skills:** /Users/simontaylor/RECOMMENDED_SKILLS.md
