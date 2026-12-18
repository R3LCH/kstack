---
name: arena
description: "Develop independent alternatives to one task, compare their artifacts fairly and integrate a single coherent winner."
hide: true
disable-model-invocation: true
---

# Arena

Run only on explicit user invocation (`/arena` or `/skill:arena`). Produce one artifact within the user's scope. A design contest does not authorize production edits.

## Set the contest before seeing entries

Specify the deliverable, user journey, constraints, public interfaces, starting snapshot (including relevant local edits), fixtures, common checks, resource cap and stopping rule. Reserve integration and verification capacity. Freeze hard gates and 3–6 discriminating criteria with observable anchors: e.g. preserves existing consumers, handles cancellation without state loss, one clear state owner. Decide tie-breaks in advance. Keep scoring notes separate from the identical task brief.

## Separate the attempts

- Use the existing harness task, principles and pre-edit baseline. Select at least two fresh OMP workers, normally two or three; prefer different available model families with comparable effort. Record actual identities or unknowns, not just requested aliases. Dispatch together with identical context, allowed tools and time limits. Ask for the artifact and a short explanation of tradeoffs, not a self-grade.
- Give each a distinct, approved private workspace from the identical snapshot, with disjoint assigned and acknowledged paths, data, ports, caches and outputs. No shared writable checkout, sibling inspection, automatic merge, commits, pushes or publication. Check isolation semantics before using worktrees; a clean checkout may omit essential dirty inputs. If separate writable scopes aren't available, have independent workers **return** complete patch proposals without writes and evaluate each on a fresh isolated copy. If isolation is impossible, stop and explain.
- One owner controls evaluation. Do not let entrants modify grading fixtures, see rivals' results or run unequal repair rounds. Preserve failures, timeouts and missing outputs. Fewer than two comparable artifacts is not a contest.

## Select and integrate

1. Run the same independent probes for each artifact on reset fixtures. Use real browser journeys for UI. Label artifacts neutrally and strip model/author metadata. Where possible have a fresh read-only judge from another provider score all on one rubric without seeing identities, preferences or other scores. Keep private material local; skip and disclose unavailable independent judging. This is not a formal harness review.
2. Read every artifact yourself and score each criterion with evidence before consulting the judge. Reconcile disagreements by inspecting the affected invariant. Reject failed hard gates. Break genuine ties in favor of a cleaner boundary and smaller maintenance burden. If none qualify or interpretations conflict, explain the missing constraint rather than averaging broken designs.
3. Only the integration owner applies the winner to the real destination, reconciling intervening user changes. Inspect each alternative for a specific missing safeguard or better test. Port only compatible improvements by hand; convergence needs no graft. Remove only owned scratch resources after preserving necessary private evidence.
4. Verify the assembled result anew. Follow harness `guide`, seal and arm the relevant `check` calls, execute exact returned commands/cwds via native bash, and exercise affected consumers including browser proof for UI. Candidate scores never substitute for integrated evidence. Record defects and revisit the selection if a gate fails.

Return the winner and reasoning, compact scorecard, independent verdict or limitation, dropouts, adopted and rejected ideas by label, and final verification or blockers.

Source: https://raw.githubusercontent.com/cursor/plugins/main/pstack/skills/arena/SKILL.md
