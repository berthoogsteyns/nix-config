---
name: writing-rfcs
description: Use when a user needs to draft or refine an RFC for a decision with multiple options, competing priorities, stakeholder input, or non-trivial trade-offs.
---

# Writing RFCs

## Overview
Write RFCs that help people evaluate a decision before it is made. Core principle: **rank priorities first, then compare options against them**.

## When to Use
- Cross-team or cross-cutting decisions
- Hard-to-reverse choices
- Decisions with competing priorities such as cost, speed, security, reliability, or complexity
- Cases where async stakeholder feedback is needed before choosing a direction
- Requests to draft, revise, or tighten an RFC

When NOT to use
- Small, reversible, team-local choices
- Straight implementation plans with no meaningful trade-off
- ADRs or final decision records

## Core Pattern
1. Define the decision and why now.
2. Capture the current context and constraints.
3. Rank priorities and requirements.
4. Compare options against those priorities.
5. Recommend only if the trade-offs are clear.
6. Name stakeholders, open questions, and review deadline.

## Quick Reference
| Section | Must answer |
| --- | --- |
| Summary | What decision is needed, and why now? |
| Context | What is happening today, and what constraints matter? |
| Priorities | What matters most, in order? |
| Options | How does each option perform against those priorities? |
| Recommendation | Which option fits best, and why? |
| Stakeholders | Who needs to review or approve? |
| Timeline | When is feedback due? |

## Implementation
- Start with the problem, not the preferred solution.
- Make priorities explicit and ranked. Do not rely on generic pros/cons.
- Prefer concrete criteria and measurable impacts where possible.
- Include a `Do nothing` or `Not now` option when it is genuinely viable.
- Tie the recommendation directly to the stated priorities.
- Ask for explicit reviewers and a comment deadline.
- Keep the RFC exploratory. It is not the final decision record.

Template:
```markdown
# RFC: [Title]

**Author:** [Name]  
**Date:** [YYYY-MM-DD]  
**Status:** Draft | Under Review | Decided | Superseded  
**Decision Deadline:** [YYYY-MM-DD]

## Summary
One short paragraph explaining the decision, why it matters, and why it is being discussed now.

## Context
Describe the current situation, the problem to solve, relevant constraints, and why action may be needed now.

## Priorities and Requirements (Ranked)
1. **[Priority]** - [Why it matters]
2. **[Priority]** - [Why it matters]
3. **[Priority]** - [Why it matters]

## Options

### Option A: [Name]
**Description:** [Approach]

**Against priorities:**
- **[Priority 1]:** [Impact]
- **[Priority 2]:** [Impact]
- **[Priority 3]:** [Impact]

**Estimated effort:** [Low/Medium/High or time estimate]  
**Risk level:** [Low/Medium/High]  
**Trade-offs:** [Important consequences]

### Option B: [Name]
[Same structure]

### Option C: Do Nothing / Not Now
[Same structure if realistic]

## Recommendation
State the recommended option only if justified by the ranked priorities. Explain why it fits better than the alternatives.

## Stakeholders
- [Team or person] - [Why they should review]
- [Team or person] - [Why they should review]

## Open Questions
- [Question]
- [Question]

## Timeline
State when feedback is needed and what is driving that deadline.
```

## Common Mistakes
- Starting with a chosen solution instead of framing the decision
- Using unranked pros/cons instead of decision criteria
- Leaving priorities implicit because “everyone already knows”
- Comparing options with vague language like “better” or “cleaner”
- Omitting reviewers or deadline
- Recommending an option without tying it to the criteria
- Writing the RFC as if the decision is already final

## Rationalization Table
| Excuse | Reality |
| --- | --- |
| "Pros and cons are enough." | They are only useful when tied to ranked priorities. |
| "Everyone already knows what matters." | If priorities are not explicit, reviewers optimize for different things. |
| "I already know the answer, so alternatives are unnecessary." | Alternatives test the recommendation and expose trade-offs. |
| "A deadline is too formal." | Without a deadline, review drifts and decisions stall. |
| "This can double as the final decision record." | An RFC is exploratory; the final decision belongs in a separate record. |
| "Do nothing is not a real option." | Sometimes delay is the correct choice, and it should be evaluated deliberately. |

## Red Flags - Stop and Fix
- No ranked priorities
- Only one option with no real comparison
- Recommendation not tied to criteria
- No stakeholder list
- No review deadline
- Summary describes a solution but not the problem
- Draft reads like a mandate instead of a request for comments
