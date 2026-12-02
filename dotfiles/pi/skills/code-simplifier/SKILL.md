---
name: code-simplifier
description: Use when refining recently modified code for clarity, consistency, maintainability, or reduced complexity while preserving behavior, especially after implementation or before finalizing changes.
---

# Code Simplifier

## Core Principle

Improve how the code communicates without changing what it does. Prefer readable, explicit, project-consistent code over clever compression or line-count reductions.

## Scope

Focus on code changed in the current session or current diff unless the user explicitly asks for a broader cleanup.

Find the scope with:

```bash
git status --short
git diff --stat
git diff
```

If there is no git repo or no diff, use the files the user named or the files changed in this session.

## Simplification Rules

### Preserve behavior

- Do not change features, outputs, public APIs, side effects, timing, validation, error behavior, or accessibility behavior.
- Do not mix refactoring with feature changes.
- If a cleanup might alter behavior, stop and ask or leave it unchanged.

### Follow project standards

Read and follow local project guidance before editing when present: `CLAUDE.md`, `AGENTS.md`, `.pi/` instructions, README conventions, lint/type configs, and nearby code patterns.

Default preferences when the project does not say otherwise:

- Use ES modules and keep imports sorted consistently with nearby files.
- Prefer `function` declarations for named/top-level functions when that matches the codebase.
- Add explicit return types for exported or top-level TypeScript functions.
- Use explicit React `Props` types and conventional component patterns.
- Prefer existing error-handling conventions; avoid broad `try/catch` wrappers unless they add necessary context or recovery.
- Keep naming consistent with surrounding code.

### Improve clarity

Look for safe improvements:

- Reduce unnecessary nesting with early returns or well-named helpers.
- Remove redundant variables, branches, abstractions, and comments that restate obvious code.
- Rename unclear local variables/functions when the new name makes intent clearer.
- Consolidate duplicated logic only when the abstraction remains easy to understand.
- Keep related logic together; split functions/components when they combine distinct concerns.

### Avoid over-simplification

Do not optimize for fewer lines. Avoid:

- Nested ternary operators. Use `switch`, lookup tables with clear defaults, or `if`/`else` chains for multiple conditions.
- Dense one-liners that are harder to debug.
- Clever generic abstractions that hide simple business logic.
- Combining unrelated concerns into one function/component.
- Removing helpful names, types, or structure just because code becomes shorter.

## Workflow

1. Identify the recently modified files and relevant hunks.
2. Read nearby code and project instructions to match local style.
3. Find simplifications that preserve exact behavior.
4. Edit only the scoped code.
5. Re-read the diff and check for accidental behavior changes.
6. Run the most focused available validation: formatter, linter, typecheck, and/or tests covering the changed code.
7. Report only meaningful simplifications, validation run, and any residual risks.

## Quick Check

Before finishing, confirm:

| Question | Required answer |
| --- | --- |
| Did behavior stay the same? | Yes |
| Did edits stay within the recent-change scope? | Yes, unless user approved more |
| Is the result clearer, not merely shorter? | Yes |
| Are nested ternaries avoided? | Yes |
| Did validation run or was a reason given? | Yes |

## Common Mistakes

- Replacing readable branches with nested ternaries to save lines.
- Applying broad style churn outside the current diff.
- Renaming public symbols without checking callers.
- Removing comments that explain why something is done.
- Introducing a new abstraction before duplication or complexity justifies it.
- Claiming the cleanup is safe without inspecting the final diff and running available checks.

## Pi Notes

Pi skills do not select a model. If a stronger model is desired for this work, choose it in the Pi run configuration or delegate to a subagent with an explicit model override.
