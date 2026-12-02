---
name: git-merge-sync
description: Use when a git feature branch needs to incorporate a newer upstream base branch with a merge commit instead of rebasing
---

# git-merge-sync

## Overview

Safely sync the current feature branch with latest `origin/{base_branch}` using `git merge`, deliberate conflict handling, a local backup ref, and a normal push.

Core principle: **merge sync preserves history; do not force-push unless the human explicitly asks for a separate history rewrite.**

## Hard Rules

- Operate on the current branch only. Do not create or switch feature branches unless explicitly asked.
- Before branch-advancing commands, print the exact command and wait for confirmation:
  - `git merge ...`
  - `git merge --continue`
  - destructive recovery commands such as `git reset --hard ...`
- Create a local annotated backup tag before merging. Do not push backup refs unless explicitly asked.
- Use normal `git push` after a merge. Never use `--force` or `--force-with-lease` for merge sync unless the task has changed into an explicit history rewrite.
- If conflict intent is ambiguous, stop and ask a targeted question. Do not invent product behavior.

## Workflow

### 1) Identify branch and base

```bash
git branch --show-current
git fetch origin
```

Determine the base branch:

- If the user provided one, use it.
- Otherwise try GitHub default branch:

```bash
gh repo view --json defaultBranchRef --jq '.defaultBranchRef.name'
```

- If `gh` is unavailable or unauthenticated, use remote metadata:

```bash
git remote show origin | sed -n '/HEAD branch/s/.*: //p'
```

### 2) Preflight safety checks

```bash
git status
git rev-parse --abbrev-ref --symbolic-full-name @{u}
```

Stop and ask if:

- The working tree is dirty.
- A merge/rebase/cherry-pick/revert is already in progress.
- The branch has no upstream and the intended remote branch is unclear.

Record the current remote branch state if it exists:

```bash
git rev-parse origin/{branch_name}
```

If the remote branch does not exist, note that this is a first push.

### 3) Create local backup tag

```bash
git tag -a {branch_name}-merge-backup-$(date +%Y%m%d-%H%M%S) -m "pre-merge backup" HEAD
```

Record the tag name as `{backup_ref}`.

### 4) Confirm and run merge

Print the exact command and wait for confirmation:

```bash
git merge origin/{base_branch}
```

If Git reports “Already up to date”, skip to verification.

## Conflict Handling Loop

When conflicts occur:

1. Inspect state:

```bash
git status
git diff
```

2. For each conflicted file:
   - Read the surrounding code and understand both sides.
   - Prefer minimal, mechanical resolutions.
   - Keep base-branch changes unless the feature branch deliberately supersedes them.
   - Regenerate generated files or lockfiles when appropriate instead of hand-editing.
   - If intent is unclear, ask one targeted question and wait.

3. Remember merge side labels:
   - During merge, `ours` means the current feature branch.
   - During merge, `theirs` means the incoming base branch, `origin/{base_branch}`.
   - Do not use `git checkout --ours/--theirs` unless you have confirmed which side is intended.

4. Before continuing, verify the staged resolution:

```bash
git add {resolved_files}
git diff --cached
git diff --cached --check
```

Ensure conflict markers are gone:

```bash
! grep -R "<<<<<<<\|=======\|>>>>>>>" -- {resolved_files}
```

5. Continue. Because this creates the merge commit, print the exact command and wait for confirmation:

```bash
git merge --continue
```

If the resolution is too risky or unclear, stop and ask. Prefer `git merge --abort` over destructive resets if backing out is needed; show the command first if asking the human to approve recovery.

## Post-Merge Verification

Show the resulting commit range:

```bash
git log --oneline --decorate origin/{base_branch}..HEAD
```

Run appropriate repo checks when available, for example typecheck, lint, or focused tests.

## Push

Inspect tracking state:

```bash
git status -sb
git rev-parse --abbrev-ref --symbolic-full-name @{u}
```

If this branch already tracks the intended remote branch:

```bash
git push
```

If this is the first push for the branch:

```bash
git push -u origin HEAD:{branch_name}
```

If push is rejected because the remote moved, fetch and inspect before deciding whether to merge the remote branch or ask the human. Do not force-push as part of merge sync.

## Recovery

Use `{backup_ref}` to inspect or restore the pre-merge state if needed:

```bash
git show {backup_ref}
```

Do not run destructive recovery commands such as `git reset --hard {backup_ref}` unless the human explicitly confirms after seeing the exact command.

## Common Mistakes

| Mistake | Safer behavior |
| --- | --- |
| Merging with dirty worktree | Stop and ask whether to stash, commit, or cancel |
| Assuming default base branch | Detect it or ask |
| Creating a backup branch only | Create a local annotated backup tag |
| Using force push after a merge | Use normal `git push`; investigate rejected pushes |
| Guessing conflict intent | Ask a targeted question |
| Confusing rebase and merge side labels | In merge, `ours` is current branch and `theirs` is incoming base |
| Continuing after staging conflicts | Review `git diff --cached` and check for conflict markers |
