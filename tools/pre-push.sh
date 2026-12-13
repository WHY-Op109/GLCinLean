#!/usr/bin/env bash
# The pre-push hook: runs the done check (tools/check.sh) before a push that updates `main`, and
# refuses the push when it fails. Install it once per clone; the worktrees of the clone share it.
# The installed hook runs the copy of this script in the checkout that pushes, and refuses the push
# when that copy is missing:
#   printf '#!/bin/sh\nh="$(git rev-parse --show-toplevel)/tools/pre-push.sh"\n[ -x "$h" ] || { echo "pre-push: $h is missing" >&2; exit 1; }\nexec "$h"\n' >"$(git rev-parse --git-common-dir)/hooks/pre-push"
#   chmod +x "$(git rev-parse --git-common-dir)/hooks/pre-push"
# git gives it one line per ref on standard input: <local ref> <local sha> <remote ref> <remote sha>.
# The done check runs on the working tree, so the pushed commit must be the checked-out commit,
# without changes to tracked files.
set -uo pipefail
zero=0000000000000000000000000000000000000000
sha=""
while read -r _local_ref local_sha remote_ref _remote_sha; do
  if [ "$remote_ref" = "refs/heads/main" ] && [ "$local_sha" != "$zero" ]; then
    sha=$local_sha
  fi
done
[ -n "$sha" ] || exit 0

top=$(git rev-parse --show-toplevel)
head=$(git -C "$top" rev-parse HEAD)
if [ "$head" != "$sha" ]; then
  echo "pre-push: the push to main is commit $sha, but this checkout is at $head."
  echo "pre-push: check out the commit to push, or push from the checkout that has it, so that the done check sees it."
  exit 1
fi
if [ -n "$(git -C "$top" status --porcelain)" ]; then
  echo "pre-push: the checkout has uncommitted changes or new files that git does not ignore:"
  git -C "$top" status --short | head -20
  echo "pre-push: commit, stash or delete them, so that the done check sees exactly the pushed commit."
  exit 1
fi
# In a linked worktree git sets GIT_DIR for the hook, and with it the git commands that Lake runs in the
# folders of the packages change this repository instead.
unset $(git rev-parse --local-env-vars)
echo "pre-push: running the done check (tools/check.sh) before the push to main"
if ! "$top/tools/check.sh"; then
  echo "pre-push: the done check fails, so the push to main is refused. Fix the failures above, commit, and push again."
  exit 1
fi
