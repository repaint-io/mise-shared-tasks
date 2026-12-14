# shellcheck shell=bash
# Version-control helpers for the release tasks. Projects checked out with
# jujutsu (a .jj directory at the project root) use jj; everything else uses git.

vcs_project_root() {
  printf '%s\n' "${MISE_PROJECT_ROOT:-$PWD}"
}

vcs_is_jj() {
  [ -d "$(vcs_project_root)/.jj" ]
}

# Prints the commit id the named branch (jj bookmark) points at.
vcs_branch_commit() {
  if vcs_is_jj; then
    jj log --no-graph -r "$1" -T commit_id
  else
    git rev-parse --verify "refs/heads/$1^{commit}"
  fi
}

# Prints the commit a release is cut from: the working copy's parent in jj,
# HEAD in git.
vcs_release_commit() {
  if vcs_is_jj; then
    jj log --no-graph -r @- -T commit_id
  else
    git rev-parse --verify "HEAD^{commit}"
  fi
}

# Moves the named branch (jj bookmark) back to a commit, if it has moved.
vcs_reset_branch() {
  local branch="$1" commit="$2"
  if [ "$(vcs_branch_commit "$branch")" = "$commit" ]; then
    return 0
  fi
  if vcs_is_jj; then
    jj bookmark set "$branch" -r "$commit"
  else
    git branch -f "$branch" "$commit"
  fi
}

vcs_push_branch() {
  if vcs_is_jj; then
    jj git push -b "$1"
  else
    git push origin "refs/heads/$1:refs/heads/$1"
  fi
}
