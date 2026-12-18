---
name: visual-parity
description: "Measure exact rendered parity against a frozen reference across browser states and viewports."
hide: true
disable-model-invocation: true
---

# Visual parity

Run only on explicit user invocation (`/visual-parity` or `/skill:visual-parity`). Respect the requested scope: comparison alone does not authorize migration.

## Freeze the reference first

- Identify the approved source build or supplied reference, target component and actual user route. Record a matrix of states reached by real actions: default and success, relevant hover/focus, disabled, open, loading, empty, error/recovery, long content and narrow/wide layouts. Identify gaps in a supplied static image; it proves nothing about unpictured states.
- Before changing implementation, follow the harness guide, project principles and baseline obligations. Capture reference PNGs through the existing visual runner on the matching surface. Record browser/build, OS, viewport, device scale, zoom, fonts, locale, theme, fixture, clock, scroll and capture bounds. Wait for data, fonts, assets and transitions to settle. Repeat unchanged captures to detect nondeterminism. No stable reference means no parity claim; stop on a suspect baseline rather than blessing it.
- Keep the original images, their hashes, comparison settings and runner immutable. No snapshot updates, new masks, tolerance increases, rescaling, test-only styles or DOM rewrites to game a match. If no capture setup exists, establish it separately before migration, not in response to failing pixels.

## Compare and repair

1. If editing is authorized, migrate shared primitives first, then one component per independent slice. Serialize shared changes. Retest affected consumers on integration.
2. Replay the same actions against the candidate in the same environment. Assert actual behavior and keyboard focus as well as appearance. Compare dimensions first, then decoded pixels including alpha with zero tolerance, counting antialiasing differences. Save before, after and highlighted diff locally for each cell. A size mismatch or **any** changed pixel fails; an absent capture is unverified.
3. Locate the changed bounds. Check box geometry, computed styles, loaded fonts, wrapping and compositing against the reference. Fix the underlying implementation, recapture and rerun affected states. If environmental drift prevents a valid comparison, report it rather than normalizing the images.
4. For acceptance use current sealed harness browser evidence on the integrated build: a supported `browser` scenario or native Playwright via `check` and exact returned bash command/cwd. For Playwright include the actual URL annotation, fresh attached PNGs, `input=keyboard` for keyboard proof and two widths in the same responsive case. Use owned fixture leases; keep proof outside teardown. Retain the exact pixel comparison result separately: screenshots alone are not a diff and zero pixels do not prove behavior.

Report component × state × width, dimensions, changed-pixel counts, baseline/runner and artifact locations, interaction results, failures and remaining gaps. Never publish captures or open a PR automatically.

Source: https://raw.githubusercontent.com/cursor/plugins/main/pstack/skills/poteto-mode/playbooks/visual-parity.md
