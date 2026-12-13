# Continue on main

**Current situation.** The accepted checkpoint is v1.6.2, tested at `1de554a6ed7e27bf72c89c34341627025a24d95a`. [Pinned Lean build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49134930904)

With $\mu=\cos\theta$ and measure $d\theta/(2\pi)$ over a full turn, all odd moments vanish and the second and fourth moments are $1/2$ and $3/8$. For $\ell>0$ the angular mean of the terms through degree four in $L$ is

$$
\frac{\ell^2L^2}{2} C_\ell +
L^4\left(C_\ell+\frac{17}{16}\ell C'_\ell+\frac{3}{16}\ell^2 C''_\ell\right).
$$

For $C_\ell=A\ell^{-n}$ the quartic coefficient reduces to $(n-2)(3n-8)C_\ell/16$. [Angular proof](CMBLean/CircleMoments.lean)

The calculation uses the retained Taylor polynomial in [Quartic.lean](CMBLean/Quartic.lean). It establishes the angular expression in (C4). The statistical derivation and the integrated remainder remain open.

The pinned build checked 496 exports. All 485 earlier printed types and transitive axiom sets match v1.6.1. T00–T17 are certified, covering 18 of 21 groups. C1–C4 are certified within their stated hypotheses. T18 remains open and C6 partial. [Verification](evidence/circle-moments/verification.json) [Physics-to-proofs map](README.md#from-the-physics-to-the-formal-proofs)

**Working situation.** The package is v1.6.3; flat-sky spectral synthesis and two-position remapping extensions are pending (ten theorem-map entries). The latest proof-development commit at migration is `90fd6283b9bd0dadaf8564089646b7bf4c2841bc`. No new certification is inferred from the package version or committed declarations. Check the pinned build and compare with the accepted v1.6.2 evidence before advancing acceptance.

**Future situation.** Continue T18(iii) from [the remapping calculation](CMBLean/RemapPower.lean). Fix the flat-sky Fourier convention and express the two-point temperature and deflection covariances for independent homogeneous isotropic fields. Derive the gradient product and temperature–Hessian terms of (90), checking the measure $d^2\ell'/(2\pi)^2$, the subtraction $-\ell^2 R C_\ell$ and the integrability needed for each interchange. Then verify the change of variables to (C1). Keep the estimate in (91) separate until the derivative bounds, integration domain and lens-spectrum tail are explicit. [T18 contract](CONTRACTS.md#t18--quartic-kernel-and-remainder)

Compare the next proof build with the [v1.6.2 evidence](evidence/circle-moments/). Set the baseline in [the axiom check](scripts/check-axioms.py) to `evidence/circle-moments`. Check the new statements and their transitive axioms, retain all previous printed types and update both theorem maps. T19 and T20 are separate.

**Recovery references.** [Version policy](VERSION_POLICY.md) · [Contracts](CONTRACTS.md) · [Fidelity audit](AUDIT.md) · [Source recovery](SOURCE-RECOVERY.md). Earlier design and progress are preserved in [historical handoff](history/V1.3-HANDOFF.md).
