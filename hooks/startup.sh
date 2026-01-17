#!/bin/bash
# Auto-load Simon's profile on Claude startup

echo ""
echo "👋 Loading Simon's profile..."

# Check profile exists
if [ -f "/Users/simontaylor/claude_profile.json" ]; then
    echo "✅ Profile loaded from: /Users/simontaylor/claude_profile.json"
else
    echo "⚠️  Profile not found - run setup on this machine"
fi

# Quick sync check (weekly)
SYNC_MARKER="/Users/simontaylor/.last_github_sync"
if [ ! -f "$SYNC_MARKER" ] || [ $(find "$SYNC_MARKER" -mtime +7 -print 2>/dev/null) ]; then
    echo ""
    echo "📅 Weekly sync reminder:"
    echo "   Run: cd ~/secret-env-sync && ./sync-simple.sh pull"
    touch "$SYNC_MARKER"
fi

echo ""
