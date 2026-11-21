#!/usr/bin/env bash
# PostToolUse (Edit|Write): formats the file Claude just edited.
#   *.dart → dart format
#   *.php  → phpcbf (Magento2 standard): via bin/phpcbf in Mark Shust projects,
#            via vendor/bin/phpcbf in standalone modules
# Always exits 0: formatting must never block Claude.

FILE=$(jq -r '.tool_input.file_path // empty')
[[ -n "$FILE" && -f "$FILE" ]] || exit 0

# Walks up from the file's folder to find the first directory containing $1
find_up() {
  local dir
  dir=$(dirname "$FILE")
  while [[ "$dir" != "/" ]]; do
    [[ -e "$dir/$1" ]] && { echo "$dir"; return 0; }
    dir=$(dirname "$dir")
  done
  return 1
}

case "$FILE" in
  *.dart)
    command -v dart >/dev/null && dart format "$FILE" >/dev/null 2>&1
    ;;
  *.php|*.phtml)
    if root=$(find_up "bin/phpcbf") && [[ "$FILE" == "$root/src/"* ]]; then
      # Mark Shust: phpcbf runs in the container, path relative to src/
      (cd "$root" && bin/phpcbf "${FILE#"$root/src/"}" >/dev/null 2>&1)
    elif root=$(find_up "vendor/bin/phpcbf"); then
      # Standalone module with composer dev dependencies installed
      (cd "$root" && vendor/bin/phpcbf --standard=Magento2 "$FILE" >/dev/null 2>&1)
    fi
    ;;
esac

exit 0
