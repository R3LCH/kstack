---
name: improve-codebase-architecture
description: "On explicit request, visualize where deeper modules could simplify real changes and compare them with doing nothing."
hide: true
disable-model-invocation: true
---

# Improve codebase architecture

Run only when the user explicitly invokes `/improve-codebase-architecture` or `/skill:improve-codebase-architecture`. This is a review, not permission to refactor. Read `skill://improve-codebase-architecture/codebase-design.md` first for vocabulary, dependency choices and the deletion test.

## Find costly changes, not untidy files

1. Follow the user's named area or pain point. Otherwise use Entire first for local change provenance (inspect installed CLI help), harness findings and repeated maintenance work to choose a few active paths. Use read-only Git history only for functionality Entire lacks. If history is thin, state that and sample a representative journey. Churn alone isn't a defect.
2. Read relevant project principles, glossary and architecture decisions where present. Use actual domain terms. Respect settled choices; reopen one only with concrete new evidence and cite the conflicting decision.
3. Orient with harness `preflight` and a bounded `map` if useful. Trace a success and failure from entry through callers, state and adapters to the observable result and tests. Use native LSP definitions and references where available, plus literal search for wiring. Distinguish observed edges from dynamic or unverified ones.
4. Identify repeated coordination, rules split across files, setup leaked to callers, or helper tests that miss the actual failure. Apply the deletion test. Name what a caller would no longer need to know, where the rule would live, and how to prove its behavior. Discard reshuffles that simply rename complexity. Don't design signatures yet.

## Show the trade-off

Produce a **visual report**. Prefer one private, offline HTML report with inline CSS and labeled SVG or boxes, no scripts, CDNs, external assets or uploads. Escape source-derived labels. Follow applicable web guidance and harness controls for artifact creation; use a fresh permitted private temporary location outside the repository and give its absolute path. Don't open applications automatically. If writing isn't authorized or available, render the full report inline with paired text diagrams instead, not a purported file.

Start with scope, evidence limits and a diagram legend. For each candidate show:

- Domain name, paths and symbols, dependency category, and **Strong / Worth exploring / Speculative** with the reason for confidence.
- **Before → After** side by side, stacking on narrow screens. Keep callers aligned; label seams, leaked obligations and the proposed owner. Use a sequence for repeated coordination or nested boxes for hidden implementation. Supply a text equivalent; don't rely on color alone.
- One observed change or failure, the proposed move, leverage for callers, locality for maintainers, and the observable test that would protect it. Identify affected consumers, compatibility or lifecycle risk, migration cost and any ADR conflict.
- **Do nothing:** what remains costly, what risk is avoided, and the signal that would justify revisiting.

End with a ranked recommendation and why it beats leaving things alone. If none earn their cost, recommend **do nothing** and show the current flow and evidence rather than inventing candidates.

## Let the human choose

Ask which candidate, if any, to explore. Stop for the answer. For the selected one, work through constraints, ownership, seam placement, adapters, error behavior and tests one decision at a time. Use the private reference's alternative-design comparison if useful. Summarize agreed choices, rejected options and remaining uncertainty. Offer to preserve a durable rationale when appropriate. No automatic refactor, glossary or ADR edits, test deletions, issue filing or publication. Implementation requires explicit authorization and its own applicable harness obligations.

Adapted from Matt Pocock’s [improve-codebase-architecture](https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/improve-codebase-architecture/SKILL.md) and [report guide](https://raw.githubusercontent.com/mattpocock/skills/main/skills/engineering/improve-codebase-architecture/HTML-REPORT.md).
