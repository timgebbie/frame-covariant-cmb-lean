# Frame-covariant CMB Lean certification bundle

Version: v1.3.3 — Tensor polynomial and rank-two PSTF bridge (build pending)

Formal verification code and evidence for:

> Tim Gebbie, **Frame covariance of CMBR lensing in the exact 1+3 covariant radiation hierarchy.**
> [arXiv:astro-ph/9912072v4](https://arxiv.org/abs/astro-ph/9912072v4).
> Frozen manuscript baseline: `TG-FrameCovariantCMBR-v1.1.6-arxiv-overleaf.zip`.

[Current situation](#current-situation) · [Future situation](#future-situation) ·
[Scientific boundary](#scientific-boundary) · [Reproduce](#reproduce) ·
[Contributors](#contributors) · [AI disclaimer](#ai-disclaimer)

Partial angular/analytic checkpoint. Lean 4.19.0, Lake 5.0.0-6caaee8, mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b; all nine dependency revisions are fixed in lake-manifest.json.

The immutable manuscript is TG-FrameCovariantCMBR-v1.1.6-arxiv-overleaf.zip, SHA-256 bf58004fc640f9c55f4eb2853f2124f01f300d24fe6efaf15fcabf76b929635f. No manuscript changes. The self-contained 1+3 formulation is retained. These proofs do not validate integral_solution.py.

## Current situation

v1.2 is complete. v1.3 remains open. Twenty exported theorems compile, including three new permutation-symmetry results. Full cloud run [40460901181](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/40460901181) passed at `4da704fbe8bd5c8e8bc8df0fe830c863bac60e7f`. All 20 printed types and transitive axiom reports were inspected; dependencies are exactly `propext`, `Classical.choice` and `Quot.sound`. No `sorry`, `admit`, added `axiom` or `native_decide` occurs in project Lean source.

For a continuous multilinear tensor invariant under every slot permutation, all single-slot contractions agree. Its analytic diagonal derivative is therefore n times any chosen contraction, and the screen derivative has the corresponding transverse split. The chosen slot `j : Fin n` explicitly requires positive rank; the earlier sum and radial formulas still cover rank zero. Unit direction is required for physical projector interpretation, although the algebraic split holds without it. No trace-free condition or PSTF contraction formula is assumed.

This completes the symmetry-reduction slice of T02. Tensor/polynomial reconstruction, trace/harmonic correspondence, PSTF projection and intrinsic sphere well-definedness remain open. No complete primary claim or certificate group is certified.

### Eight primary claims

| Claim | Target | Groups | Current evidence |
|---|---|---|---|
| C1 | General angular operator and rank couplings | T00 T01 T02 T03 T04 T05 T16 | Coefficient/Euler pilots; screen/formal, analytic diagonal and symmetric derivative infrastructure; claim open |
| C2 | Threading change and fixed-endpoint sky | T06 T07 T08 T09 T10 T16 | Specified; proof open |
| C3 | Scalar acceleration plus spatial connection bending | T11 T12 T13 T15 | Specified; proof open |
| C4 | Source-distance efficiency | T14 T15 | Specified; proof open |
| C5 | Conditional exhaustion of angularly enhanced terms | T20 | Specified; proof open |
| C6 | Quartic power and squeezed cancellation | T17 T18 | Finite quartic algebra only; claim open |
| C7 | Independent homogeneous-remapping ensemble variance | T19 | Specified; proof open |
| C8 | General operator reuse for tensor shear; scalar connection excluded | T03 T10 T20 | Specified; proof open |

### Full certificate-group map

All 21 groups remain open. Equation and table numbers refer to the frozen v1.1.6 manuscript.

| Group | Claims | Equations / tables | Current status |
|---|---|---|---|
| T00 | C1 | 1; 17; 18; 20 | Contract specified; proof open |
| T01 | C1 | 23; 24; 7; 6; 32; III | Diagonal analytic function available; tensor/polynomial and PSTF equivalence open |
| T02 | C1 | 25; 26 | Analytic symmetric single-contraction derivative compiled; PSTF and sphere bridges open |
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
| T18 | C6 | 90; 91; C1; C2; C3; C4 | Finite quartic algebra compiled; circle/statistical/analytic bridges open |
| T19 | C7 | VII | Contract specified; proof open |
| T20 | C5 C8 | II; IV; E | Contract specified; proof open |

### Complete exported-theorem map

These are supporting statements, not certificates for the complete numbered equations.

| Theorem | Module | Equation support |
|---|---|---|
| `CMBLean.acceleration_sum` | CMBLean.Coefficient | (16) |
| `CMBLean.angular_euler` | CMBLean.Euler | (25) |
| `CMBLean.quartic_coefficient` | CMBLean.Quartic | (C4) |
| `CMBLean.quartic_moment_substitution` | CMBLean.Quartic | (C4) |
| `CMBLean.screen_tangent` | CMBLean.Angular | (19) |
| `CMBLean.screen_of_tangent` | CMBLean.Angular | (19) |
| `CMBLean.screen_idempotent` | CMBLean.Angular | (19) |
| `CMBLean.screen_radial_zero` | CMBLean.Angular | (19) |
| `CMBLean.linear_screen_split` | CMBLean.Angular | (26) |
| `CMBLean.formal_direction_sub` | CMBLean.Angular | (26) |
| `CMBLean.formal_direction_radial` | CMBLean.Angular | (25) |
| `CMBLean.formal_direction_transverse` | CMBLean.Angular | (26) |
| `CMBLean.diagonal_hasFDerivAt` | CMBLean.Diagonal | (25) |
| `CMBLean.diagonal_fderiv` | CMBLean.Diagonal | (25) |
| `CMBLean.diagonal_deriv_apply` | CMBLean.Diagonal | (25) |
| `CMBLean.diagonal_deriv_radial` | CMBLean.Diagonal | (25) |
| `CMBLean.diagonal_fderiv_screen` | CMBLean.Diagonal | (26) |
| `CMBLean.symmetric_slot_equal` | CMBLean.Symmetry | (25) |
| `CMBLean.symmetric_diagonal_derivative` | CMBLean.Symmetry | (25) |
| `CMBLean.symmetric_diagonal_screen` | CMBLean.Symmetry | (26) |

Exact hypotheses, definition restrictions and evidence paths: [theorem-map.csv](theorem-map.csv), [theorem-map.json](theorem-map.json). [CONTRACTS.md](CONTRACTS.md) describes the uncompleted full group targets. [AUDIT.md](AUDIT.md) records the six-part review. Current [printed types](evidence/symmetry/exported-types.json), [axioms](evidence/symmetry/axioms.json) and [build log](evidence/symmetry/build.log) are retained.

## Scientific boundary

A kernel-checked theorem certifies its formal statement under its recorded hypotheses. It does not by itself establish that the definitions represent the manuscript's intended physics. The theorem map and six-part audit record that separate fidelity obligation. No complete primary claim is certified at this checkpoint, and the numerical cosmology implementation is outside scope.

## Repository structure

| Path | Contents |
|---|---|
| `CMBLean/` | Pilot, screen, formal-polynomial and analytic diagonal proofs |
| `Audit.lean` | Printed types and transitive axioms for every exported theorem |
| `theorem-map.csv` / `.json` | Theorem-to-equation map, hypotheses and limitations |
| `CONTRACTS.md` | Specifications for the 21 full certificate groups |
| `AUDIT.md` | Six-part fidelity and scope review |
| `evidence/` | Retained build, type and axiom evidence |
| `scripts/ci-build.sh` | Pinned cloud build and axiom inspection |

## Reproduce

Use the pinned toolchain on Linux and run `bash scripts/ci-build.sh`. GitHub Actions runs the clean cloud build. The script rejects dependency-lock changes and unexpected axioms, and Audit.lean inspects every exported theorem. Source editing and recovery remain in the cloud; no Windows execution is needed.

## Future situation

Continue v1.3 with tensor diagonal-polynomial reconstruction, harmonic/trace correspondence, intrinsic sphere differentiation, PSTF projection and normalisation. Derive the general angular reductions before closing the milestone. Keep physical/geodesic and infinite-series bridges explicit. Preserve exact releases and DR ZIPs at each increment; request the latest bundle if unavailable on a cold start.

## Contributors

| Contributor | Role |
|---|---|
| Tim Gebbie | Manuscript author, scientific direction and project decisions |
| OpenAI Codex (AI assistant) | Assisted theorem specification, Lean implementation and debugging, audit documentation and cloud-build orchestration |

AI-assisted commits use the Git trailer below. This records tool assistance; it does not add an author to the manuscript or imply OpenAI endorsement.

```text
Co-authored-by: OpenAI Codex (AI assistant) <noreply@openai.com>
```

The README records this contribution explicitly; display in GitHub's account-based contributor interface is not guaranteed. See [CONTRIBUTING.md](CONTRIBUTING.md) for the attribution convention.

## AI disclaimer

OpenAI Codex, accessed through ChatGPT, assisted with the code, proof scripts and documentation in this repository. AI-generated statements and explanations may contain errors. Proof acceptance is recorded through Lean's kernel-checked builds and transitive axiom reports; this does not replace review of definitions, hypotheses, manuscript fidelity or physical interpretation. Scientific interpretation and release decisions remain the responsibility of the human maintainer. No AI system is credited as an author of the manuscript, and no endorsement by OpenAI is implied.
