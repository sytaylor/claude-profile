#!/bin/bash
# GitHub Sync Monitor

set -e

MODE="${1:---status}"

echo "🔄 GitHub Sync Monitor"
echo ""

if [ "$MODE" = "--create-remote" ]; then
    # Create remote for current project
    if [ ! -d ".git" ]; then
        echo "❌ Not a git repository"
        exit 1
    fi
    
    # Check if remote exists
    if git remote get-url origin 2>/dev/null; then
        echo "✅ GitHub remote already exists:"
        git remote get-url origin
        exit 0
    fi
    
    # Get project name
    project_name=$(basename "$PWD")
    
    echo "Creating GitHub repo: $project_name"
    gh repo create "$project_name" --private --source=. --remote=origin --push
    
    echo "✅ Created and pushed to GitHub!"

elif [ "$MODE" = "--push-all" ]; then
    echo "Pushing all repos with unpushed commits..."
    echo ""
    
    # Find all git repos
    find /Users/simontaylor -type d -name ".git" -maxdepth 3 2>/dev/null | while read git_dir; do
        repo_dir=$(dirname "$git_dir")
        cd "$repo_dir"
        
        # Check for unpushed commits
        if git log @{u}.. 2>/dev/null | grep -q .; then
            echo "📤 Pushing: $(basename "$repo_dir")"
            git push
        fi
    done
    
    echo ""
    echo "✅ All repos synced!"

else
    # Status check
    echo "Checking all projects..."
    echo ""
    
    synced=0
    needs_attention=0
    total=0
    
    # Find all git repos in common locations
    for repo_dir in /Users/simontaylor/*/; do
        if [ -d "$repo_dir/.git" ]; then
            cd "$repo_dir"
            project_name=$(basename "$repo_dir")
            total=$((total + 1))
            
            # Check for remote
            if ! git remote get-url origin 2>/dev/null; then
                echo "❌ $project_name - NO GITHUB REMOTE"
                needs_attention=$((needs_attention + 1))
                continue
            fi
            
            # Check for uncommitted changes
            if ! git diff-index --quiet HEAD -- 2>/dev/null; then
                echo "⚠️  $project_name - uncommitted changes"
                needs_attention=$((needs_attention + 1))
                continue
            fi
            
            # Check for unpushed commits
            unpushed=$(git log @{u}.. --oneline 2>/dev/null | wc -l | tr -d ' ')
            if [ "$unpushed" -gt 0 ]; then
                echo "⚠️  $project_name - $unpushed unpushed commits"
                needs_attention=$((needs_attention + 1))
                continue
            fi
            
            # All good
            last_push=$(git log -1 --format=%ar 2>/dev/null || echo "unknown")
            echo "✅ $project_name (last push: $last_push)"
            synced=$((synced + 1))
        fi
    done
    
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "Summary: $synced/$total synced, $needs_attention need attention"
    
    if [ $needs_attention -gt 0 ]; then
        echo ""
        echo "Run '/sync --create-remote' in projects without remotes"
        echo "Run '/sync --push-all' to push all unpushed commits"
    fi
fi
