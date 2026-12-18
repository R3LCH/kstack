---
name: constraints
description: "On explicit request only, establish measurable project quality floors without lowering existing standards."
hide: true
disable-model-invocation: true
---
# Establish a quality floor

Run only on explicit operator invocation. Adapted from [Addy Osmani's constraint-driven development](https://github.com/addyosmani/agent-skills/blob/main/skills/constraint-driven-development/SKILL.md).

1. Identify shipping targets and consumers. Inspect project principles, CI, existing test and performance budgets, exclusions, accessibility checks, compiler diagnostics and recent failures. Respect existing thresholds; distinguish configured checks from checks actually run. Don't add a second policy engine.
2. Ask only unresolved material choices in one short form: which user journey matters, unacceptable failures, acceptable regressions, and where checks should block. Recommend observed defaults. If scope is already clear proceed directly. An audit request is read-only.
3. For each chosen dimension pin measurement, direction, unit, fixture, runner, sample count, noise tolerance, owner and enforcement point. Use the same hardware/build and warmup for comparisons. Record observed baseline separately from proposed target. No number? Use a non-regression ratchet against the measured baseline; leave unmeasurable goals explicitly unenforced. Do not silently bless existing failures.
4. Return a compact table: dimension | baseline | floor | exact check | status. For implementation use existing OMP harness task, principles and CI conventions. Add only missing enforcement in the nearest existing check. Write project documentation only when requested. Don't modify global thresholds or introduce tooling merely to fill a row.
5. Prove a conforming example passes and a deliberately worse disposable input fails for the intended reason; restore the original inputs. Use real runner evidence. Inspect changed test selectors, snapshots, tolerances, exclusions, lint/typing suppression and CI skips. A cheaper check is not equivalent unless demonstrated. Never weaken a floor as part of fixing its failure. Report what is enforced now, what is measured only, and the decision required to tighten further.
