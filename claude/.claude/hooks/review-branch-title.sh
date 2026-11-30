#!/usr/bin/env bash
# UserPromptSubmit hook: title the session after the MR under review.
#   /review-branch [level] <mr>  -> "Review: <MR title>"
#   /re-review <mr>              -> "Re-review: <MR title>"
#   /db-review <mr>              -> "DB review: <MR title>"
set -uo pipefail

prompt=$(jq -r '.prompt // ""')
[[ $prompt =~ ^[[:space:]]*/(review-branch|re-review|db-review)[[:space:]]+(.*)$ ]] || exit 0

case ${BASH_REMATCH[1]} in
  review-branch) prefix="Review" ;;
  re-review)     prefix="Re-review" ;;
  db-review)     prefix="DB review" ;;
esac

mr=""
for arg in ${BASH_REMATCH[2]}; do
  case $arg in
    low|medium|high|xhigh|max) ;;
    *) mr=$arg; break ;;
  esac
done
[[ -n $mr ]] || exit 0

title=$(glab mr view "$mr" -F json 2>/dev/null | jq -r '.title // empty')
[[ -n $title ]] || title="!${mr##*/}"

jq -n --arg t "$prefix: $title" \
  '{hookSpecificOutput: {hookEventName: "UserPromptSubmit", sessionTitle: $t}}'
