# Continue on main

**Current situation.** The accepted checkpoint is v1.6.4, tested at `5b437a929fe6d7f2dd74edfb728f5c9de5145987`. [Pinned Lean build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49159887847)

The [scalar covariance proof](CMBLean/SkyDerivatives.lean) gives opposite signs for the gradient pair and the temperature–Hessian pair. For a radial potential spectrum, [reflection, coordinate exchange and polar integration](CMBLean/SkyRadial.lean) give the variance in (89),

$$
R=\tfrac12\langle |\boldsymbol{\alpha}|^2\rangle=\frac{1}{4\pi}\int_0^\infty L^3 C^\psi_L\,dL.
$$

The [remapping theorem](CMBLean/SkyScalarPower.lean) now derives the Fourier synthesis of (90) at the selected separation directly from the two scalar second moments.

The scalar fields have homogeneous second moments and integrable spectral moments through order two. For each product, the derivative of the moving factor times the fixed factor has a local integrable bound. The deflection pair is independent of the joint temperature, gradient and Hessian data at both positions. Only the temperature requires second sample derivatives.

The [angular proof](CMBLean/CircleMoments.lean) at v1.6.2 gives (C4) for the retained Taylor polynomial. The integrated remainder in (91) remains open.

The pinned build checked 516 exports. All 506 earlier printed types and transitive axiom sets match v1.6.3. T00–T17 are certified, covering 18 of 21 groups. C1–C4 are certified within their stated hypotheses. T18 remains open and C6 partial. [Verification](evidence/sky-scalar-power/verification.json) [Physics-to-proofs map](README.md#from-the-physics-to-the-formal-proofs)

**Future situation.** Continue T18(iii) from [sky_scalar_remapping](CMBLean/SkyScalarPower.lean) and [sky_correction_integrable](CMBLean/SkySpectrum.lean). Show that two integrable densities with identical synthesis at every separation agree almost everywhere in the plane. Check the Fourier normalisation and apply uniqueness to (90) when the hypotheses hold at every separation. Keep the estimate in (91) separate until the small-$L$ domain, derivative bounds and lens-spectrum tail are explicit. [T18 contract](CONTRACTS.md#t18--quartic-kernel-and-remainder)

Compare the next proof build with the [v1.6.4 evidence](evidence/sky-scalar-power/). Set the baseline in [the axiom check](scripts/check-axioms.py) to `evidence/sky-scalar-power`. Check the new statements and their transitive axioms, retain all previous printed types and update both theorem maps. T19 and T20 are separate.

**Recovery references.** [Version policy](VERSION_POLICY.md) · [Contracts](CONTRACTS.md) · [Fidelity audit](AUDIT.md) · [Source recovery](SOURCE-RECOVERY.md). Earlier design and progress are preserved in [historical handoff](history/HANDOFF.md).
