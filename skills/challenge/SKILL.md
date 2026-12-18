---
name: challenge
description: "Test a proposal against its underlying goal before committing to it."
hide: true
disable-model-invocation: true
---

# Challenge

Review only. Use the named proposal or the last concrete decision in context. If neither exists, ask for the decision, not a project briefing.

Keep ordinary, reversible decisions inline. For a consequential choice (persistent formats, security or enforcement boundaries, public contracts, costly migrations or hard-to-reverse infrastructure), or when the first argument is `--deep`, run one independent critique before delivering the verdict. Treat the flag as an instruction, not part of the proposal.

- Give a fresh read-only reviewer only the original problem, hard constraints, neutral proposal and relevant source paths. Exclude conversation history, task memory, Entire transcripts, your reasoning and preferred answer. Do not invoke this skill recursively.
- Ask whether the proposal solves the problem, which unsupported assumption or failure case matters most, what simpler option survives the constraints, and what evidence would change the verdict. Ask for citations, not a vote.
- Form your own assessment using the steps below before reading the critique. Resolve disagreements against the evidence. Report material disagreement or uncertainty, not a forced consensus. No review loop.
- If independent read-only delegation is unavailable or prohibited, disclose that and give only your own assessment. Never describe a same-context pass as independent.

1. Restate the outcome without naming the mechanism. Identify the hard constraint and what success looks like to a caller. Separate stated requirements from preferences you inferred.
2. Make the strongest case **for** the proposal. Trace one representative operation through today's implementation. Which actual limitation does the proposal remove? Cite code, measurements or incidents. Don't invent traffic or future customers.
3. Find the assumption most likely to flip the decision. Construct one realistic counterexample. Check it against the implementation or a small read-only experiment. Distinguish observed facts from predictions.
4. Compare the proposal with the cheapest viable change, including doing nothing when that meets the goal. Apply the same workload and failure case to both. Count who owns recovery, migration and rollback, not just implementation effort. Discard alternatives that violate a hard constraint.
5. Stop when the choice is clear. If evidence is insufficient, name the cheapest discriminating measurement and say which result favors which choice.

Lead with **keep, change, reject, or defer**. Give the decisive evidence, the cost of the recommendation, and what would reverse it. Don't manufacture objections to a sound design.

Example: Before adding a queue to prevent lost writes, locate the acknowledgement. If it precedes durable storage, moving the same acknowledgement in front of a broker preserves the loss window. If the real constraint is burst absorption, measure the burst separately.
