#!/usr/bin/env bash
# PreToolUse(Bash) hook: block `git commit` until the staged changes have passed
# a security review. The security-review skill records approval by writing the
# hash of the staged diff to .claude/.security-review-ok. This hook recomputes
# that hash and only allows the commit when it matches.
#
# Exit 0 -> allow the tool call. Exit 2 -> block, and feed stderr back to Claude.
set -euo pipefail

input=$(cat)

# Only act on git commit invocations. Detect on the raw payload to avoid a
# hard dependency on jq/python for JSON parsing.
if ! printf '%s' "$input" | grep -Eq 'git[[:space:]]+commit'; then
  exit 0
fi

project_dir="${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}"

# Not a git repo? Let git itself deal with it.
if ! git -C "$project_dir" rev-parse --git-dir >/dev/null 2>&1; then
  exit 0
fi

hash_staged() {
  if command -v shasum >/dev/null 2>&1; then
    git -C "$project_dir" diff --cached --binary 2>/dev/null | shasum -a 256 | awk '{print $1}'
  else
    git -C "$project_dir" diff --cached --binary 2>/dev/null | sha256sum | awk '{print $1}'
  fi
}

staged_hash=$(hash_staged)

# Nothing staged (e.g. plain `--amend` with no new staged content): defer to git.
if [ -z "$staged_hash" ] || [ "$staged_hash" = "$(printf '' | { command -v shasum >/dev/null 2>&1 && shasum -a 256 || sha256sum; } | awk '{print $1}')" ]; then
  exit 0
fi

marker="$project_dir/.claude/.security-review-ok"

if [ -f "$marker" ] && [ "$(cat "$marker" 2>/dev/null)" = "$staged_hash" ]; then
  exit 0
fi

cat >&2 <<EOF
SECURITY REVIEW REQUIRED before this commit.

The staged changes have not passed a security review, or they changed since the
last one. Do not retry the commit yet.

Run the "security-review" skill now. It will review the staged diff
(git diff --cached) for: hardcoded secrets, injection (command/SQL/XSS), auth and
authorization gaps, SSRF, path traversal, unsafe deserialization, and leaked
credentials. Fix any Critical/High findings, then record approval:

  git diff --cached --binary | { command -v shasum >/dev/null && shasum -a 256 || sha256sum; } | awk '{print \$1}' > "$marker"

Then retry the commit. Do not write the marker without actually performing the review.
EOF
exit 2
