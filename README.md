> [!WARNING]
> If something must happen every time, reliably, it probably shouldn't be a skill.

# kstack

Four engineering skills you run by hand. Each starts with a different question about the same code.

| Skill | Question | Example |
| --- | --- | --- |
| [`/challenge`](skills/challenge/SKILL.md) | Is this the right change? | `/challenge Do we need a broker to stop losing invoices?` |
| [`/investigate`](skills/investigate/SKILL.md) | What actually failed? | `/investigate Invoices disappear only during worker restarts.` |
| [`/simplify`](skills/simplify/SKILL.md) | What can we remove without changing behavior? | `/simplify Remove duplicate state in the invoice worker.` |
| [`/harden`](skills/harden/SKILL.md) | What happens if this fails halfway through? | `/harden Check a crash after the write but before acknowledgement.` |

`/challenge` is read-only. `/investigate` diagnoses unless you ask for a fix. `/simplify` and `/harden` can edit; say **review only** for a proposal instead.

## OMP

```sh
git clone https://github.com/R3LCH/kstack.git "$HOME/.omp/kstack"
mkdir -p "$HOME/.omp/agent/extensions"
ln -s "$HOME/.omp/kstack/kstack.ts" "$HOME/.omp/agent/extensions/kstack.ts"
```

Restart OMP and run a command with a target or use the current conversation. The extension loads only the selected skill. To uninstall, remove the `kstack.ts` symlink and restart OMP.

For other agents, use the individual `SKILL.md` files. The short slash commands are provided by the OMP extension.
