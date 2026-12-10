#!/usr/bin/env bash
# PreToolUse (Bash): block commands that target gitlab-org/security unless the
# current branch starts with "security-".
set -uo pipefail

input=$(cat)
cmd=$(jq -r '.tool_input.command // ""' <<<"$input")
cwd=$(jq -r '.cwd // ""' <<<"$input")
[ -n "$cwd" ] || cwd=$PWD

branch=$(git -C "$cwd" branch --show-current 2>/dev/null || true)
case "$branch" in security-*) exit 0 ;; esac

deny() {
  jq -n --arg r "$1 Current branch: '${branch:-none}'. Security targets are allowed only on branches that start with 'security-'." \
    '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "deny", permissionDecisionReason: $r}}'
  exit 0
}

# Read-only Orbit commands may name the security project.
if grep -qE '^[[:space:]]*glab orbit ' <<<"$cmd"; then
  exit 0
fi

if grep -qE '(^|[;&|[:space:]])git([[:space:]]+-C[[:space:]]+[^[:space:]]+)?[[:space:]]+push([[:space:]]+-[^[:space:]]+)*[[:space:]]+security([[:space:]]|$)' <<<"$cmd"; then
  deny "Blocked: git push to the 'security' remote."
fi

if grep -qiE 'gitlab-org(/|%2f)security' <<<"$cmd"; then
  deny "Blocked: the command targets gitlab-org/security."
fi

# glab picks the source project from git remotes; in a repo with a security
# remote, require an explicit --head so it cannot pick that remote.
if grep -qE '(^|[;&|[:space:]])glab[[:space:]]+mr[[:space:]]+create([[:space:]]|$)' <<<"$cmd" &&
  ! grep -qE '(^|[[:space:]])(--head|-H)([[:space:]=]|$)' <<<"$cmd" &&
  git -C "$cwd" remote -v 2>/dev/null | grep -qi 'gitlab-org/security'; then
  deny "Blocked: 'glab mr create' without --head in a repo with a security remote. Add --head gitlab-org/gitlab."
fi

exit 0
