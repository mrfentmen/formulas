# Lean checks

Machine-checked statements for the formulas project, verified by GitHub
Actions on GitHub's runners. Nothing needs to be installed locally.

- Toolchain pinned in `../lean-toolchain` (Lean v4.20.0). The project
  uses Mathlib (pinned in `../lakefile.toml`), downloaded ready-made
  via `lake exe cache get`; nothing is compiled from source.
  Note: this differs from Lyra's live MCP setup, which runs core Lean
  without Mathlib. The repo pipeline carries Mathlib because the
  theories' real statements (reals, exponentials, limits) need it.
- Every `.lean` file in this folder is type-checked on push by
  `.github/workflows/lean-check.yml`. Per-file output is saved as the
  run's `lean-results` artifact; an empty log means Lean agreed with
  every statement in the file.
- `first-checks.lean` is the pipeline's proof of life: values already
  verified independently in the Diagrams audit (73 checks, 73 match,
  2026-12-02). Its first run failed on core Lean alone (no `norm_num`,
  no rational literals), which is why Mathlib is here. The run on
  2026-12-02 with Mathlib passed: all 11 theorems proved.
