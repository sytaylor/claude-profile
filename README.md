# Simon's Claude Profile

**Public profile for all Claude Code instances. Contains preferences, skills, and documentation.**

🔒 **No secrets here!** This repo is safe to clone from anywhere - mobile, web, any machine.

---

## Quick Setup (Works on Mobile!)

```bash
# Clone this repo (no authentication needed - it's public!)
git clone https://github.com/sytaylor/claude-profile.git ~/claude-profile

# Link the profile so Claude auto-loads it
ln -sf ~/claude-profile/CLAUDE.md ~/CLAUDE.md

# Done! Claude now knows your preferences
```

---

## What's Inside

- **claude_profile.json** - Your technology preferences and project info
- **CLAUDE.md** - Auto-loads in every Claude session
- **SIMON_PROFILE.md** - Human-readable profile
- **skills/** - Custom Claude Code skills
- **hooks/** - Auto-run hooks
- **docs/** - Complete documentation

---

## Contains

✅ Technology preferences (React, TypeScript, Python, Next.js)
✅ Documentation style guidelines
✅ Security best practices
✅ Custom skills (security scanner, GitHub sync)
✅ Project patterns and conventions

❌ No .env files (those are in private repo)
❌ No API keys or secrets
❌ No sensitive data

---

## For Environment Files (.env)

Environment files are in a separate **private** repo: `secret-env-sync`

Only clone that when you need to actually run code with real API keys.

For most Claude interactions (reading/writing code), you don't need .env files.

---

## Usage

### On Desktop (SSH)

```bash
git clone https://github.com/sytaylor/claude-profile.git ~/claude-profile
ln -sf ~/claude-profile/CLAUDE.md ~/CLAUDE.md
```

### On Mobile/Web (HTTPS - No Auth!)

```bash
git clone https://github.com/sytaylor/claude-profile.git ~/claude-profile
ln -sf ~/claude-profile/CLAUDE.md ~/CLAUDE.md
```

Same command! Public repo = no authentication needed.

---

## What Claude Learns

When Claude loads this profile, it knows:

- **Frontend:** React + TypeScript
- **Backend:** Python
- **Full-Stack:** Next.js
- **Documentation:** Detailed, step-by-step with examples
- **Security:** High priority - never commit secrets
- **Testing:** Your preferred frameworks
- **Code Style:** Your conventions

No need to explain preferences every time!

---

## Files

- `claude_profile.json` - Machine-readable preferences
- `CLAUDE.md` - Auto-loader for Claude
- `SIMON_PROFILE.md` - Complete developer profile
- `skills/` - Custom Claude Code skills
- `hooks/` - Auto-run hooks for security
- `docs/` - All documentation

---

## Updates

This profile syncs from your main machine. To update:

```bash
cd ~/claude-profile
git pull
```

---

**Works on:** Desktop, Mobile, Web, Any Machine
**Authentication:** None needed (public repo)
**Secrets:** None (kept in separate private repo)
