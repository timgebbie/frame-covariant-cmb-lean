# Continue on main

**Current situation.** The accepted checkpoint is v1.7.1, tested at `9889d9b58f0962a631007c0b2dd1080ca86fef00`. [Pinned Lean build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49226090982)

The [observation-map proof](CMBLean/SkyObservation.lean) separates transverse displacement and receiver aberration from the other five components of the map. For fixed signed shifts the remainder divided by observed rank tends to zero. This uses uniform radial, energy and longitudinal bounds and a local baryon-frame tight-coupling hypothesis through the quadrupole. The background depends only on energy. Second-order emission and collisions are accounted for separately.

The [shear proof](CMBLean/SkyShear.lean) gives the same rank weights for general STF shear, including tensor shear. A change of intermediate frames preserves the arrival variation along a common family of rays. The scalar conformal connection cannot supply a tensor polarisation contrast.

The pinned build checked 563 exports. All 554 earlier printed types and transitive axiom sets match v1.7.0. All 21 groups (T00–T20) and eight claims (C1–C8) are certified within their stated domains. [Verification](evidence/sky-observation/verification.json) [Physics-to-proofs map](README.md#from-the-physics-to-the-formal-proofs)

**Pending candidate.** The v1.8.0 package is under review. Compare against all 563 v1.7.1 exports and check the build from the restored source ZIP. Keep the accepted evidence above until verification completes.

**Future situation.** Proceed to the [Programme I closing audit](VERSION_POLICY.md#8-programme-i--completion-and-first-stable-release) against the frozen v1.1.6 manuscript. Reconcile the equations, claims and theorem maps with the printed statements and assumptions. Verify clean reproduction and recovery of the proof evidence before proposing a stable release. Tagging, publication and Programme II remain separate decisions.

No Programme I group is pending. Start with the [intake check](scripts/check-intake.py) and [source identities](SOURCE-RECOVERY.md). Check both directions of the claim and group maps and both theorem-map formats. For the next proof build, set the regression baseline in [the axiom check](scripts/check-axioms.py) to `evidence/sky-observation` and require all 563 printed types and axiom sets to agree. Record any discrepancy against its contract before changing a statement or its status.

**Recovery references.** [Version policy](VERSION_POLICY.md) · [Contracts](CONTRACTS.md) · [Fidelity audit](AUDIT.md) · [Source recovery](SOURCE-RECOVERY.md). Earlier design and progress are preserved in [historical handoff](history/HANDOFF.md).
