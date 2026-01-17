#!/bin/bash
# Security Scanner Skill Runner

set -e

MODE="${1:---current}"
TARGET="${2:-.}"

echo "🔒 Security Scanner"
echo ""

if [ "$MODE" = "--pre-commit" ]; then
    echo "Scanning staged files..."
    
    # Get staged files
    staged_files=$(git diff --cached --name-only --diff-filter=ACM)
    
    if [ -z "$staged_files" ]; then
        echo "✅ No files staged for commit"
        exit 0
    fi
    
    echo "Files to scan:"
    echo "$staged_files" | sed 's/^/  - /'
    echo ""
    
    # Check for .env files
    if echo "$staged_files" | grep -q "\.env$\|\.env\."; then
        echo "❌ BLOCKED: .env file in staging area"
        echo ""
        echo "Found .env files:"
        echo "$staged_files" | grep "\.env" | sed 's/^/  - /'
        echo ""
        echo "To fix:"
        echo "  git rm --cached .env"
        echo "  echo '.env' >> .gitignore"
        exit 1
    fi
    
    # Scan staged content for secrets
    has_secrets=false
    
    for file in $staged_files; do
        if [ -f "$file" ]; then
            # Check for API keys
            if grep -qiE '(api[_-]?key|apikey)[\s]*[=:]+[\s]*[\'"]?[a-zA-Z0-9_\-]{20,}' "$file"; then
                echo "⚠️  Potential API key in: $file"
                has_secrets=true
            fi
            
            # Check for tokens
            if grep -qE '(sk-|ghp_|gho_)[a-zA-Z0-9]{20,}' "$file"; then
                echo "⚠️  Potential token in: $file"
                has_secrets=true
            fi
            
            # Check for private keys
            if grep -q "BEGIN.*PRIVATE KEY" "$file"; then
                echo "⚠️  Private key in: $file"
                has_secrets=true
            fi
        fi
    done
    
    if [ "$has_secrets" = true ]; then
        echo ""
        echo "❌ BLOCKED: Potential secrets found in staged files"
        echo ""
        echo "Review the warnings above and:"
        echo "1. Move secrets to .env files"
        echo "2. Use environment variables in code"
        echo "3. Add .env to .gitignore"
        echo ""
        echo "Then stage your changes again."
        exit 1
    fi
    
    echo "✅ No secrets detected in staged files"
    exit 0

elif [ "$MODE" = "--fix" ]; then
    echo "Auto-fixing common security issues..."
    echo ""
    
    # Check if .env exists and is tracked by git
    if [ -f ".env" ]; then
        if git ls-files --error-unmatch .env 2>/dev/null; then
            echo "📝 Fixing: .env is tracked by git"
            git rm --cached .env 2>/dev/null || true
            echo "   ✅ Removed .env from git"
        fi
        
        # Add to .gitignore
        if ! grep -q "^\.env$" .gitignore 2>/dev/null; then
            echo ""
            echo ".env" >> .gitignore
            echo ".env.local" >> .gitignore
            echo ".env.*.local" >> .gitignore
            echo "   ✅ Added .env to .gitignore"
        fi
        
        # Create .env.example if it doesn't exist
        if [ ! -f ".env.example" ]; then
            echo "   📝 Creating .env.example..."
            cp .env .env.example
            echo "   ⚠️  IMPORTANT: Edit .env.example to remove real values!"
            echo "   Open .env.example and replace secrets with placeholders"
        fi
    fi
    
    echo ""
    echo "✅ Auto-fix complete!"
    echo ""
    echo "Next steps:"
    echo "1. Review .env.example and replace real values with placeholders"
    echo "2. Commit .gitignore and .env.example"
    echo "3. Rotate any exposed API keys"

else
    echo "Scanning: $TARGET"
    echo ""
    
    # Run full security audit
    if [ -f "/Users/simontaylor/email-assistant/security_audit.py" ]; then
        cd "$(dirname "$TARGET")"
        python3 /Users/simontaylor/email-assistant/security_audit.py 2>/dev/null || {
            # Simple inline scan if audit script unavailable
            echo "Running quick scan..."
            
            # Check for common patterns
            if grep -r -n -iE '(api[_-]?key|apikey)[\s]*[=:]+[\s]*[\'"]?[a-zA-Z0-9_\-]{20,}' "$TARGET" 2>/dev/null | head -20; then
                echo ""
                echo "⚠️  Potential API keys found (showing first 20)"
            else
                echo "✅ No obvious API keys found"
            fi
            
            if grep -r -n -E '(sk-|ghp_|gho_)[a-zA-Z0-9]{30,}' "$TARGET" 2>/dev/null | head -10; then
                echo ""
                echo "⚠️  Potential tokens found"
            fi
        }
    else
        echo "❌ Security audit script not found"
        echo "Expected: /Users/simontaylor/email-assistant/security_audit.py"
        exit 1
    fi
fi
