#!/bin/bash
set -u

# Stop hook: remind the assistant to run the user's completion/review/commit
# workflow whenever the current repo still has uncommitted changes.

if ! command -v git >/dev/null 2>&1; then
  exit 0
fi

repo_root=$(git rev-parse --show-toplevel 2>/dev/null) || exit 0
cd "$repo_root" || exit 0

status=$(git status --porcelain=v1 2>/dev/null)
[ -z "$status" ] && exit 0

cat >&2 <<'EOF'

COMPLETION WORKFLOW GUARD

The working tree contains uncommitted changes. Check which changes belong
to this task. Follow the shared Verification and Review and Version Control
instructions. After a positive review of changes eligible for commit,
summarize the task changes and offer exactly these choices:

1. `Commit only` — Create focused commits. Do not push.
2. `Commit and push` — Create focused commits and push to the configured remote.

Do not reuse an earlier commit decision for this task.

Current git status:
EOF

printf '%s\n' "$status" >&2
exit 0
