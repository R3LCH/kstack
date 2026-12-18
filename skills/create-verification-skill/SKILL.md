---
name: create-verification-skill
description: "Create and exercise a project-local OMP skill that drives a real app and preserves observable proof."
hide: true
disable-model-invocation: true
---

# Create a verification skill

Run only on explicit user invocation (`/create-verification-skill` or `/skill:create-verification-skill`). Write for an operator starting from a cold checkout, not someone who knows this session.

## Discover the real surface

Inspect the quickstart, scripts, manifests, entry points, routes, existing specs, fixtures and CI. Choose the primary user surface; note secondary ones. Find the supported launch command and working directory, version, auth mechanism, migrations, seeds, environment names, readiness signal, isolation limits and existing driver. Prefer the project's harness over a new dependency. Ask only for missing decisions. Don't invent credentials or repair unrelated startup failures: report the failing step and stop if a usable base is unavailable.

## Generate the local recipe

Follow `xd://harness` guide, approved paths, principles and baseline obligations before editing. Confirm the project's OMP skill discovery root (normally `.omp/skills/`). Create `verify-<app>/SKILL.md` there, using a real kebab-case app name, matching YAML `name`, quoted one-line description naming the surface, `hide: true` and `disable-model-invocation: true`. State the explicit `/skill:verify-<app>` invocation. Preserve existing local instructions. Replace every variable with a discovered value or a documented runtime input. Include:

- **Launch:** exact setup from empty scratch state through a usable first screen, prompt or request. Give each run distinct profiles, ports and data. For a CLI build once and run each interactive drive in its own PTY. Refuse concurrent drives of a shared instance. Before disposable services use harness `environment` begin, apply the returned Docker label, Compose project or process marker, and track the actual new process group leader before verification.
- **Doctor:** one read-only probe that distinguishes the correct owned build, usable data and valid test identity from a merely open socket. Include expected output and what to do on mismatch.
- **Drive:** exact steps using accessible names or stable selectors, PTY prompts and keys, documented HTTP requests or public library calls. Include helper invocations and prerequisites. Never substitute internal setters for the user action.
- **Evidence:** capture the initial state, action, result and independent side effect (reload, file, exit code or read-back). Verify dry-run boundaries by observing what stayed unchanged. Use disposable fixtures, not production effects. Keep redacted evidence in a named private location separate from scratch; never publish it.
- **Cleanup:** specify success, error and cancellation teardown for owned resources only. Check lease status and report cleanup failures. Never kill by name or port, delete user data or discard proof.

Seed `features/README.md` and linked feature pages for the main 3–5 real journeys, fewer if the app has fewer. For each, list sub-features, all user entry points, exact driver steps, expected visible and persisted outcomes, and gotchas. Missing seed prerequisites are blockers, not reasons to weaken assertions.

## Prove the instructions

Run launch → doctor → one complete mapped journey → cleanup from scratch. Use the actual runner with harness `check` and its exact returned native bash command/cwd. For browser acceptance use a supported sealed harness `browser` scenario or native Playwright with URL annotation and fresh attached PNGs; include keyboard metadata and two widths on the responsive case where applicable. Screenshots without assertions and hand-written reports are not proof. Tear down after failed attempts too. Confirm the proof still exists after cleanup.

Report the skill and map paths, journey exercised, evidence and teardown result. Name untested journeys and any setup a stand-in supplied that the target still needs. Label an unexecuted recipe a draft. Keep the map current when routes, fixtures or user outcomes change.

Source: https://raw.githubusercontent.com/cursor/plugins/main/pstack/skills/create-verification-skill/SKILL.md
