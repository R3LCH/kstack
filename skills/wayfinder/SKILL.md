---
name: wayfinder
description: "On explicit request, map a multi-session decision space locally and resolve one unblocked question at a time."
hide: true
disable-model-invocation: true
---

# Wayfinder

Only on `/wayfinder` or `/skill:wayfinder` invoked by the user. Plan the route, not the build. A question ends in a decision, not a feature. Don't require an issue tracker, create branches, upload research or silently start implementation.

## Chart a new effort

1. Name the **destination** in one or two observable sentences: what must be knowable to hand off, to whom, and where planning stops. Read existing terms and decisions first. Ask the human one consequential question at a time, offering a recommended answer and trade-off; never supply their preferences for them.
2. Survey breadth first: users, terminology, constraints, dependencies, risks, proof and rollout. If the route is already clear and fits one session, return the short handoff instead of manufacturing a map.
3. Draw the map below. A precise question gets a stable local key even if blocked. Only then add dependency edges using actual keys; break cycles by extracting the missing fact. Ask “Can we state the question?” not “Can we answer it?” Vague but relevant areas remain fog. Work beyond the destination is excluded, not deferred.
4. Return the map and recommend the first ready question. Stop after charting; independent read-only research may be batched if authorized. No human choices during that batch.

## Keep one local index

Use readable names followed by keys, never a wall of IDs. Include:

- **Destination / notes:** success condition, vocabulary, constraints, owner and the actual local harness task ID when one exists.
- **Decided:** one-line answer and pointer to its authoritative decision, not a copy of the rationale.
- **Frontier / blocked:** `Name (Q3) | type | exact question | needs Q1, Q2 | owner/status | task ID if applicable`. Ready means open, unowned and all prerequisites resolved. Show the dependency chain by name.
- **Not yet specified:** areas to revisit and what would sharpen them.
- **Out of scope:** excluded items and why. Retain the key of a ruled-out question; don't count it as a decision.

Read `xd://harness`. For an existing effort, use `status` with its exact `taskId`, then `recover` relevant decisions, requirements and worker assignments. Use `queue` only for queued/paused work. Never infer ownership from recency. A question key isn't a harness task or acceptance ID. Link real related tasks by name and ID; don't create synthetic repair tasks or change acceptance to organize planning.

When authorized as the active task owner, use `note` with `decision: {id, choice, reason, rejected}` for agreed answers and `nextAction` for the compact frontier and unresolved context. Scope decision IDs to the map and question; mark supersession explicitly. Otherwise keep a copyable local handoff in the conversation with unresolved questions and decision details. Planning alone needs no new harness record. Use Entire first for local history where needed (inspect CLI help); never export session data.

## Resume by map name or task ID

Reload the index, then only necessary linked details. Recheck ownership and dependencies before selecting a named question or the first ready one. Respect live assignments; identify the driver before work and skip items owned elsewhere. `claim` transfers a queued/paused **task**, not an individual question. Don't take over another session. If none are ready, identify the blocker or ask what would sharpen the remaining fog.

- **Research:** isolate a factual uncertainty, inspect primary sources, cite evidence and limits. Feed the answer into a human decision; facts don't settle preferences.
- **Conversation:** walk one fork at a time with examples and consequences. Require an actual human choice.
- **Prototype:** agree what observation discriminates between options. Use an existing example or separately authorized experiment; wait for human feedback.
- **Prerequisite:** describe only work necessary to decide. Give a precise checklist and required evidence; never assume access, mutate data or provision resources by implication.

Resolve at most one non-research question per session. Refresh state before recording the choice, evidence, rejected alternatives and consequences. Update the index, unblock dependents, promote newly precise fog, and flag invalidated answers for reconsideration. End with the next named question or, when no live questions or fog remain, the decision handoff. A clear route is not implementation or harness completion.

Adapted from [Matt Pocock’s wayfinder](https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/wayfinder/SKILL.md).
