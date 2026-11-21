#!/usr/bin/env bash
# Notification: macOS notification when Claude needs you.
# Shows the project name and why (permission request or waiting for input).

INPUT=$(cat)
TYPE=$(jq -r '.notification_type // empty' <<<"$INPUT")
PROJECT=$(basename "$(jq -r '.cwd // empty' <<<"$INPUT")")

case "$TYPE" in
  permission_prompt) MSG="Needs your approval" ;;
  idle_prompt)       MSG="Waiting for your input" ;;
  *)                 MSG=$(jq -r '.message // "Needs your attention"' <<<"$INPUT") ;;
esac

# Escape double quotes for AppleScript
MSG=${MSG//\"/\\\"}
PROJECT=${PROJECT//\"/\\\"}

osascript -e "display notification \"$MSG\" with title \"Claude Code\" subtitle \"$PROJECT\" sound name \"Glass\"" 2>/dev/null
exit 0
