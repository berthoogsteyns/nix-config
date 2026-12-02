---
name: automate-me
description: "Use for \"automate me\", \"create/update/refresh my -mode skill\", or turning/capturing working preferences into a personal skill. Drafts or revises a personal -mode skill, optionally using recent workspace transcripts."
disable-model-invocation: true
---

# Automate me

Turn the user's working conventions into one concise `-mode` skill (for example, `jay-mode`). Keep it operational and tailored to the user.

## Flow

### 0. Check for an existing skill

Look recursively for project-local `skills/**/*-mode/SKILL.md` and `~/.pi/agent/skills/**/*-mode/SKILL.md` matching the user's handle. If one exists, confirm whether to update it (default) or start fresh. Preserve sections the user has not contradicted; revise only with new evidence.

The default destination is `~/.pi/agent/skills/<handle>-mode/SKILL.md`. Use a project-local destination only when the user chooses it and the project uses that convention.

### 1. Mine history (optional)

When Pi supplies a workspace-scoped transcript path, inspect only that path; never search unrelated Pi sessions. For enough history to justify it, delegate read-only mining slices in parallel. Each delegate returns a short, evidence-backed list of recurring patterns; the parent cross-checks them and is the only writer.

Look for response preferences, delegation and verification habits, code/prose discipline, process conventions, and meta preferences. Require two or more consistent examples before treating a pattern as a rule. Drop isolated or contradicted signals.

### 2. Ask the user directly

Ask one or two concise chat rounds about what matters most, then one free-form question. Mining cannot establish intent that has not appeared in history.

### 3. Draft

Cluster only applicable findings into minimal sections: response style, autonomy, subagents, discipline, review/verification, process, or skill habits. Do not add a section for generic advice.

Draft the complete SKILL.md in chat. Use a precise, single-scalar frontmatter description; name the user generically in instructions; keep rules concrete, terse, and non-duplicative. If `create-skill` or `unslop` is installed, it may be used as optional guidance, not a requirement.

### 4. Approve and write

Get explicit user approval of both the draft content and destination before writing. The parent performs the one write; delegates never write the skill.

For the default global destination, write directly with no Git requirement. For a repository destination, use a worktree, commit, or PR only when the user explicitly requests those actions and that Git repository uses the requested workflow. Never push directly to main.

## Guardrails

- Don't overfit to one conversation or invent preferences.
- Reference other installed skills by path rather than copying their contents.
- Keep sections sparse; do not force symmetry.
- A mode skill is subjective: iterate with the user until it reads like them. Trigger optimization is only needed if invocation accuracy becomes a real problem.

## When not to use

- For a task-specific skill, author that skill directly.
- For one narrow convention (for example, commit messages), create a regular skill, not a mode skill.
