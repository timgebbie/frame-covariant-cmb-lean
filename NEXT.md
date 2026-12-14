# Continue on main

**Current situation.** The accepted checkpoint is v1.7.0, tested at `c6aa6377be11d8323db2988ff294914d7b5d87cc`. [Pinned Lean build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49218804554)

The [ensemble theorem](CMBLean/SkyEnsemble.lean) proves that sampling a real field at an independent measurable position preserves its mean $m_1$, second moment $m_2$ and variance $m_2-m_1^2$. The field is jointly measurable and square integrable at each position, with the same two moments everywhere. Independence is expressed by the product probability law. The position map may be many-to-one or constant.

The [integrated power theorem](CMBLean/SkyIntegratedPower.lean) gives zero integrated change when integrable spectra represent the two variances at zero separation. For the fourth-order correction in (90), the proof uses (89) to establish cancellation directly under the second spectral moment and radial potential hypotheses. Neither argument requires the squeezed approximation (91). Individual multipoles and the spatial average on a realised sky can change.

The pinned build checked 554 exports. All 543 earlier printed types and transitive axiom sets match v1.6.7. T00–T19 are certified, covering 20 of 21 groups. C1–C4, C6 and C7 are certified under their stated hypotheses. C5 is open and C8 remains partial. [Verification](evidence/sky-ensemble/verification.json) [Physics-to-proofs map](README.md#from-the-physics-to-the-formal-proofs)

**Future situation.** Continue with [T20 — conditional enhanced-term classification](CONTRACTS.md#t20--conditional-enhanced-term-classification) for C5 and C8. Use Tables II and IV, §V H and Apps. E and G. Enumerate the nine observation-map components and expand the retained bilinear terms. Under the background symmetries, radial derivative bound and low-rank emission assumption in the baryon frame, show that only transverse displacement and receiver aberration differentiate the high-rank sky. State the tight-coupling assumptions and treat collisions separately. Use the [general angular operator](CMBLean/AngularReductions.lean) and [fixed-endpoint result](CMBLean/FixedEndpoint.lean) for C8. Explain why general STF shear admits a tensor contribution while the scalar conformal calculation cannot determine a tensor lensing amplitude.

Compare the next proof build with the [v1.7.0 evidence](evidence/sky-ensemble/). Set the baseline in [the axiom check](scripts/check-axioms.py) to `evidence/sky-ensemble`. Check the new statements and their transitive axioms, retain all previous printed types and update both theorem maps.

**Recovery references.** [Version policy](VERSION_POLICY.md) · [Contracts](CONTRACTS.md) · [Fidelity audit](AUDIT.md) · [Source recovery](SOURCE-RECOVERY.md). Earlier design and progress are preserved in [historical handoff](history/HANDOFF.md).
