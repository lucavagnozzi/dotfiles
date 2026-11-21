#!/usr/bin/env bash
# PreToolUse (Bash): blocks dangerous commands, whatever the permission mode.
# Unlike permission deny rules (prefix match), this checks the whole command,
# so it also catches variants (rm -fr, find -delete, cd x && rm -rf ...).
# Exit 2 = block; the stderr message goes back to Claude.

CMD=$(jq -r '.tool_input.command // empty')
[[ -n "$CMD" ]] || exit 0

block() {
  echo "Blocked by guard-bash: $1. If it is really needed, ask Luca to run it himself." >&2
  exit 2
}

# Destructive deletes
grep -qE '(^|[;&|[:space:]])rm([[:space:]]+-[a-zA-Z]+)*[[:space:]]+(-[a-zA-Z]*[rR]|--recursive)' <<<"$CMD" &&
  block "recursive rm"
grep -qE 'find[[:space:]].*(-delete|-exec[[:space:]]+rm)' <<<"$CMD" && block "find with -delete / -exec rm"

# Git history rewrites and data loss
grep -qE 'git[[:space:]]+push[[:space:]](.*[[:space:]])?(-f|--force|--force-with-lease)([[:space:]=]|$)' <<<"$CMD" &&
  block "git force push"
grep -qE 'git[[:space:]]+reset[[:space:]].*--hard' <<<"$CMD" && block "git reset --hard"
grep -qE 'git[[:space:]]+clean[[:space:]]+-[a-zA-Z]*f' <<<"$CMD" && block "git clean -f"

# Infrastructure
grep -qE 'terraform[[:space:]]+(apply|destroy)' <<<"$CMD" && block "terraform apply/destroy"
grep -qE 'kubectl[[:space:]](.*[[:space:]])?(delete|drain)([[:space:]]|$)' <<<"$CMD" && block "kubectl delete/drain"
grep -qE 'helm[[:space:]]+(uninstall|delete)' <<<"$CMD" && block "helm uninstall"
grep -qE 'docker[[:space:]]+(system|volume)[[:space:]]+prune' <<<"$CMD" && block "docker prune"

# Databases
grep -qiE '(drop[[:space:]]+(database|table)|truncate[[:space:]]+table)' <<<"$CMD" && block "DROP/TRUNCATE"

# Secrets read through the shell (Read() deny rules don't cover cat/less/grep)
# (.env.example / .env.dist / .env.sample templates are allowed)
CLEAN=$(sed -E 's/\.env\.(example|dist|sample)//g' <<<"$CMD")
grep -qE '(cat|less|more|head|tail|grep|bat)[[:space:]].*(\.env([.[:space:]"'"'"']|$)|app/etc/env\.php)' <<<"$CLEAN" &&
  block "reading secrets files (.env, app/etc/env.php)"

exit 0
