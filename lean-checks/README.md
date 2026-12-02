# Lean checks

Machine-checked statements for the formulas project, verified by GitHub
Actions on GitHub's runners. Nothing needs to be installed locally.

- Toolchain pinned in `../lean-toolchain` (core Lean only, no Mathlib,
  matching Lyra's setup).
- Every `.lean` file in this folder is type-checked on push by
  `.github/workflows/lean-check.yml`. The run's verdict is pass or fail
  per run; per-file output is saved as the `lean-results` artifact.
- `first-checks.lean` is the pipeline's proof of life: values already
  verified independently in the Diagrams audit (73 checks, 73 match,
  2026-12-02). If Lean ever disagrees with a value here, the pipeline
  or the value is wrong, and the run says so in public.
