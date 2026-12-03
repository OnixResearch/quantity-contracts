# Agent Notes

## Product boundary

`quantity-contracts` owns Nickel contract vocabulary for values that carry physical
or semantic meaning. It is authoring-only.

The component owns typed contracts, explicit conversion marks, character and
non-negativity rules, meaning-separation checks, and positive and negative fixtures.
It does not evaluate unit algebra, and it does not claim cross-language equivalence.

`kamacite` owns interchange and receipts for the declared values. Nickel owns
evaluation semantics. Consumers retain runtime meaning, policy, and release
authority.

## Architecture

- `contracts/` holds the Nickel contract sources and the authoring vocabulary.
- `fixtures/` holds positive and negative validation cases together.
- Documentation records the claim boundary and the source evidence.

Keep the component small. Do not add an evaluator, a unit registry, runtime Rust,
or cross-language claims to this component.

## Configuration and identity

Use typed Nickel for human-authored contracts. Use BLAKE3 for any repository-owned
identities and receipts. Give every bound, threshold, and conversion policy a
named owner.

## Lifecycle and version control

Use native Cairn under `.cairn/` for accepted specs, active changes, and archives.
Write normative EARS requirements with positive and negative scenarios.

Use `jj` for version control. Do not open pull requests or force-push.

## Cross-Repo Rising-Tide Mandate

- **Never work around upstream bugs locally — fix them upstream:** Whenever an experiment, workflow, or integration uncovers a bug, missing primitive, performance bottleneck, or ergonomic gap in any of our repositories (`OnixResearch/*`, `onixcomputer/*`, `brittonr/*` — including `lattice`, `kiln`, `mneme`, `cairn`, `vein`, `octet`, `noble-lang`, `onix-core`, `OnixOS`, `rsi-lab`, and all `*-lab` repos), spawn a dedicated swarm worker (with a narrow Kiln claim) to fix it upstream in that repository with regression tests and merge to `main`, then immediately update the consuming repository and verify end-to-end.
- **No silent local workarounds:** Do not leave permanent monkey-patches or copy-pasted fallbacks in one repo for defects that belong in another owned repo; every improvement compounds across the entire ecosystem (*rising tides raise all ships*).

## Lattice-First Orchestration Mandate

- **Orchestrate multi-step & multi-lab workflows in Lattice (`*.ncl`), not Python or Bash glue:** Whenever a workflow chains two or more stages, invokes multiple `OnixResearch/*-lab` or fleet binaries, fans out parallel checks/arms, or branches on pass/fail/promotion gates, author and run it as a typed **Lattice Nickel DAG (`*.ncl`)** via `lattice` (calling compiled Rust CLIs directly from Lattice nodes, using native `Condition`, `Merge(All)`, and `Merge(First)` edges) rather than writing sequential Python or Bash orchestrator scripts.
- **Keep leaf helpers thin and atomic:** Python or shell scripts are strictly for single-node atomic compute/adapters (e.g., thin JSON formatting, GPU worker kernels, or single-stage unit logic), never for multi-stage pipeline orchestration, ad-hoc retry loops, or stringing together multiple lab tools.
- **Fix Lattice upstream when orchestration hits a gap:** If a workflow cannot be expressed cleanly in Lattice (e.g., missing node policy, timeout/resume behavior, or conditional merge edge case), apply the **Cross-Repo Rising-Tide Mandate** — fix it upstream in `OnixResearch/lattice` with regression tests and merge to `main` instead of falling back to Python/Bash orchestration.
