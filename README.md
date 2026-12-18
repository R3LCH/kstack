> [!WARNING]
> If something must happen every time, reliably, it probably shouldn't be a skill.

# kstack

My OMP setup: 28 skills, including 14 manual commands, 12 context-triggered skills and two optional Google web skills. The skills don't install my harness, grant permissions or connect accounts.

## Manual commands

| Skill | Question | Example |
| --- | --- | --- |
| [`/challenge`](skills/challenge/SKILL.md) | Is this the right change? | `/challenge Do we need a broker to stop losing invoices?` |
| [`/investigate`](skills/investigate/SKILL.md) | What actually failed? | `/investigate Invoices disappear only during worker restarts.` |
| [`/simplify`](skills/simplify/SKILL.md) | What can we remove without changing behavior? | `/simplify Remove duplicate state in the invoice worker.` |
| [`/harden`](skills/harden/SKILL.md) | What happens if this fails halfway through? | `/harden Check a crash after the write but before acknowledgement.` |
| [`/drift`](skills/drift/SKILL.md) | Where do the design and code disagree? | `/drift docs/designs/` |
| [`/arena`](skills/arena/SKILL.md) | Which solution wins on the same task? | `/arena Compare two queue designs.` |
| [`/constraints`](skills/constraints/SKILL.md) | What must not regress? | `/constraints Establish a latency budget.` |
| [`/create-verification-skill`](skills/create-verification-skill/SKILL.md) | How can we repeat this check? | `/create-verification-skill Exercise invoice export.` |
| [`/eval`](skills/eval/SKILL.md) | Did a workflow change help? | `/eval Compare both debugging prompts.` |
| [`/improve-codebase-architecture`](skills/improve-codebase-architecture/SKILL.md) | Why is this expensive to change? | `/improve-codebase-architecture Review billing.` |
| [`/retro`](skills/retro/SKILL.md) | Where did we lose time? | `/retro Review the last session.` |
| [`/visual-parity`](skills/visual-parity/SKILL.md) | Does the result match the reference? | `/visual-parity Compare both invoice previews.` |
| [`/wayfinder`](skills/wayfinder/SKILL.md) | Which decision unblocks the rest? | `/wayfinder Plan the migration.` |
| [`/why`](skills/why/SKILL.md) | What led to this decision? | `/why Why are retries capped at three?` |

`/challenge` is read-only. `/investigate` diagnoses unless you ask for a fix. `/simplify` and `/harden` can edit; say **review only** for a proposal instead.

## Context-triggered skills

| Skill | When it helps |
| --- | --- |
| [`diagnosing-bugs`](skills/diagnosing-bugs/SKILL.md) | Isolate ambiguous failures and failed fixes. |
| [`observability-and-instrumentation`](skills/observability-and-instrumentation/SKILL.md) | Make an opaque boundary diagnosable. |
| [`agent-desktop`](skills/agent-desktop/SKILL.md) | Operate GUI apps through the agent-desktop CLI. |
| [`zen-browser`](skills/zen-browser/SKILL.md) | Work in inactive tabs with an existing OMP Zen broker. |
| [`babysit-pr`](skills/babysit-pr/SKILL.md) | Watch CI and review events. |
| [`catch-up`](skills/catch-up/SKILL.md) | Resume or close out stale work. |
| [`file-pr`](skills/file-pr/SKILL.md) | Prepare and open a pull request. |
| [`full-send`](skills/full-send/SKILL.md) | Take an explicitly delegated change through merge. |
| [`full-stop`](skills/full-stop/SKILL.md) | Get a PR ready, leaving the merge to you. |
| [`leaving-pr-comments`](skills/leaving-pr-comments/SKILL.md) | Write actionable review comments. |
| [`modernize`](skills/modernize/SKILL.md) | Reassess and refresh an old PR. |
| [`takeover`](skills/takeover/SKILL.md) | Take ownership of ongoing work. |

Review the PR workflows before enabling them: some include rebases, pushes, closing issues or merging. The watcher requires Python 3 and authenticated `gh`. History and orchestration workflows use Entire and OMP tools where available.

## Install in OMP

`/challenge` requests a fresh read-only critique for consequential decisions. Use `/challenge --deep <proposal>` to request one for smaller decisions. If isolation is unavailable, the response identifies the single-reviewer limitation.

`/drift` compares a document or directory with source code, using LSP and local Entire history when available. It distinguishes stale documentation from implementation drift. Findings stay inline unless you explicitly request a Markdown report.

The full installer needs Bash, GNU coreutils, Git, jq and OMP. Neither installation requires EGM. Previously installed plugins are left untouched.

```sh
git clone https://github.com/R3LCH/kstack.git "$HOME/.omp/kstack"
bash "$HOME/.omp/kstack/install.sh" --all
```

Omit `--all` for the 26 bundled skills without network access. The installer preserves existing files and symlinks. Restart OMP after installation. Keep the checkout in place; the links follow updates. Remove only links pointing into this checkout to uninstall the bundled skills.

## Pinned dependencies (`--all`)

- [Modern Web Guidance](https://github.com/GoogleChrome/modern-web-guidance/tree/f86bda736bdb4cf7391e097b74adb0c2c8b700d0/skills): `modern-web-guidance` and `chrome-extensions`, including their searchable reference files.

## Sources

`/drift` adapts Google's [egm-drift-report](https://github.com/google/elephant-goldfish-model/blob/72d06f52a2482885d9a64bd24b291c6e8628942c/skills/egm-drift-report/SKILL.md) under [Apache 2.0](licenses/egm). `/challenge` borrows the fresh-context critique idea, not the plugin's review pipeline.

The four original commands are joined by adaptations from [Matt Pocock](https://github.com/mattpocock/skills), [Addy Osmani](https://github.com/addyosmani/agent-skills), [Lauren Tan’s pstack](https://github.com/cursor/plugins/tree/main/pstack), [Theo Browne’s tstack](https://github.com/t3dotgg/tstack) and [Vercel Labs](https://github.com/vercel-labs/agent-desktop). See [upstream notices](licenses/). The Google projects retain their own licenses in their checkouts.

For other agents, use the individual `SKILL.md` files. The short slash commands are provided by the OMP extension.
