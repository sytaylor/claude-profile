# Mobile Quickstart - Zero Authentication

**For Claude Code on mobile/web. No tokens, no SSH keys, no setup!**

---

## ✅ Super Simple (3 Commands)

```bash
# 1. Clone your PUBLIC profile (no auth needed!)
git clone https://github.com/sytaylor/claude-profile.git ~/claude-profile

# 2. Link it so Claude loads it
ln -sf ~/claude-profile/CLAUDE.md ~/CLAUDE.md

# 3. Done! Check it worked
cat ~/CLAUDE.md
```

**That's it!** Claude now has all your preferences.

---

## What This Gives You on Mobile

✅ Claude knows your tech stack (React, TypeScript, Python)
✅ Claude uses your documentation style
✅ Claude applies your security practices
✅ All your project patterns available
✅ Custom skills available

❌ No .env files (you don't need them for most work)

---

## When You Need .env Files on Mobile

**99% of the time you DON'T need them** - you're just reading/writing code with Claude.

**When you DO need them** (running code on mobile):

### Option 1: GitHub Personal Access Token

1. Create token: https://github.com/settings/tokens
   - Click "Generate new token (classic)"
   - Check "repo" scope
   - Copy the token (starts with `ghp_`)

2. Clone secret-env-sync with token:
```bash
TOKEN="ghp_your_token_here"
git clone https://$TOKEN@github.com/sytaylor/secret-env-sync.git ~/secret-env-sync
cd ~/secret-env-sync
./sync-simple.sh pull
```

### Option 2: Manual Copy (Easiest)

Just copy the specific .env file you need:

```bash
# Get the raw file from GitHub using your token
TOKEN="ghp_your_token_here"
PROJECT="email-assistant"

curl -H "Authorization: token $TOKEN" \
     -H "Accept: application/vnd.github.v3.raw" \
     -o .env \
     "https://api.github.com/repos/sytaylor/secret-env-sync/contents/env-files/$PROJECT/.env"
```

---

## What's Public vs Private

### Public Repo: `claude-profile` ✅
**URL:** https://github.com/sytaylor/claude-profile

**Contains:**
- Your preferences (React, Python, etc.)
- Documentation patterns
- Custom skills
- Security best practices

**No authentication needed!** Clone from anywhere.

### Private Repo: `secret-env-sync` 🔒
**URL:** https://github.com/sytaylor/secret-env-sync (private)

**Contains:**
- Your .env files with API keys
- Real secrets

**Authentication needed!** Use token or SSH.

---

## Typical Mobile Usage

### Scenario 1: Discussing Code with Claude (Most Common)

```bash
# Just clone the public profile
git clone https://github.com/sytaylor/claude-profile.git ~/claude-profile
ln -sf ~/claude-profile/CLAUDE.md ~/CLAUDE.md

# Talk to Claude - it knows your preferences
# No .env files needed
```

### Scenario 2: Actually Running Code on Mobile (Rare)

```bash
# Clone profile first (public)
git clone https://github.com/sytaylor/claude-profile.git ~/claude-profile
ln -sf ~/claude-profile/CLAUDE.md ~/CLAUDE.md

# Then get the .env file you need (requires token)
TOKEN="ghp_your_token"
git clone https://$TOKEN@github.com/sytaylor/secret-env-sync.git ~/secret-env-sync
cd ~/secret-env-sync
./sync-simple.sh pull
```

---

## Complete Mobile Setup

### First Time Setup

```bash
# 1. Clone public profile (works everywhere!)
git clone https://github.com/sytaylor/claude-profile.git ~/claude-profile

# 2. Link it
ln -sf ~/claude-profile/CLAUDE.md ~/CLAUDE.md

# 3. Verify
ls -la ~/CLAUDE.md
cat ~/CLAUDE.md
```

### Every Session After That

```bash
# Pull latest updates (if any)
cd ~/claude-profile
git pull

# That's it! Profile is loaded
```

---

## GitHub Token Setup (Only If You Need .env Files)

### Create Token Once

1. Go to: https://github.com/settings/tokens/new
2. Note: `claude-mobile`
3. Expiration: `No expiration` (or 90 days, your choice)
4. Scopes: Check `repo`
5. Generate and COPY the token

### Use Token

```bash
# Clone with token
git clone https://YOUR_TOKEN@github.com/sytaylor/secret-env-sync.git

# Or add to existing clone
cd ~/secret-env-sync
git remote set-url origin https://YOUR_TOKEN@github.com/sytaylor/secret-env-sync.git
```

### Save Token (Optional)

```bash
# Save token to a file for easy reuse (BE CAREFUL - this is a secret!)
echo "export GITHUB_TOKEN=ghp_your_token_here" >> ~/.bashrc
source ~/.bashrc

# Then use it like:
git clone https://$GITHUB_TOKEN@github.com/sytaylor/secret-env-sync.git
```

---

## Comparison

| Method | Auth Required | Use Case |
|--------|---------------|----------|
| **Public profile** | ❌ No | Reading/writing code with Claude (99% of time) |
| **Private secrets** | ✅ Yes (token) | Running code with real API keys |

---

## Test It Now

```bash
# Test public profile (should work immediately)
git clone https://github.com/sytaylor/claude-profile.git /tmp/test-profile
ls -la /tmp/test-profile/
# Should see all your files!

# Clean up
rm -rf /tmp/test-profile
```

---

## Summary

**Mobile Claude Setup:**

1. Clone public profile: `git clone https://github.com/sytaylor/claude-profile.git ~/claude-profile`
2. Link it: `ln -sf ~/claude-profile/CLAUDE.md ~/CLAUDE.md`
3. **Done!**

**When you need .env files:**
- Create GitHub token once: https://github.com/settings/tokens
- Clone private repo with token: `git clone https://TOKEN@github.com/sytaylor/secret-env-sync.git`

**99% of the time, you only need step 1-2!**

---

## Your Repos

- 📖 **Public profile:** https://github.com/sytaylor/claude-profile (no auth)
- 🔒 **Private secrets:** https://github.com/sytaylor/secret-env-sync (requires auth)
- 💻 **Your projects:** Various other repos

---

**Questions? Everything is in the public repo's README!**
