---
name: investigate
description: "Separate competing explanations for a failure using controlled experiments."
hide: true
disable-model-invocation: true
---

# Investigate

Find the first point where reality diverges from expectation. Diagnose first; change production behavior only if a repair was requested.

1. Pin one failing operation: input, expected result, observed result, runtime identity and last known good boundary. Reuse supplied evidence. Distinguish the caller's environment from your shell.
2. Pair the failing case with the closest working control. Trace the operation across its actual boundaries. Identify what differs: build, identity, namespace, state, timing or data. Treat differences as leads, not causes.
3. For each credible explanation record **mechanism → predicted observation → result that rules it out**. Include a measurement failure if the only evidence comes from one instrument. Don't inflate an obvious fault into a research project.
4. Run the cheapest safe experiment that predicts different outcomes for the leading explanations. Vary one factor, keep the control, and record the result. For intermittent faults compare counts over equivalent exposure; one clean run proves little. Never log credentials or replay irreversible operations.
5. Parallelize only independent probes with separate state. Give each investigator the symptom and evidence, not your favored answer. Resolve conflicting observations by checking whether they measured the same process, request and time window.
6. Retire contradicted explanations. Don't repeat a failed intervention unless something material changed. If stuck, instrument the narrowest unobserved boundary. Remove temporary probes and stop resources you started.

Report the causal chain with evidence, strongest ruled-out alternative and remaining uncertainty. Call it **confirmed** only when a controlled reversal or direct trace distinguishes it from alternatives. Otherwise give the next discriminating experiment. If fixing, verify the original caller and a neighboring working case.

Example: A browser cannot reach an OAuth callback. A listener visible in the CLI namespace doesn't establish browser reachability. Compare both views of the same listener before changing credentials or opening firewall ports.
