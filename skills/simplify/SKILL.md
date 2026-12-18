---
name: simplify
description: "Remove unnecessary decisions and state while preserving observable behavior."
hide: true
disable-model-invocation: true
---

# Simplify

Work on the named path or current change. For review requests, propose a reduction without editing. Otherwise apply the smallest justified simplification.

1. Follow one real caller from input to outcome, including an error path. Identify what must remain true: return values, ordering, side effects, persisted data, permissions, cancellation and recovery where relevant. Check external consumers before declaring anything unused.
2. Sketch the smallest implementation you'd choose today under those constraints. Compare it to the current path. Look for two owners of one fact, a state that can be derived, a pass-through layer that makes no decision, or branches enforcing the same rule differently.
3. Try deleting one responsibility mentally. **Where does the complexity go?** Reject a reduction that pushes policy into callers, hides I/O, removes diagnostics, weakens a guard or couples things that change independently. A single implementation can still justify a boundary for isolation or testing.
4. Choose the reduction that eliminates the most reasoning for the next maintainer. Prefer one source of truth over fewer lines. Don't introduce a framework to unify a pair of similar functions. Leave unrelated style alone.
5. Establish behavior before changing it using existing checks or a focused characterization at the caller. Make one coherent edit, migrate affected callers and remove obsolete paths. Compare the same success and failure cases afterward. If equivalence depends on unknown external consumers, stop at a proposal for that boundary.

Return the before/after path, the decision or state that disappeared, and evidence the contract held. If nothing is simpler, explain what the apparent redundancy protects and leave it alone.

Example: Deriving isReady from phase removes contradictory state only if both describe the same instant. A persisted acknowledgement from an earlier phase is history, not a duplicate flag.
