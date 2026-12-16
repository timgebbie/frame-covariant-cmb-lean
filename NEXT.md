# Continue on main

## Current situation

**Programme II · Lean v2.0.2 · development.** Both frozen intakes are recoverable. The [v1.1.6 source reading](AUDIT.md#programme-i-manuscript-reading) records 164 observations. The [hierarchy review](AUDIT.md#hierarchy-evidence-for-v116) examines 62 of them, V4-013, V4-019–020, V4-027–076 and V4-115–123. At rank two the separate mixed-shear projection gives 16/7 − 6/7 = 10/7. The streaming and scattering assumptions remain explicit. No proof, manuscript, claim status, tag or release has changed.

**Verified v2.0.2 checkpoint.** [Run 49849118025](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49849118025) at [c5866c65be7b059d976810dd1d432bb8cf8e9f07](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/c5866c65be7b059d976810dd1d432bb8cf8e9f07) passed the restored build, all 563 type and axiom comparisons, the [compiled reference check](AUDIT.md#compiled-proof-paths), 37 exact sphere tests and 90 Legendre projections. The 550-file source archive had SHA-256 `cde130fb5641b99104d7a7aee6cbd1e562649b8c5aa88aa5a9a94a2a6fe951f6`. This handoff changes documentation only. The [dependency table](evidence/programme-ii/v1.1.6-dependencies.csv) can be checked offline.

**Programme I · Lean v1.8.0 · released.** [f3e2595924d2f6bcb24427d739ea39a8bb7cc04f](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/f3e2595924d2f6bcb24427d739ea39a8bb7cc04f) · [Final build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49239314136) · [DOI](https://doi.org/10.5281/zenodo.25182502). C1–C8 and T00–T20 retain their [recorded scope](CONTRACTS.md) for v1.1.6. The 563 printed types and axiom sets are unchanged. [Earlier restored build](evidence/programme-i/verification.json) · [Distribution identity](SOURCE-RECOVERY.md#programme-i-release-candidate)

### Resume from a fresh checkout

Use Git and Python 3.10 or newer. Start in a directory with room for two new folders. From an existing clean clone on main, begin at `git rev-parse HEAD`.

```bash
git clone --branch main https://github.com/timgebbie/frame-covariant-cmb-lean.git
cd frame-covariant-cmb-lean
git rev-parse HEAD
python3 scripts/check-release.py
python3 scripts/check-hierarchy.py
python3 scripts/test-hierarchy.py
python3 scripts/test-aligned.py
python3 scripts/check-editions.py --extract ../paper1-intakes
```

Expect 563 exports, 21 groups and 26 claim links, 62 observations with 214 evidence links, 37 exact sphere tests and 90 Legendre projections, eight source files in three manifests, then 101 numbered rows and 146 labels for v1.1.6 and 116 rows and 164 labels for v1.2.5. Choose a fresh extraction path on a second run. [Offline recovery and exact digests](SOURCE-RECOVERY.md#public-manuscript-intakes). Check [Lean pilots](https://github.com/timgebbie/frame-covariant-cmb-lean/actions?query=branch%3Amain) against the printed SHA before citing a build. [Full reproduction](README.md#reproduce) uses the pinned cloud toolchain. Source review can start without Lean or an earlier chat.

## Future situation

**Next task · v1.1.6 evidence.** Continue [step 2](CONTRACTS.md#independent-claim-reviews-and-comparison) with V4-077–085 (lines 1291–1507) and the hypotheses behind Tab. II. Trace the nine arguments and the limits of [T20](CONTRACTS.md#t20--conditional-enhanced-term-classification). Separate the linear redshift, transverse displacement and observer boost from the terms suppressed by baryon-frame tight coupling or the radial-scale assumption. Test the exact endpoint and boost statements against T06–T10 before attributing equivalence to the two threadings. Extend the [evidence](evidence/programme-ii/v1.1.6-evidence.csv) and [links](evidence/programme-ii/v1.1.6-links.csv) alongside the [source ledger](evidence/programme-ii/v1.1.6-claims.csv). Review the remaining keys and unassigned exports before moving to step 3.

Read v1.2.5 independently, then reconcile both editions with the Lean declarations. Keep C9 and C10 provisional. At step 5, once the claim inventory and proof contracts are accepted, apply the [README transition](VERSION_POLICY.md#11-scientific-documentation-and-visual-structure) even where proofs remain open. Preserve the released diagram pending separate review and approval.

This is the sole live handoff. [Proof sequence](CONTRACTS.md#sequential-lean-work-after-reconciliation) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Contribution workflow](CONTRIBUTING.md) · [Earlier history](history/HANDOFF.md)
