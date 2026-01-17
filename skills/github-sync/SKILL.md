# GitHub Sync Monitor Skill

Ensures all projects are backed up to GitHub and synced.

## Usage

```bash
# Check all projects
/sync

# Show detailed status
/sync --status

# Create GitHub remote for current project
/sync --create-remote

# Push all unpushed commits
/sync --push-all
```

## What It Checks

- Projects without GitHub remotes
- Uncommitted changes
- Unpushed commits
- Last push date
- Repo sync status

## Auto-Actions

- Creates GitHub remotes for projects without them
- Pushes local commits
- Alerts on projects needing attention

## Dashboard Output

```
GitHub Sync Status:

✅ email-assistant (synced, last push: 2 hours ago)
✅ brainfood-app (synced, last push: 1 day ago)
⚠️  my-new-project (3 unpushed commits)
❌ another-project (NO GITHUB REMOTE)

Summary: 12/14 synced, 2 need attention
```
