# Frame-covariant CMB Lean certification

Migration preparation v1.1.2. Based on the immutable v1.1.1 DR checkpoint.

The three pilot modules are UNCOMPILED drafts. A green cloud build will be a pilot result, not a certificate for the full paper or integral_solution.py. The manuscript remains outside this repository; theorem-map.csv records its source identity and equation anchors. The full six-part fidelity audit remains in the DR bundle.

Lean: leanprover/lean4:v4.19.0. Lake: supplied with that toolchain.
Mathlib: c44e0c8ee63ca166450922a373c7409c5d26b00b.

GitHub Actions runs on push to main or manual dispatch. It checks the cloud runtime, installs the pinned toolchain, resolves dependencies, retains lake-manifest.json, builds all three modules, prints the four theorem declarations and their transitive axioms, and uploads evidence even if a step fails. Its token has contents:read only. A successful build must still undergo the six-part scientific audit before v1.2 closes.

The first cloud run may reveal draft syntax or proof failures. Preserve those logs and repair the proofs without weakening the stated contracts. The generated project manifest must be reviewed and committed after the first successful resolution to fix the complete dependency graph.

## Current situation

Cloud migration files prepared; no workflow has yet run and no theorem is certified.

## Future situation

Upload to the private repository with the user's explicit authorisation, run the pilots, inspect evidence, repair any build failures, and deliver v1.2.0-DR only when its stated gate checks pass. Keep all prior bundles.
