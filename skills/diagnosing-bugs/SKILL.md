---
name: diagnosing-bugs
description: "Use for ambiguous failures, unexplained performance regressions, intermittent behavior or a failed prior fix. Skip obvious local fixes and routine validation."
---
# Isolate the cause

Adapted from [Matt Pocock](https://github.com/mattpocock/skills/blob/main/skills/engineering/diagnosing-bugs/SKILL.md). Use existing harness findings and debugger tools, not a second planning process. Skip ceremony for an unambiguous cause.

1. Accept the reported symptom. Do not ask for it again or rerun a check just to prove the user right. Record expected vs observed and the first known failing boundary. Redact secrets, cookies, headers and private inputs before collecting or quoting anything.
2. Check runtime identity only where it matters: executable or imported module, installed version vs edited revision, long-lived process vs fresh launch, active config and context, host vs sandbox, granted resource vs reachable service. If contexts differ, a successful local test isn't production evidence. For an integration inspect the installed contract before guessing from docs.
3. Choose the fastest discriminating signal: existing trace, minimal fixture, CLI exit, browser interaction or profile. Minimize unrelated inputs. Compare at least two plausible causes when ambiguous; predict a different observation for each and test the cheapest discriminator first. A refused Unix connection is not a missing file. A callback showing a provider error is not an unreachable listener. Don't mutate state to investigate a read-only question.
4. For intermittent faults correlate one operation across boundaries, order events and vary one condition at a time. For slow paths compare the same workload, build, warm-up and samples. If the surface is unavailable, state the missing observation and smallest safe host probe. Do not patch a guess or replay side effects. If a fix already failed, revisit assumptions and actual runtime before retrying.
5. Separate confirmed root cause, contributing factor, unrelated defect and unverified hypothesis. Record defects and repair plan in the current harness workflow. A test demonstrating a hypothetical bug does not establish that it caused the reported incident. Fix the earliest proven cause, keep permanent tests only for uncovered behavior, remove temporary probes, verify the original journey and nearest unaffected case. Report evidence and any unverified boundary, not a checklist.
