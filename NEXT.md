# Continue on main

## Current situation

**Programme II · Lean v2.0.3 · development.** The [v1.1.6 reading](AUDIT.md#programme-i-manuscript-reading) lists 164 observations. The [hierarchy](AUDIT.md#hierarchy-evidence-for-v116) and [Tab. II review](AUDIT.md#tab-ii-and-changes-of-frame) cover 71, including V4-077–085. The nine-coordinate bound is conditional. Adjacent-rank mixing permits a first-order change in the power of a single sky. No Lean proof, manuscript, primary claim status, tag or release has changed.

**Verified v2.0.2 checkpoint.** [Run 49849118025](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49849118025) at [c5866c65be7b059d976810dd1d432bb8cf8e9f07](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/c5866c65be7b059d976810dd1d432bb8cf8e9f07) passed the restored build, all 563 type and axiom comparisons, the [compiled reference check](AUDIT.md#compiled-proof-paths), 37 exact sphere tests and 90 Legendre projections. The 550-file source archive had SHA-256 `cde130fb5641b99104d7a7aee6cbd1e562649b8c5aa88aa5a9a94a2a6fe951f6`. For v2.0.3 the local ledger and observation tests passed. Check the restored cloud build for this revision before citing it. The [dependency table](evidence/programme-ii/v1.1.6-dependencies.csv) can be checked offline.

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
python3 scripts/test-observation.py
python3 scripts/check-editions.py --extract ../paper1-intakes
```

Expect 563 exports, 21 groups and 26 claim links, 71 observations with 295 evidence links, 37 exact sphere tests, 90 Legendre projections and 2,048 signed map variations plus the boost, bending and frame checks, eight source files in three manifests, then 101 numbered rows and 146 labels for v1.1.6 and 116 rows and 164 labels for v1.2.5. Choose a fresh extraction path on a second run. [Offline recovery and exact digests](SOURCE-RECOVERY.md#public-manuscript-intakes). Check [Lean pilots](https://github.com/timgebbie/frame-covariant-cmb-lean/actions?query=branch%3Amain) against the printed SHA before citing a build. [Full reproduction](README.md#reproduce) uses the pinned cloud toolchain. Source review can start without Lean or an earlier chat.

## Future situation

**Next task · v1.1.6 evidence.** Continue [step 2](CONTRACTS.md#independent-claim-reviews-and-comparison) with V4-086–090 (lines 1508–1604). Check the signed Newtonian pair in Eq. (53) against T03 and T09. Trace the intrinsic direction term and the distance weight in Eqs. (54)–(56) through [T14](CONTRACTS.md#t14--line-of-sight-efficiency). Distinguish rotation from displacement and test the two foreground ratios in Fig. 2 on their stated domains. Record what the ratios establish about the observable. Extend the [evidence](evidence/programme-ii/v1.1.6-evidence.csv) and [links](evidence/programme-ii/v1.1.6-links.csv) alongside the [source ledger](evidence/programme-ii/v1.1.6-claims.csv). Account for the remaining observations and unassigned exports before step 3.

Read v1.2.5 independently, then reconcile both editions with the Lean declarations. Keep C9 and C10 provisional. At step 5, once the claim inventory and proof contracts are accepted, apply the [README transition](VERSION_POLICY.md#11-scientific-documentation-and-visual-structure) even where proofs remain open. Preserve the released diagram pending separate review and approval.

This is the sole live handoff. [Proof sequence](CONTRACTS.md#sequential-lean-work-after-reconciliation) · [Version policy](VERSION_POLICY.md#9-programme-ii--extension-to-manuscript-v125) · [Contribution workflow](CONTRIBUTING.md) · [Earlier history](history/HANDOFF.md)
