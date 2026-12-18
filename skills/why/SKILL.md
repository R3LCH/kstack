---
name: why
description: "Reconstruct a design decision or regression from cited local history, separating recorded intent from inference."
hide: true
disable-model-invocation: true
---

# Why

Run only on explicit user invocation (`/why` or `/skill:why`). This is read-only. Answer the specific decision question, not just how the code runs.

1. Pin the behavior, version, symbol or threshold and a concrete alternative. Locate the implementation, caller and relevant assertion. These establish what happens today, not what the author intended.
2. Start with Entire in this repository. Inspect `entire checkpoint --help` and subcommand help for the installed version. Where supported, narrow `entire checkpoint explain --json --limit 20` by date and affected paths; inspect a relevant local `entire checkpoint explain --checkpoint <id> --short` or `--commit <ref>` first. Consult only the scoped decision context needed. Stay local: no hosted `entire search`, remote lookup, summary generation, transcript export, upload or settings changes. A generated summary is a lead, not an author's statement.
3. For lineage Entire cannot show, use narrowly scoped local history: `git log --follow -- <path>` for renames, `git log -S'<literal>' -- <path>` for introduction/removal, then `git show <sha> -- <path>` for context. Trace the initial choice **and** subsequent fixes, reversals or changed requirements. Last-line blame may only identify a formatter. Inspect linked design records, tests and available PR/issue discussions at the relevant dates. Mark inaccessible sources as gaps; never send private evidence to a search service.
4. Check competing explanations against the record. For a numerical cutoff, find the actual measurement, population, units and date; a constant alone is not empirical support. For a regression, distinguish first observed, first changed and proven cause. Distinguish a proposal from the adopted decision and a later justification from contemporaneous evidence.

Lead with the strongest supported answer. Give a short dated trail with local checkpoint/commit IDs, file locations or discussion links, the tradeoff and rejected alternatives. Paraphrase private context minimally. Label inferences and contradictions, and state what remains unknown and which record would settle it. If no motive was recorded, say so.

Source: https://raw.githubusercontent.com/cursor/plugins/main/pstack/skills/why/SKILL.md
