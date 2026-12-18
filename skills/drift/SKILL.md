---
name: drift
license: Apache-2.0
description: "On explicit request, compare design documents and READMEs with current implementation and identify which side drifted."
hide: true
disable-model-invocation: true
---

# Detect drift in designs and code

Adapted from Google's [egm-drift-report](https://github.com/google/elephant-goldfish-model/blob/72d06f52a2482885d9a64bd24b291c6e8628942c/skills/egm-drift-report/SKILL.md). [Apache 2.0](../../licenses/egm). Modified for OMP: local navigation and history, evidence classification, inline output. No plugin required.

1. **Check input.** Use the named document or directory, or the unambiguous design under discussion. Otherwise ask which documents to compare. This is a read-only comparison, not permission to repair either side or audit a running environment.
2. **List documents.** Enumerate design documents and READMEs recursively within scope. Track coverage internally. If none are available, report that rather than a clean result.
3. **Analyze each document in turn.**
   - Read the current text. Identify the intent, promised behavior, models, explicit constraints and named files or symbols. Separate accepted requirements from examples, proposals and superseded plans.
   - Follow links into the source tree. Use LSP definitions and references to follow symbols to callers and implementations. Search literal keys, routes and configuration for indirect wiring. If LSP is unavailable, state the limitation and inspect files directly. Check renames and alternative implementations before declaring anything missing.
   - Compare missing features, incomplete fields or types, hardcoded shortcuts, different architecture or libraries, and undocumented behavior that changes the documented contract. Ignore incidental helpers and equivalent internal refactors unless the design explicitly requires the mechanism.
   - When intent is unclear, inspect local Entire history for the relevant decision. Check `entire checkpoint --help` and `entire checkpoint explain --help` before selecting a relevant checkpoint. Don't export transcripts or treat a newer commit as proof of approval. If evidence is absent, mark the direction uncertain.
4. **Filter and report.** Group only material discrepancies by document. Cite `doc:line` and `source:line` for each, then state the promised behavior, observed difference and consequence. For missing code cite the nearest caller or registration site and what you searched. Classify as **stale documentation** when a later accepted decision supersedes it, **implementation drift** when a current requirement is violated, or **unresolved** when authority conflicts. Name the smallest change or decision needed, without applying it.

Return one inline report. Write Markdown only on explicit request, to the requested path or `YYYY-MM-DD_DRIFT_REPORT.md`; don't overwrite unrelated work. If the full scope matches, say `No drift detected.` If coverage is incomplete, list unchecked documents or claims and why; never claim an unverified match.
