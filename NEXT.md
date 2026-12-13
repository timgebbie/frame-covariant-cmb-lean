# Continue on main

**Current situation.** The accepted checkpoint is v1.6.5, tested at `f6c88dca9596f260d49d05208378ff9ce2cf80bf`. [Pinned Lean build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49162217768)

The [spectral identification theorem](CMBLean/SkyUniqueness.lean) proves that the density in (90) represents the fourth-order remapping mean at every separation. An integrable real density represents that same mean if and only if it agrees almost everywhere with (90). The change of variables gives (C1) with the same qualification. The correction may have either sign.

The [scalar covariance hypotheses](CMBLean/SkyScalarPower.lean) include homogeneous second moments, integrable spectral moments through second order, locally dominated sample derivatives in the indicated products and a radial potential spectrum. The two deflections jointly are independent of the source data at both positions for every position pair. Synthesis uses $e^{i k\cdot r}$ and $d^2 k/(2\pi)^2$.

The [angular proof](CMBLean/CircleMoments.lean) at v1.6.2 gives (C4) for the retained Taylor polynomial. The integrated remainder in (91) remains open.

The pinned build checked 522 exports. All 516 earlier printed types and transitive axiom sets match v1.6.4. T00–T17 are certified, covering 18 of 21 groups. C1–C4 are certified within their stated hypotheses. T18 remains open and C6 partial. [Verification](evidence/sky-uniqueness/verification.json) [Physics-to-proofs map](README.md#from-the-physics-to-the-formal-proofs)

**Future situation.** Continue T18 with the passage from (C1) and (C4) to (91). Use the [radial normalisation](CMBLean/SkyRadial.lean) and [retained angular mean](CMBLean/CircleMoments.lean) to prove cancellation of the quadratic term against $-\ell^2 R C_\ell$ and recover the $L^5 C^\psi_L/(2\pi)$ weight under explicit integrability hypotheses. Separate that finite calculation from an estimate for the exact integrand. Specify the local domain with $\ell>0$, derivative bounds and a lens-spectrum tail condition before asserting an asymptotic result. [T18 contract](CONTRACTS.md#t18--quartic-kernel-and-remainder)

Compare the next proof build with the [v1.6.5 evidence](evidence/sky-uniqueness/). Set the baseline in [the axiom check](scripts/check-axioms.py) to `evidence/sky-uniqueness`. Check the new statements and their transitive axioms, retain all previous printed types and update both theorem maps. T19 and T20 are separate.

**Recovery references.** [Version policy](VERSION_POLICY.md) · [Contracts](CONTRACTS.md) · [Fidelity audit](AUDIT.md) · [Source recovery](SOURCE-RECOVERY.md). Earlier design and progress are preserved in [historical handoff](history/HANDOFF.md).
