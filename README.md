# Frame-covariant CMB Lean certification bundle

Version: v1.3.40 — Angular normalization ratios

Formal verification code and evidence for:

> Tim Gebbie, **Frame covariance of CMBR lensing in the exact 1+3 covariant radiation hierarchy.**
> [arXiv:astro-ph/9912072v4](https://arxiv.org/abs/astro-ph/9912072v4).
> Frozen manuscript baseline: `TG-FrameCovariantCMBR-v1.1.6-arxiv-overleaf.zip`.

[Resume on main](V1.3-NEXT.md) · [Contracts](CONTRACTS.md) · [Version policy](VERSION_POLICY.md) · [Reproduce](#reproduce)

## Current situation

**Lean proves both normalization ratios in equation (6).** On the unit sky, $\beta_\ell$ is the squared norm of the angular STF tensor. Its factorial formula makes it positive at every rank. The adjacent-rank quotients are

$$
\frac{\beta_\ell}{\beta_{\ell-1}}=\frac{\ell}{2\ell-1}\quad(\ell\ge1),
\qquad
\frac{\beta_\ell}{\beta_{\ell+1}}=\frac{2\ell+1}{\ell+1}\quad(\ell\ge0).
$$

The pinned build checked 318 exports and their transitive axioms and preserved all 315 previous types. T03 is certified for (27)–(30). The other 20 groups and all eight scientific claims remain open. [Proof](CMBLean/AngularNorm.lean) · [Accepted evidence](evidence/angular-norm-ratios/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/43916484946)

## Future situation

Prove that the all-rank STF projector commutes with pullback by a spatial linear isometry equivalence between rest spaces. Use the transported orthonormal basis and the existing basis-independence theorem. This supplies the explicit isometry statement for the T01 review. [Continue on main](V1.3-NEXT.md)

### Eight primary claims

| Claim | Target | Groups | Current evidence |
|---|---|---|---|
| C1 | General angular operator and rank couplings | T00 T01 T02 T03 T04 T05 T16 | Coefficient/Euler pilots; symmetric derivative, forward polynomial, general-rank uniqueness, symmetrisation/general homogeneous polynomial representation, general-rank metric trace, formal/analytic Laplacian and harmonic correspondence, low-degree cases, basis-independent all-rank tensor STF projection, intrinsic fixed-point characterization and contraction, agreement with the explicit rank-two projector and metric formula, harmonic raising, metric insertion and agreement with the independent STF projection and explicit diagonal contraction rank factor; finite PSTF sky derivative and angular tensor norm βℓ, integrated full contraction, full angular orthogonality (Table III C5.5), one-trace detracing (32), free-index directional contractions (7), STF projector trace (Table III C5.7), free-index angular raising (24), normalization ratios (6) and T03 reductions (27)–(30); claim open |
| C2 | Threading change and fixed-endpoint sky | T06 T07 T08 T09 T10 T16 | Specified; proof open |
| C3 | Scalar acceleration plus spatial connection bending | T11 T12 T13 T15 | Specified; proof open |
| C4 | Source-distance efficiency | T14 T15 | Specified; proof open |
| C5 | Conditional exhaustion of angularly enhanced terms | T20 | Specified; proof open |
| C6 | Quartic power and squeezed cancellation | T17 T18 | Finite quartic algebra only; claim open |
| C7 | Independent homogeneous-remapping ensemble variance | T19 | Specified; proof open |
| C8 | General operator reuse for tensor shear; scalar connection excluded | T03 T10 T20 | T03 certifies the angular algebra for general STF shear and rotation. The physical reuse claim is open. |

### Full certificate-group map

T03 is certified. The other 20 groups remain open. Equation and table numbers refer to the frozen v1.1.6 manuscript.

| Group | Claims | Equations / tables | Current status |
|---|---|---|---|
| T00 | C1 | 1; 17; 18; 20 | Contract specified; proof open |
| T01 | C1 | 23; 24; 7; 6; 32; III | General-rank uniqueness and finite product-sum representatives, plus rank-two polynomial/trace/PSTF bridges compiled; general homogeneous polynomial representation, basis-independent metric trace and formal/analytic trace–Laplacian and harmonic correspondence compiled, including low-degree cases; all-rank coordinate STF projection and plain-product contraction compiled; intrinsic all-rank STF projection and basis independence compiled; rank-two compatibility and explicit metric formula compiled; harmonic polynomial raising coefficient and unique STF representative compiled; identification with the independent tensor projection, diagonal contraction rank factor and degree-zero boundary compiled; tensor raising equality and unit-direction norm βℓ and its integrated full contraction compiled; free-index angular orthogonality and its equal-rank normalization compiled for all ranks (Table III C5.5); one-trace detracing (32) compiled for all applicable ranks; both free-index contractions (7), scalar boundaries and coefficient limits compiled; STF projector trace (Table III C5.7) compiled; free-index angular raising (24) and its scalar boundary compiled; both normalization ratios (6) compiled; the spatial isometry statement is next |
| T02 | C1 | 25; 26 | Analytic symmetric derivative linked to rank-two matrix tensors; screened angular derivative proved for every differentiable extension of a symmetric tensor diagonal; finite PSTF angular-basis rewrite and scalar boundary compiled; infinite-series differentiation and the physical reductions remain open |
| T03 | C1 C8 | 27; 28; 29; 30 | Certified for all ranks. [Joint theorem](CMBLean/AngularReductions.lean) · [Boundary theorems and evidence](evidence/angular-reductions/verification.json) |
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

The [machine-readable theorem map](theorem-map.json) and its [CSV equivalent](theorem-map.csv) give the complete export list. Each row records the scope and outstanding work at the build linked in that row. The group table above gives current coverage. See the [printed types](evidence/angular-norm-ratios/exported-types.json) and [transitive axioms](evidence/angular-norm-ratios/axioms.json) for the accepted build.

## Scientific boundary

The immutable v1.1.6 manuscript archive has SHA-256 `bf58004fc640f9c55f4eb2853f2124f01f300d24fe6efaf15fcabf76b929635f`. The proofs retain its strict 1+3 formulation. [Historical forecasts](PROJECT-FORECAST.md) are planning estimates, not evidence of proof completion.

A kernel-checked theorem certifies its formal statement under its recorded hypotheses. It does not by itself establish that the definitions represent the manuscript's intended physics. The theorem map and historical six-part audits record that separate fidelity obligation. No complete primary claim is certified at this checkpoint, and the numerical cosmology implementation is outside scope.

## Repository structure

| Path | Contents |
|---|---|
| `CMBLean/` | Rest-space angular calculus, arbitrary-rank PSTF tensors and equation reductions |
| `Audit.lean` | Printed types and transitive axioms for every exported theorem |
| `theorem-map.csv` / `.json` | Theorem-to-equation map, hypotheses and limitations |
| `CONTRACTS.md` | Specifications for the 21 full certificate groups |
| `AUDIT.md` | Historical six-part fidelity and scope reviews |
| `evidence/` | Retained build, type and axiom evidence |
| `scripts/ci-build.sh` | Pinned cloud build and axiom inspection |

## Reproduce

Use the pinned toolchain on Linux and run `bash scripts/ci-build.sh`. GitHub Actions runs the clean cloud build. The script rejects dependency-lock changes and unexpected axioms, and Audit.lean inspects every exported theorem. Source editing and recovery remain in the cloud; no Windows execution is needed.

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

