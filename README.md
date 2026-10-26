# Frame-covariant CMB Lean certification — v1.3.1 (partial angular checkpoint)

The three algebraic pilots compile with Lean 4.19.0, Lake 5.0.0-6caaee8 and mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. All dependencies are fixed in lake-manifest.json. Twelve exported theorems have inspected types and axiom reports: propext, Classical.choice and Quot.sound only.

## Certified scope

- acceleration_sum: one rational coefficient sum for natural rank l >= 4; supporting Table I/(16).
- angular_euler: Euler identity for homogeneous real polynomials in three variables; supporting (25).
- quartic_coefficient: finite polynomial coefficient with real l nonzero; supporting (C4).
- quartic_moment_substitution: algebra after assuming the two circle moments; supporting (C4).

These are algebraic pilots. None of the eight primary claims or 21 complete certificate groups is certified. CONTRACTS.md remains a specification; proposed names there are not exported theorems. The self-contained 1+3 formulation is retained. These proofs do not validate integral_solution.py.

## Reproduce

Run `bash scripts/ci-build.sh` with the pinned toolchain on Linux. GitHub Actions performs a clean cloud build on main. Audit.lean prints all 12 theorem types and transitive axiom reports. The script rejects dependency-lock changes and non-allowlisted axioms. Historical successful pilot evidence is under evidence/pilots; a new run writes its own evidence files and uploads them as an Actions artifact.

## Baseline

TG-FrameCovariantCMBR-v1.1.6-arxiv-overleaf.zip is immutable and retained in the DR archives, not edited or uploaded as manuscript source here. Archive SHA-256: bf58004fc640f9c55f4eb2853f2124f01f300d24fe6efaf15fcabf76b929635f. TeX SHA-256: 84a05e1d8a0485abc99f9fec0a6b5a4bc312376c7a95c6e9f79cccad8c5182d3.

The theorem maps specify limited support for numbered equations, not equivalence to the full equations. AUDIT.md records the six-part review. V1.3-NEXT.md defines the next angular/PSTF obligations.

## Current situation

v1.3.1 adds five analytic diagonal-derivative declarations, pending the new cloud build. They cover arbitrary finite rank including zero, without assuming symmetry or trace-freeness. No full claim or certificate group is closed.

v1.2 is complete. v1.3 is in progress: eight screen/formal-derivative infrastructure declarations compiled successfully in cloud run 40324609098 at a9ac680a1133b47b32427ba315444f5d178fefbe. All 12 exported theorem types and axiom reports were inspected. This checkpoint does not close v1.3.

The v1.2 pilot exit criterion has substantive evidence from successful cloud run 40286562295 at source commit 6ae80f19a3e4f6d57fe6d48f975a407683f444cd. v1.3 adds CMBLean/Angular.lean; the four pilot theorem statements and proofs are unchanged. The latest successful cloud run includes the entire project.

### New analytic derivative declarations

| Theorem | Equation support | Scope |
|---|---|---|
| `CMBLean.diagonal_hasFDerivAt` | (25) | Continuous multilinear diagonal; analytic ambient derivative |
| `CMBLean.diagonal_fderiv` | (25) | Continuous multilinear diagonal; analytic ambient derivative |
| `CMBLean.diagonal_deriv_apply` | (25) | Continuous multilinear diagonal; analytic ambient derivative |
| `CMBLean.diagonal_deriv_radial` | (25) | Continuous multilinear diagonal; analytic ambient derivative |
| `CMBLean.diagonal_fderiv_screen` | (26) | Continuous multilinear diagonal; analytic ambient derivative |

### Eight primary claims

| Claim | Target | Certificate groups | Current evidence |
|---|---|---|---|
| C1 | General angular operator and rank couplings | T00 T01 T02 T03 T04 T05 T16 | Two algebraic pilots plus new screen/formal-derivative infrastructure compiled; full claim open |
| C2 | Threading change and fixed-endpoint sky | T06 T07 T08 T09 T10 T16 | Specified; no certificate |
| C3 | Scalar acceleration plus spatial connection bending | T11 T12 T13 T15 | Specified; no certificate |
| C4 | Source-distance efficiency | T14 T15 | Specified; no certificate |
| C5 | Conditional exhaustion of angularly enhanced terms | T20 | Specified; no certificate |
| C6 | Quartic power and squeezed cancellation | T17 T18 | Two quartic algebra theorems; full claim open |
| C7 | Independent homogeneous-remapping ensemble variance | T19 | Specified; no certificate |
| C8 | General operator reuse for tensor shear; scalar connection excluded | T03 T10 T20 | Specified; no certificate |

