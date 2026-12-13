# Continue on main

**Current situation.** The accepted checkpoint is v1.6.3, tested at `8895a5fc0fb4e180f793e6bc38876128bdfa1a08`. [Pinned Lean build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49156993840)

At separation $r$, the mean fourth-order term in the product of two copies of (88) equals the Fourier synthesis of the correction in (90) under the covariance hypotheses below. The gradient product gives the squared kernel. The two temperature–Hessian terms each supply half of $-\ell^2 R C_\ell$. The substitution $\boldsymbol{L}=\boldsymbol{\ell}-\boldsymbol{\ell}'$ gives (C1). [Two-position proof](CMBLean/SkyPairPower.lean) · [Fourier proof](CMBLean/SkySpectrum.lean)

The deflection pair is independent of the joint source data at both positions. The proof assumes the indicated products are integrable, the same-position deflection covariance is $R\delta_{ij}$, and the differentiated two-point functions have the stated spectral representations. Integrable second spectral moments justify the convolution and its synthesis with $d^2 k/(2\pi)^2$. The component identity holds almost everywhere.

The [angular proof](CMBLean/CircleMoments.lean) at v1.6.2 gives (C4) for the retained Taylor polynomial. The integrated remainder in (91) remains open.

The pinned build checked 506 exports. All 496 earlier printed types and transitive axiom sets match v1.6.2. T00–T17 are certified, covering 18 of 21 groups. C1–C4 are certified within their stated hypotheses. T18 remains open and C6 partial. [Verification](evidence/sky-pair-power/verification.json) [Physics-to-proofs map](README.md#from-the-physics-to-the-formal-proofs)

**Future situation.** Continue T18(iii) with the covariance hypotheses of [sky_pair_spectrum](CMBLean/SkyPairPower.lean). Starting from homogeneous scalar covariances, justify differentiation under the spectral integral and identify the derivatives with the corresponding field products. Check the opposite signs for the gradient pair and the temperature–Hessian pair. Recover $R=(4\pi)^{-1}\int_0^\infty L^3 C^\psi_L\,dL$ in (89) from isotropy. Distinguish a density identified almost everywhere from a pointwise formula. Keep the derivative bounds and lens-spectrum tail needed for (91) separate. [T18 contract](CONTRACTS.md#t18--quartic-kernel-and-remainder)

Compare the next proof build with the [v1.6.3 evidence](evidence/sky-pair-power/). Set the baseline in [the axiom check](scripts/check-axioms.py) to `evidence/sky-pair-power`. Check the new statements and their transitive axioms, retain all previous printed types and update both theorem maps. T19 and T20 are separate.

**Recovery references.** [Version policy](VERSION_POLICY.md) · [Contracts](CONTRACTS.md) · [Fidelity audit](AUDIT.md) · [Source recovery](SOURCE-RECOVERY.md). Earlier design and progress are preserved in [historical handoff](history/HANDOFF.md).
