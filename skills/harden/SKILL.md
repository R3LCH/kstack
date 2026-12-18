---
name: harden
description: "Exercise realistic failure windows and protect a specific operational invariant."
hide: true
disable-model-invocation: true
---

# Harden

Start with the named operation or changed path. For an audit, report findings only. Otherwise repair demonstrated failures within scope. Don't add speculative defenses to every layer.

1. State the harm in caller terms and the invariant that prevents it. Identify who owns the resource, where progress becomes durable, when success is acknowledged and what a retry can observe.
2. Walk the timeline. Pick the most consequential reachable interruption. Consider a crash between effect and acknowledgement, concurrent owners, cancellation during cleanup, stale state after restart, or a full queue with a slow consumer. Rank by harm, plausibility and difficulty of recovery.
3. Specify a concrete sequence: initial state → fault at a named boundary → visible result → retry or restart → final state. Predict the expected count of effects and resources. Check both the caller's result and persisted reality.
4. Reproduce in a disposable environment. Use a barrier, fake clock or controlled dependency instead of arbitrary sleeps. Never interrupt shared services or inject failures into live accounts. If isolation is unavailable, give a precise untested scenario and mark it as such.
5. Fix at the owner of the invariant. Reuse existing atomic operations, ownership checks and limits. Retry only when replay is safe, with a bound and cancellation. An unknown outcome is not a definite failure.
6. Rerun the same fault, a healthy operation and recovery with a fresh process or owner where relevant. Check for leaked locks, workers and temporary state. Tear down only what you created. Preserve the smallest deterministic regression case that catches the original failure.

Lead with the highest-impact sequence, what was observed before and after, and what remains exposed. Distinguish verified protection from design reasoning.

Example: A worker writes an invoice then dies before acknowledging delivery. Redeliver the same job, then a different job. Require exactly one invoice per job; a global lock that prevents all later work is not a fix.
