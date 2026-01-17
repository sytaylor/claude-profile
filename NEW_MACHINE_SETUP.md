# New Machine Setup - Super Simple

**Copy this file to your new machine and follow these 4 steps.**

---

## Step 1: Clone Your Config Repos (2 commands)

```bash
# Your .env sync repo
git clone git@github.com:sytaylor/secret-env-sync.git ~/secret-env-sync

# Your profile repo (if you create one, or just clone one project that has the profile)
git clone git@github.com:sytaylor/email-assistant.git ~/email-assistant
```

---

## Step 2: Sync Your Environment Files (1 command)

```bash
cd ~/secret-env-sync
./sync-simple.sh pull
```

**That's it!** All your .env files are now synced to every project.

---

## Step 3: Copy Your Profile (3 commands)

```bash
# Copy profile files to home directory
cp ~/email-assistant/security_audit.py ~/
cd ~/
python3 security_audit.py
```

This generates your full profile. Alternatively, just copy these from your old machine:

```bash
# On OLD machine:
cd ~
tar -czf simon-profile.tar.gz claude_profile.json SIMON_PROFILE.md RECOMMENDED_SKILLS.md CLAUDE_ORCHESTRATOR_README.md

# Transfer simon-profile.tar.gz to new machine, then:
# On NEW machine:
cd ~
tar -xzf simon-profile.tar.gz
```

---

## Step 4: Set Up Claude Auto-Loading (3 commands)

```bash
mkdir -p ~/.claude/profile ~/.claude/skills ~/.claude/hooks

# Create the auto-loader
cat > ~/.claude/profile/SIMON_PROFILE_LOADER.md << 'EOF'
# Simon's Profile

Load from: `/Users/simontaylor/claude_profile.json`

**Preferences:**
- Frontend: React + TypeScript
- Backend: Python
- Full-Stack: Next.js
- Documentation: Detailed, step-by-step
- Security: High priority

**Env Sync:** `cd ~/secret-env-sync && ./sync-simple.sh pull`
EOF

# Symlink to home
ln -sf ~/.claude/profile/SIMON_PROFILE_LOADER.md ~/CLAUDE.md
```

---

## DONE! 🎉

Your new machine now has:
- ✅ All your .env files synced
- ✅ Your Claude profile loaded
- ✅ Auto-loading for all Claude sessions

---

## Optional: Install Skills & Hooks

### Security Scanner

```bash
mkdir -p ~/.claude/skills/security-scanner
cd ~/.claude/skills/security-scanner

# Download from your profile repo or copy from old machine
# Or pull from email-assistant repo (it has the scripts)
```

### GitHub Sync

```bash
mkdir -p ~/.claude/skills/github-sync
# Copy files from old machine ~/.claude/skills/github-sync/
```

### Install Pre-Commit Hooks

```bash
# This adds security scanning to all your projects
~/.claude/install-hooks.sh
```

---

## Daily Workflow on New Machine

### Morning (Pull Latest .env Files)

```bash
cd ~/secret-env-sync
./sync-simple.sh pull
```

### Evening (Push Any .env Changes)

```bash
cd ~/secret-env-sync
./sync-simple.sh push
```

---

## Super Quick Setup (Alternative - Copy Everything)

If you have access to your old machine:

### On OLD Machine:

```bash
cd ~
tar -czf claude-complete-setup.tar.gz \
  claude_profile.json \
  SIMON_PROFILE.md \
  RECOMMENDED_SKILLS.md \
  CLAUDE_ORCHESTRATOR_README.md \
  CLAUDE.md \
  .claude/

# This creates one file with EVERYTHING
# Transfer claude-complete-setup.tar.gz to new machine
```

### On NEW Machine:

```bash
cd ~
tar -xzf claude-complete-setup.tar.gz

# Then just sync .env files
git clone git@github.com:sytaylor/secret-env-sync.git ~/secret-env-sync
cd ~/secret-env-sync
./sync-simple.sh pull
```

**Done in 30 seconds!**

---

## Files You Need

### Essential (4 files)
1. `claude_profile.json` - Your preferences
2. `secret-env-sync/` - Your .env files (git repo)
3. `~/.claude/profile/SIMON_PROFILE_LOADER.md` - Auto-loader
4. `CLAUDE.md` - Symlink to auto-loader

### Optional (Nice to have)
5. `SIMON_PROFILE.md` - Human-readable profile
6. `~/.claude/skills/` - Your custom skills
7. `~/.claude/hooks/` - Auto-run hooks

---

## Troubleshooting

### Profile not loading?

```bash
# Check file exists
ls -la ~/claude_profile.json

# If missing, regenerate:
cd ~/email-assistant
python3 security_audit.py
```

### .env files not syncing?

```bash
# Check repo exists
ls -la ~/secret-env-sync/

# If missing:
git clone git@github.com:sytaylor/secret-env-sync.git ~/secret-env-sync
```

### Skills not working?

```bash
# Check directory exists
ls -la ~/.claude/skills/

# Copy from old machine or re-download
```

---

## What Goes Where

```
~/ (Your home directory)
├── claude_profile.json           # Your preferences (auto-generated or copied)
├── SIMON_PROFILE.md              # Human-readable profile
├── CLAUDE.md                     # Symlink to auto-loader
├── secret-env-sync/              # Git repo with your .env files
│   ├── sync-simple.sh           # Pull/push command
│   └── env-files/               # Your encrypted or plaintext .env files
└── .claude/                      # Claude Code config
    ├── profile/
    │   └── SIMON_PROFILE_LOADER.md  # Auto-loads in every session
    ├── skills/
    │   ├── security-scanner/     # Scan for secrets
    │   └── github-sync/          # Check GitHub sync status
    └── hooks/
        ├── startup.sh            # Runs on Claude startup
        └── pre-commit.sh         # Runs before git commits
```

---

## Summary

### Minimal Setup (5 minutes)

1. Clone `secret-env-sync` repo
2. Run `./sync-simple.sh pull`
3. Copy your `claude_profile.json`
4. Create `CLAUDE.md` symlink

### Full Setup (10 minutes)

All of the above PLUS:
5. Copy `.claude/` directory
6. Install hooks with `~/.claude/install-hooks.sh`

### Ultra-Quick Setup (1 minute)

1. Extract `claude-complete-setup.tar.gz` on new machine
2. Clone and pull from `secret-env-sync`

---

**You're now ready to work on any machine with zero setup overhead!**
