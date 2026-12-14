# Continue on main

**Current situation.** The accepted checkpoint is v1.6.7, tested at `44528eb324042406aa7110a504e664de9382e7be`. [Pinned Lean build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49216004380)

The [polar reduction](CMBLean/SkyPolar.lean) identifies the convolution in (C1) with the exact radial integral for every wavevector of length $\ell>0$. The angular origin is arbitrary. The polar Jacobian supplies $L$ and the full turn reduces $(2\pi)^{-2}$ to $(2\pi)^{-1}$. For a continuous temperature spectrum bounded on nonnegative radii and a measurable lens spectrum with integrable third and fifth radial moments, the proof establishes absolute integrability of both the plane slice and the weighted angular mean.

The [plane estimate and limit](CMBLean/SkyPlaneLimit.lean) apply to the explicit density in (90). For fixed $\ell>0$ let $J_n(d)=\int_d^\infty |L^5 P_n(L)|\,dL$ for the lens spectra $P_n$. Assume $J_n(0)>0$, $0<d_n<\ell$, $d_n\to0$, $J_n(d_n)=o(d_n^2J_n(0))$ and the [common local derivative bound](CMBLean/SkyLocal.lean). Then the difference between (90) and the right side of (91) is $o(J_n(0))$. This controls the error even when the quartic bracket vanishes. A limit as $\ell\to\infty$ would require separate hypotheses.

Under the [two-position covariance and independence hypotheses](CMBLean/SkyUniqueness.lean), any other representing density agrees with this radial expression almost everywhere for plane volume. A whole circle has plane measure zero, so this identification alone gives no value on a prescribed circle.

The pinned build checked 543 exports. All 534 earlier printed types and transitive axiom sets match v1.6.6. T00–T18 are certified, covering 19 of 21 groups. C1–C4 and C6 are certified within their stated hypotheses. C8 remains partial. C5 and C7 remain open. [Verification](evidence/sky-polar/verification.json) [Physics-to-proofs map](README.md#from-the-physics-to-the-formal-proofs)

**Future situation.** Continue with [T19 — ensemble variance](CONTRACTS.md#t19--ensemble-variance) for C7. On the product probability space, evaluate a jointly measurable temperature field at an independent measurable random position. Require square integrability at every position and common first and second moments. In Lean, a real value of the integral alone does not establish integrability. Justify integrability and the order of integration. Prove preservation of the mean, second moment and variance without requiring the position map to preserve area or be invertible. Keep the integrated spectral consequence separate from this ensemble statement. T20 remains independent.

Compare the next proof build with the [v1.6.7 evidence](evidence/sky-polar/). Set the baseline in [the axiom check](scripts/check-axioms.py) to `evidence/sky-polar`. Check the new statements and their transitive axioms, retain all previous printed types and update both theorem maps.

**Recovery references.** [Version policy](VERSION_POLICY.md) · [Contracts](CONTRACTS.md) · [Fidelity audit](AUDIT.md) · [Source recovery](SOURCE-RECOVERY.md). Earlier design and progress are preserved in [historical handoff](history/HANDOFF.md).