### Full certificate-group map

All 21 complete groups remain open. A supporting pilot does not close its group. Equation numbers refer to the unchanged v1.1.6 manuscript.

| Group | Claims | Numbered equations / tables | Current status |
|---|---|---|---|
| T00 | C1 | 1; 17; 18; 20 | Contract specified; proof open |
| T01 | C1 | 23; 24; 7; 6; 32; III | Contract specified; proof open |
| T02 | C1 | 25; 26 | Euler pilot compiled; screen/formal split compiled; tensor/sphere bridges open |
| T03 | C1 C8 | 27; 28; 29; 30 | Contract specified; proof open |
| T04 | C1 | 16; I | One coefficient sum compiled; table derivation open |
| T05 | C1 | 16; 22 | Contract specified; proof open |
| T06 | C2 | VI B; D1; D2 | Contract specified; proof open |
| T07 | C2 | VI B; 14 | Contract specified; proof open |
| T08 | C2 | 9; 76; D3; D4; D5 | Contract specified; proof open |
| T09 | C2 | 53; 73; 74; 75 | Contract specified; proof open |
| T10 | C2 C8 | VI B | Contract specified; proof open |
| T11 | C3 | 57; 58; 59; 60; 61 | Contract specified; proof open |
| T12 | C3 | 70 | Contract specified; proof open |
| T13 | C3 | 63; 64; 65; 66; 67 | Contract specified; proof open |
| T14 | C4 | 54; 55; 56; 68; 69; 87 | Contract specified; proof open |
| T15 | C3 C4 | 52; 62; F | Contract specified; proof open |
| T16 | C1 C2 | 78; 79; 80; 81; 83; 84; 85 | Contract specified; proof open |
| T17 | C6 | 88; VII | Contract specified; proof open |
| T18 | C6 | 90; 91; C1; C2; C3; C4 | Finite quartic algebra compiled; integral/statistical/analytic bridges open |
| T19 | C7 | VII | Contract specified; proof open |
| T20 | C5 C8 | II; IV; E | Contract specified; proof open |

### Exported theorem map

| Exported theorem | Equation support | Certified scope |
|---|---|---|
| `CMBLean.acceleration_sum` | (16), Table I | Rational coefficient sum, l >= 4 |
| `CMBLean.angular_euler` | (25) | Homogeneous coordinate-polynomial Euler identity |
| `CMBLean.quartic_coefficient` | (C4) | Finite coefficient before averaging, l nonzero |
| `CMBLean.quartic_moment_substitution` | (C4) | Substitution of assumed second/fourth moments |

Detailed hypotheses, source hashes and evidence paths: [theorem-map.csv](theorem-map.csv), [theorem-map.json](theorem-map.json), [CONTRACTS.md](CONTRACTS.md), [AUDIT.md](AUDIT.md).

## Future situation

Continue v1.3 arbitrary-rank angular algebra. Prove the tensor/polynomial and normalisation bridges before claiming PSTF or hierarchy results. Preserve earlier DR bundles and provide a downloadable ZIP at each version increment. Request the latest bundle on a cold start if unavailable. All compilation and scientific execution remain in the cloud.

### v1.3 infrastructure exports

| Theorem | Equation support | Scope |
|---|---|---|
| `CMBLean.screen_tangent` | (19) | Screen algebra or formal polynomial identity; bridges open |
| `CMBLean.screen_of_tangent` | (19) | Screen algebra or formal polynomial identity; bridges open |
| `CMBLean.screen_idempotent` | (19) | Screen algebra or formal polynomial identity; bridges open |
| `CMBLean.screen_radial_zero` | (19) | Screen algebra or formal polynomial identity; bridges open |
| `CMBLean.linear_screen_split` | (26) | Screen algebra or formal polynomial identity; bridges open |
| `CMBLean.formal_direction_sub` | (26) | Screen algebra or formal polynomial identity; bridges open |
| `CMBLean.formal_direction_radial` | (25) | Screen algebra or formal polynomial identity; bridges open |
| `CMBLean.formal_direction_transverse` | (26) | Screen algebra or formal polynomial identity; bridges open |

Latest verification: [successful cloud run](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/40324609098). Current printed types and axiom reports: [types](evidence/angular/exported-types.json), [axioms](evidence/angular/axioms.json). v1.3 is partial; no completed primary claim or full certificate group is claimed.
