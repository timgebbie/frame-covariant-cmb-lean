# Frame-covariant CMB Lean certification bundle

Version: v1.3.46 — Projected photon direction rate

Formal verification code and evidence for:

> Tim Gebbie, **Frame covariance of CMBR lensing in the exact 1+3 covariant radiation hierarchy.**
> [arXiv:astro-ph/9912072v4](https://arxiv.org/abs/astro-ph/9912072v4).
> Frozen manuscript baseline: `TG-FrameCovariantCMBR-v1.1.6-arxiv-overleaf.zip`.

[Resume on main](V1.3-NEXT.md) · [Contracts](CONTRACTS.md) · [Version policy](VERSION_POLICY.md) · [Reproduce](#reproduce)

## Current situation

Differentiating $e=p/E-u$ along the affine ray, adding the connection and projecting into the observer rest space gives $h\nabla_p e=-E K_\perp$ in (18). The vector $K$ in (19) is the sum of acceleration, raised shear on $e$, and the rotation vector with pairing $\varepsilon(y,e,\omega)$ against a test vector $y$. In a positive orthonormal frame with $e=b_1$ and $\omega=b_2$, the rotation contribution to the rate has $b_0$-component $-E$. [Lean proof](CMBLean/PhotonDirectionRate.lean)

The [photon energy rate](evidence/photon-energy-rate/verification.json) and [bolometric energy integral](evidence/bolometric-energy/verification.json) supply the other established T00 results.

The pinned build checked 336 exports and preserved all 332 previous theorem types and axiom reports. T01, T02 and T03 are certified. T00 remains open for brightness transport; all eight primary claims are open. [Evidence](evidence/photon-direction-rate/verification.json) · [Pinned build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/45957878491)

## Future situation

Derive the energy-integrated brightness equation (20) from phase-space transport. Use (17)–(19) for the photon rates, the proved bolometric energy identity, and explicit domination hypotheses for spacetime and direction differentiation. Carry the collision functional as input. [Continue on main](V1.3-NEXT.md)

### Eight primary claims

| Claim | Target | Groups | Current evidence |
|---|---|---|---|
| C1 | General angular operator and rank couplings | T00 T01 T02 T03 T04 T05 T16 | T01 certifies the PSTF basis and normalization, T02 its angular derivative and T03 the four angular reductions. Physical transport, hierarchy coefficients and mode projection remain open. |
| C2 | Threading change and fixed-endpoint sky | T06 T07 T08 T09 T10 T16 | Specified; proof open |
| C3 | Scalar acceleration plus spatial connection bending | T11 T12 T13 T15 | Specified; proof open |
| C4 | Source-distance efficiency | T14 T15 | Specified; proof open |
| C5 | Conditional exhaustion of angularly enhanced terms | T20 | Specified; proof open |
| C6 | Quartic power and squeezed cancellation | T17 T18 | Finite quartic algebra only; claim open |
| C7 | Independent homogeneous-remapping ensemble variance | T19 | Specified; proof open |
| C8 | General operator reuse for tensor shear; scalar connection excluded | T03 T10 T20 | T03 certifies the angular algebra for general STF shear and rotation. The physical reuse claim is open. |

### Full certificate-group map

T01, T02 and T03 are certified. The other 18 groups remain open. Equation and table numbers refer to the frozen v1.1.6 manuscript.

| Group | Claims | Equations / tables | Current status |
|---|---|---|---|
| T00 | C1 | 1; 17; 18; 20 | Photon rates (17)–(19) and bolometric integration proved. Brightness transport (20) remains open. |
| T01 | C1 | 23; 24; 7; 6; 32; III | Certified for every rank. [Contract and theorem index](CONTRACTS.md#t01--pstfpolynomial-equivalence) |
| T02 | C1 | 25; 26 | Certified for finite skies and for infinite skies under the stated convergence hypotheses. [Evidence](evidence/infinite-angular-sky/verification.json) |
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

The [machine-readable theorem map](theorem-map.json) and its [CSV equivalent](theorem-map.csv) give the complete export list. Each row records the scope and outstanding work at the build linked in that row. The group table above gives current coverage. See the [printed types](evidence/photon-direction-rate/exported-types.json) and [transitive axioms](evidence/photon-direction-rate/axioms.json) for the accepted build.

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

