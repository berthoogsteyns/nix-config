---
name: git-rebase-sync
description: Use when a git feature branch needs to be updated onto a newer upstream base branch and the branch history may be rewritten
---

# git-rebase-sync

## Overview

Safely sync the current feature branch onto the latest `origin/{base_branch}` with `git rebase`, deliberate conflict handling, a local backup ref, and safe pushing.

Core principle: **history-rewriting commands require explicit human confirmation after showing the exact command.**

## Hard Rules

- Operate on the current branch only. Do not create or switch feature branches unless explicitly asked.
- Before any history-rewriting command, print the exact command and wait for confirmation:
  - `git rebase ...`
  - `git push --force-with-lease...`
  - destructive recovery commands such as `git reset --hard ...`
- Create a local annotated backup tag before rebasing. Do not push backup refs unless explicitly asked.
- Prefer `git push --force-with-lease`; never use plain `--force`.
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
- A merge/rebase/cherry-pick/revert is in progress.
- The branch has no upstream and the intended remote branch is unclear.

Record the current remote branch state if it exists:

```bash
git rev-parse origin/{branch_name}
```

Save this as `{old_remote_sha}` for explicit lease pushing. If the remote branch does not exist, note that this is a first push and no force push is needed.

### 3) Create local backup tag

```bash
git tag -a {branch_name}-rebase-backup-$(date +%Y%m%d-%H%M%S) -m "pre-rebase backup" HEAD
```

Record the tag name as `{backup_ref}`.

### 4) Choose rebase mode

Check for merge commits on the feature branch:

```bash
git rev-list --count --merges origin/{base_branch}..HEAD
```

If merge commits exist, ask whether to preserve them with `--rebase-merges` or flatten them with a plain rebase.

### 5) Confirm and run rebase

Print the exact command and wait for confirmation:

```bash
git rebase origin/{base_branch}
```

or, when preserving merges:

```bash
git rebase --rebase-merges origin/{base_branch}
```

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
   - Keep upstream changes unless the feature branch deliberately supersedes them.
   - Regenerate generated files or lockfiles when appropriate instead of hand-editing.
   - If intent is unclear, ask one targeted question and wait.

3. Remember rebase side labels are counterintuitive:
   - During rebase, `ours` usually means the upstream/base side.
   - During rebase, `theirs` usually means the feature commit being replayed.
   - Do not use `git checkout --ours/--theirs` unless you have confirmed which side is intended.

4. Before continuing, verify the staged resolution:

```bash
git add {resolved_files}
git diff --cached
git diff --cached --check
```

Also ensure conflict markers are gone:

```bash
! grep -R "<<<<<<<\|=======\|>>>>>>>" -- {resolved_files}
```

5. Continue. Because this advances the rebase, print the exact command and wait for confirmation:

```bash
git rebase --continue
```

If the resolution is too risky or unclear, stop and ask. Prefer `git rebase --abort` over destructive resets if backing out is needed; show the command first if asking the human to approve recovery.

## Post-Rebase Verification

Show the rebased commit range:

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

If the remote branch already existed before the rebase, print and confirm an explicit lease push:

```bash
git push --force-with-lease=refs/heads/{branch_name}:{old_remote_sha} origin HEAD:{branch_name}
```

If `{old_remote_sha}` was not recorded, fetch and compare the current remote state before choosing a push strategy. Do not blindly force-with-lease without understanding whether the remote moved during the rebase.

If this is the first push for the branch, no force is needed:

```bash
git push -u origin HEAD:{branch_name}
```

## Recovery

Use `{backup_ref}` to inspect or restore the pre-rebase state if needed:

```bash
git show {backup_ref}
```

Do not run destructive recovery commands such as `git reset --hard {backup_ref}` unless the human explicitly confirms after seeing the exact command.

## Common Mistakes

| Mistake | Safer behavior |
| --- | --- |
| Rebasing with dirty worktree | Stop and ask whether to stash, commit, or cancel |
| Assuming default base branch | Detect it or ask |
| Flattening merge commits silently | Ask whether to preserve merges |
| Using `--force` | Use `--force-with-lease`, preferably explicit SHA lease |
| Guessing conflict intent | Ask a targeted question |
| Trusting `ours/theirs` labels during rebase | Verify which side is upstream vs replayed commit |
| Continuing after staging conflicts | Review `git diff --cached` and check for conflict markers |
