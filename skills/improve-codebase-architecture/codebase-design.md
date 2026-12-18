# Codebase design — private review reference

Use within the explicitly invoked architecture review, not as a separate command.

## What the caller pays

A **module** can be a function or a whole feature. Its **interface** includes everything a caller must learn: arguments and results, configuration, invariants, ordering, timing, ownership, errors and recovery. The **implementation** is how the module delivers that behavior. A short signature that requires callers to coordinate a transaction can still be expensive.

**Depth** measures useful behavior per fact learned, not lines of code. A deep module gives callers **leverage** (one operation safely does more) and maintainers **locality** (one rule changes and is verified in one place). A shallow module makes callers understand nearly its whole implementation. Small functions inside a deep module are fine.

**Deletion test:** mentally inline or remove the suspect module. If a coordination step disappears and no rule is lost, consider collapsing it. If each caller now has to repeat ordering, failure handling or policy, preserve that depth. If complexity just moves to a different file, explain why moving it would help or leave it alone.

## Where behavior varies

A **seam** is where behavior can vary without changing the caller. An **adapter** is a concrete implementation filling that slot. Decide where variation belongs separately from which adapter supplies it. One adapter suggests a hypothetical seam; two justified alternatives (including a faithful test adapter) are evidence of real variation. Don't invent the second to justify the first.

| Dependency | Candidate design | Proof to retain |
| --- | --- | --- |
| In-process calculation or state | Hide coordination; prefer explicit inputs and returned outcomes | Public examples, edge cases and invariants |
| Local substitute available | Keep the substitute behind an internal seam | Run realistic operations; identify differences from production |
| Owned remote system | Keep policy here; inject transport at a narrow interface | In-memory adapter plus transport contract, timeouts and retries where supported |
| Third party | Isolate vendor details in an adapter | Controlled responses including failure; do not make real purchases or writes |

**The interface is the test surface.** Trace one normal and one failing call across the same seam as production. Assert observable results and durable effects, not private helper calls. For example, if every caller reserves stock, charges, then releases stock on failure, test the Order outcome and restored availability after a declined charge. Moving the same three steps into a new class while callers still coordinate rollback buys no depth.

Map every existing guarantee to its proposed replacement. Retain integration and regression coverage, including cases a substitute can't exercise. Flag redundant implementation-coupled tests only after equivalent behavior proof; never delete tests, reset a baseline or expose internals as part of this review.

## Design it twice, after selection

Show the shared constraints, representative caller and dependency categories. Explore genuinely different designs: minimum operations, easiest common caller, and explicit variation where demonstrated. If independent exploration warrants permitted delegation, give fresh read-only designers the same facts, domain vocabulary and different constraints; otherwise compare the sketches directly.

For each show a short call, interface obligations (especially failures and order), what disappears behind the seam, adapter choices and migration cost. Compare against keeping today's design on leverage, locality, compatibility and proof. Recommend the simplest option that addresses the observed pain; name what it gives up.

Adapted from Matt Pocock’s [codebase-design](https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/codebase-design/SKILL.md), [Deepening](https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/codebase-design/DEEPENING.md) and [Design It Twice](https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/codebase-design/DESIGN-IT-TWICE.md).
