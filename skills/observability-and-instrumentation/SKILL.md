---
name: observability-and-instrumentation
description: "Use when designing diagnostics for an opaque I/O, retry, asynchronous or cross-process boundary, or a confirmed incident lacked actionable evidence. Not for routine features, pure logic or general logging."
---
# Make the next failure diagnosable

Adapted from [Addy Osmani](https://github.com/addyosmani/agent-skills/blob/main/skills/observability-and-instrumentation/SKILL.md). For a live incident isolate the cause first. Do not broaden an unrelated change.

- Start with the decision an operator cannot make today. Locate the existing error surface and distinguish the nearest alternative causes with the least extra information. If already possible, make no change.
- At the owning boundary name the operation, stage, expected condition, observed safe error category or code, and next discriminating action. Preserve the original causal chain internally without dumping it. Keep machine-readable contracts compatible. Avoid duplicate logs at each layer.
- For retries or process hops reuse an existing opaque correlation ID when needed. Distinguish cancellation, timeout, rejection and unknown delivery. Say whether a retry is safe: never imply an uncertain non-idempotent write can be replayed. For latency use the existing monotonic clock and aggregate only the relevant phase.
- Allowlist fields before formatting. Never record request bodies, secrets, cookies, raw URLs, headers, private paths or untrusted exception text. Keep diagnostics local by default. No new telemetry dependency, outbound reporting, per-call hot-path work or unbounded labels without measured justification.
- Drive two distinct failure modes and a normal path through the real consumer. Verify the operator can tell causes apart, success is quiet, synthetic sensitive markers are absent, retries aren't duplicated, and diagnostic failure doesn't mask the original error. Keep only useful permanent signals; remove investigation probes. Report the new decision enabled and remaining blind spots.
