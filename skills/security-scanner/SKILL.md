# Security Scanner Skill

Automatically scans for sensitive data (API keys, tokens, passwords) before commits.

## Usage

```bash
# Scan current directory
/scan

# Scan specific file
/scan path/to/file.js

# Scan git diff (pre-commit)
/scan --pre-commit

# Fix common issues automatically
/scan --fix
```

## What It Scans For

- API keys (OpenAI, Anthropic, AWS, etc.)
- Authentication tokens
- Passwords in code
- Private keys
- Database connection strings
- Email addresses (potential PII)

## Auto-Fix Features

- Adds .env files to .gitignore
- Creates .env.example from .env
- Removes .env from git staging
- Suggests key rotation for exposed secrets

## Integration

Can be run:
- Manually via `/scan`
- As pre-commit hook (automatic)
- In CI/CD pipeline
- Before git push

## Configuration

Uses patterns from `/Users/simontaylor/email-assistant/security_audit.py`
