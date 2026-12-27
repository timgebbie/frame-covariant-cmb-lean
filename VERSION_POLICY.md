# Version and Release Policy — Frame-covariant CMB Lean certification

**Status:** Adopted by the maintainer on 13 December 2026. Includes the approved handoff migration and targeted repository hygiene review.  
**Programme II:** The maintainer authorised opening v2.0.0 on main on 14 December 2026. This is a development checkpoint.

**Repository:** `timgebbie/frame-covariant-cmb-lean`  
**Planning reference:** 13 December 2026 repository inspection.  
**Version convention:** `MAJOR.MINOR.PATCH`; stable release tags `vMAJOR.MINOR.PATCH`.  
**Scientific sources:** Paper 1, v1.1.6 (arXiv v4) and, following completion of the first programme, v1.2.5 (arXiv v5).

This policy adapts the general Version and Release Policy template of 12 November 2026 to the existing Lean workflow. The maintainer approved its adoption, the documentary migration and the targeted hygiene review on 13 December 2026. It does not authorise unrelated changes to either repository, the manuscripts, accepted proof sources or evidence, scientific scope, branches or release tags.

## 1. Purpose and scope

The project formally certifies the mathematical statements of Paper 1, *Frame-covariant CMB*, in its strict 1+3 covariant formulation. The policy supports scientific development, recovery, reproducibility and release provenance. It does not determine the order in which individual mathematical difficulties must be resolved.

The programme has two successive scientific baselines:

- **Programme I (`v1.x.y`):** complete the existing certification programme against frozen manuscript v1.1.6, preserving the eight primary claims C1–C8 and certificate groups T00–T20.
- **Programme II (`v2.x.y`):** inherit the accepted Programme I mathematics and close the certification gaps introduced or exposed by frozen manuscript v1.2.5. The extent of the additional proof work is determined by a source and theorem reconciliation, not by a predetermined theorem count.

A Lean theorem establishes its precise formal statement under its stated hypotheses. Certification of a manuscript claim additionally requires fidelity to the intended physical and mathematical statement. Neither a build nor an export count alone establishes that fidelity.

## 2. Version conventions

| Component | Project-specific meaning |
|---|---|
| `MAJOR` | A distinct accepted scientific certification baseline; 1 for manuscript v1.1.6 and 2 for manuscript v1.2.5. A change of baseline requires explicit approval. |
| `MINOR` | A separately reviewable substantive mathematical or certification milestone within that baseline. |
| `PATCH` | Incremental supporting proofs, compatible refinements, proof repairs or evidence corrections within a milestone. Changes to accepted conclusions or hypotheses require explicit review and an appropriate version increment. |
| `-rc.N` | An optional release candidate submitted for evaluation; not an accepted stable release. |

The numeric package version is recorded in `lakefile.toml`. A documentation-only correction need not increment it, provided the correction neither changes a scientific claim nor silently changes the status of evidence. Historical package versions retain their original meanings, even where their actual development order differs from the prospective stage plan.

### 2.1 Actual release version

A stable tag must use the **actual accepted package version** of the release commit. The first release need not be `v1.0.0`; the second need not be `v2.0.0`. Do not renumber completed development to obtain a round release number, and do not tag a bare `v1` or `v2` as a substitute for the full version.

The release sequence (first release, second programme release, subsequent correction release) is descriptive, not a version counter. For example, if Programme I closes at `1.8.3`, its first stable tag is `v1.8.3`. If Programme II closes at `2.5.2`, its stable tag is `v2.5.2`. Both examples are illustrative, not reserved tags. The actual final minor and patch numbers depend on the work completed.

Suggested release titles, independent of the final tag numbers:

- Paper 1 — Formal Certification of the Original Framework (arXiv v4).
- Paper 1 — Extended Formal Certification (arXiv v5).

## 3. Distinct version identities

| Identity | Record |
|---|---|
| Lean package version | `lakefile.toml` at an identifiable commit. |
| Scientific manuscript revision | v1.1.6 or v1.2.5; independent of the Lean package number. |
| arXiv edition | v4 or v5 of `astro-ph/9912072`; record the exact edition. |
| Development checkpoint | Source revision under development, possibly containing pending proofs. |
| Accepted checkpoint | Reviewed result supported by the required proof and fidelity evidence. |
| Git commit | Full SHA identifying exact source bytes. |
| Release candidate | Explicitly identified source proposed for stable release. |
| Stable tag | Immutable Git reference to the approved release commit. |
| Published release | Actual distribution or GitHub release associated with that tag. |
| Evidence identity | Tested source SHA, dependency pins, build/run identifiers, report or artifact hashes where available. |

A package version, commit message, successful workflow, acceptance decision, tag and published release are distinct records. None is inferred solely from another. A version string does not establish acceptance or publication.

### Paper 1 references

**Paper 1 editions.** Programme I uses **arXiv v4 (manuscript v1.1.6)**. Programme II uses **arXiv v5 (manuscript v1.2.5)**. Lean package versions identify builds independently.

In a single-edition section, state the edition once in the heading, opening sentence or column heading. It governs all following references within that block. In a comparison, identify each side explicitly, including sections, tables, figures and appendices. Use **v4 Eq. (40)** and **v5 Eq. (40)** even though the number is unchanged. For relocated material write **v4 Eqs. (41)–(51)** and **v5 Eqs. (J1)–(J11)**. Cite other publications by author or identifier, with their own numbering.

Check the [equation correspondence](evidence/programme-ii/equations.csv) and [label index](evidence/programme-ii/labels.csv) against the statement, hypotheses and conventions. V4- and V5- prefixes identify observations. Keep the full manuscript version, source identity and original anchors in formal evidence. Claim C1 and v5 Eq. (C1) refer to different things.

## 4. Immutable manuscript baselines

The manuscript sources are maintained independently in the [reproducibility repository, `source/`](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source). Neither the Lean project nor a later manuscript edition may overwrite an earlier frozen source or its original evidence.

| Programme | Manuscript | Reference source |
|---|---|---|
| I | v1.1.6 / [arXiv v4](https://arxiv.org/abs/astro-ph/9912072v4) | [`source/source-v1.1.6/`](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source/source-v1.1.6) |
| II | v1.2.5 / [arXiv v5](https://arxiv.org/abs/astro-ph/9912072v5) | [`source/source-v1.2.5/`](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source/source-v1.2.5) |

Programme I remains governed by the original Lean intake in [`SOURCE-RECOVERY.md`](SOURCE-RECOVERY.md). It records the archive `TG-FrameCovariantCMBR-v1.1.6-arxiv-overleaf.zip`, SHA-256 `bf58004fc640f9c55f4eb2853f2124f01f300d24fe6efaf15fcabf76b929635f`, and the manuscript member digest `84a05e1d8a0485abc99f9fec0a6b5a4bc312376c7a95c6e9f79cccad8c5182d3`.

The public v1.1.6 ZIP, `TG-FrameCovariantCMBR-v1.1.6-arxiv.zip`, has SHA-256 `a8b026b37ff3ada242a88b0a7e5bf00a97abd2a0da8c1d9b654b0e801aa2c4c3`. [Recovery](SOURCE-RECOVERY.md#public-manuscript-intakes) reproduces the original TeX digest by restoring the bibliography filename in memory. Keep the original Overleaf archive identity and historical maps intact.

The v1.2.5 source frozen on 13 December 2026 is `TG-FrameCovariantCMBR-v1.2.5-arxiv.zip`, SHA-256 `d0f90d4536136f1212be47cd332ea5b556514c8a3ff3b091a1062e659e50e851`. The [manifest repair](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/commit/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9) covers the archive, independent script and both results. The [intake record](evidence/programme-ii/sources.json) pins both archives, their members and the three manifests.

For each baseline preserve the exact source commit or immutable archive identity, manuscript member digests, equation and label inventories, assumptions, figure/table references and relevant independent checks. Algebra and numerical checks supplement formal proofs; they do not replace them. Preserve the original edition-specific equation numbering in historical maps.

## 5. Historical version ledger and reconciliation

### 5.1 Evidence classifications

Use the template's distinction between verified release, source-evidenced milestone, commit-message-evidenced milestone, candidate, historical placeholder, proposed milestone and unverified assertion. In addition, record proof acceptance separately from publication. A milestone described as certified in an existing map is a source-evidenced certification record until its build, source identity and contract have been reconciled.

The ledger began with the repository inspection of 13 December 2026. The 14 December closing review reconciled the recorded group milestones with the package at each tested source revision. Version identifiers in this ledger document development and do not imply historical publication.

### 5.2 Programme I — stage-level ledger

| Version / stage | Scientific scope or milestone | Evidence and recorded status |
|---|---|---|
| v1.1.x | Specifications and frozen manuscript intake | Frozen intake and contracts retained. The v1.1.2 pilot preparation is recorded at `3bebf90a0c582ac4c94e729d452bdc4c795b9897` (26 October 2026). |
| v1.2.x | Lean environment and pilot proofs | The [pilot evidence](evidence/pilots/) and consolidation commit `6ab4936a7778cb0b55cb4239c1febb08b99c3c3b` (26 October 2026) document v1.2.0. |
| v1.3.x | General tensor–polynomial equivalence, PSTF, trace, sphere calculus, angular and hierarchy reductions; aligned coefficients | Historical handoff and certificate map record substantial certified development. Individual checkpoints below. |
| v1.4.x | Photon maps, bolometric boost, moving screen and multipole relabelling | T06–T09 recorded certified at v1.4.0–v1.4.3. |
| v1.5.x | Fixed-endpoint sky, conformal connection, normalisation, curvature potential and line-of-sight efficiency | T10–T14 recorded certified at v1.5.0–v1.5.4. |
| v1.6.0 | Point-mass normalisation | T15 recorded certified. |
| v1.6.1 | Cubic cancellation and quartic remapping coefficients | T17 recorded certified within independence hypotheses. |
| v1.6.2 | Circle moments and retained angular average | Accepted checkpoint in handoff: 496 audited exports; T18 partial, T19–T20 open. |
| v1.6.3–v1.6.7 | Flat-sky synthesis, independent remapping, spectral identification and the qualified remainder | The pending v1.6.3 work at the planning snapshot was followed by the five checkpoints in §5.4. T18 certified at v1.6.7. |
| v1.7.0–v1.7.1 | Ensemble variance, conditional enhanced terms and STF shear reuse | T19 and T20 certified. Programme I now covers C1–C8 under the recorded hypotheses. |
| v1.8.0 | Consolidated fidelity and recovery review | [First stable release](https://github.com/timgebbie/frame-covariant-cmb-lean/releases/tag/v1.8.0) against v1.1.6, 14 December 2026. [Zenodo](https://doi.org/10.5281/zenodo.25182502) |

### 5.3 Recorded certificate milestones

The [group index](certificate-groups.csv) gives the scientific anchors. The table records the source commit date (UTC), package version, tested SHA and evidence for each completed group. The v1.8.0 review checked each recorded version at its Git revision and compared the retained types and axiom sets with the 563-export baseline. Earlier builds were not individually rerun. T16 retains its original position in the development sequence. At the initial inspection T18 had reached the circle moments at v1.6.2 and T19 and T20 were open.

| Group | Version | Mathematical milestone | Date (UTC) | Tested revision and evidence |
|---|---|---|---|---|
| T00 | v1.3.47 | Photon rates and brightness Liouville | 2026-11-27 | [`6f925a6616a7b6de9c1919c14eb1a437c0d6ec18`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/6f925a6616a7b6de9c1919c14eb1a437c0d6ec18) · [339 exports](evidence/brightness-liouville/verification.json) |
| T01 | v1.3.42 | PSTF–polynomial equivalence and normalisation | 2026-11-21 | [`105b3ece8b91864c2d509573cea91400e82c4080`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/105b3ece8b91864c2d509573cea91400e82c4080) · [323 exports](evidence/harmonic-fixed-points/verification.json) |
| T02 | v1.3.43 | Angular derivative and rank | 2026-11-21 | [`420f887b801b46287f61631172edab642910b1b8`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/420f887b801b46287f61631172edab642910b1b8) · [326 exports](evidence/infinite-angular-sky/verification.json) |
| T03 | v1.3.33 | Acceleration, shear and rotation reductions | 2026-11-15 | [`2808f06cad976316ba6c84df197f4c8a12388e2d`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/2808f06cad976316ba6c84df197f4c8a12388e2d) · [276 exports](evidence/angular-reductions/verification.json) |
| T04 | v1.3.52 | Hierarchy coefficient table | 2026-12-03 | [`925832e2b09b4b9f3eea7d728374d026393b5bf6`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/925832e2b09b4b9f3eea7d728374d026393b5bf6) · [363 exports](evidence/hierarchy-table/verification.json) |
| T05 | v1.3.48 | Top-rank shear sign | 2026-11-27 | [`fdb4ad39e35b8c71e58b094029f40e94c8882682`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/fdb4ad39e35b8c71e58b094029f40e94c8882682) · [343 exports](evidence/shear-top-hierarchy/verification.json) |
| T06 | v1.4.0 | Exact photon frame map | 2026-12-10 | [`383324b1a1400f7fc18ee5ccc99aa73ea1c45a41`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/383324b1a1400f7fc18ee5ccc99aa73ea1c45a41) · [388 exports](evidence/photon-boost/verification.json) |
| T07 | v1.4.1 | Fourth-power brightness boost | 2026-12-12 | [`ec8c8ef4d60d55039df30950846918a32016498e`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/ec8c8ef4d60d55039df30950846918a32016498e) · [393 exports](evidence/brightness-boost/verification.json) |
| T08 | v1.4.2 | Moving-screen rate shift | 2026-12-12 | [`bc1d65ff506159c4b5c650931ba73086be7b779b`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/bc1d65ff506159c4b5c650931ba73086be7b779b) · [401 exports](evidence/moving-screen/verification.json) |
| T09 | v1.4.3 | Multipole relabelling | 2026-12-12 | [`992000b21e2adbc71153c6a4dfeabe76598945a1`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/992000b21e2adbc71153c6a4dfeabe76598945a1) · [408 exports](evidence/multipole-relabelling/verification.json) |
| T10 | v1.5.0 | Fixed-endpoint frame covariance | 2026-12-13 | [`33034121606d649dfbf6d9300dd0f6c7528abeea`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/33034121606d649dfbf6d9300dd0f6c7528abeea) · [425 exports](evidence/fixed-endpoint/verification.json) |
| T11 | v1.5.1 | Conformal spatial connection | 2026-12-13 | [`bf019683af97a1e7bc028495a5387675714a6131`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/bf019683af97a1e7bc028495a5387675714a6131) · [437 exports](evidence/conformal-connection/verification.json) |
| T12 | v1.5.2 | Conformal normalisation cancellation | 2026-12-13 | [`4ed6d6a99f64ad1256079dadeea4c6b4b00b1051`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/4ed6d6a99f64ad1256079dadeea4c6b4b00b1051) · [452 exports](evidence/conformal-normalisation/verification.json) |
| T13 | v1.5.3 | Scalar curvature potential | 2026-12-13 | [`a545b3f1a0cbfb505afb683ea06267ff366cb94a`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/a545b3f1a0cbfb505afb683ea06267ff366cb94a) · [463 exports](evidence/curvature-potential/verification.json) |
| T14 | v1.5.4 | Line-of-sight efficiency | 2026-12-13 | [`feb047e0e307e7d152951bbe38c94b32e381e938`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/feb047e0e307e7d152951bbe38c94b32e381e938) · [475 exports](evidence/line-of-sight/verification.json) |
| T15 | v1.6.0 | Point-mass normalisation | 2026-12-13 | [`e13a44e882cccf41e708763c32485e53a32bf23e`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/e13a44e882cccf41e708763c32485e53a32bf23e) · [479 exports](evidence/point-mass/verification.json) |
| T16 | v1.3.58 | Aligned coefficients and residual, in stated rank domains | 2026-12-10 | [`8cbbe4c44581619bd2a35b29e699faf9cceb58f7`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/8cbbe4c44581619bd2a35b29e699faf9cceb58f7) · [384 exports](evidence/aligned-residual/verification.json) |
| T17 | v1.6.1 | Cubic cancellation and quartic scaling | 2026-12-13 | [`52b34c1a3209d1b9e61e5040819a8769bbe9cb9a`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/52b34c1a3209d1b9e61e5040819a8769bbe9cb9a) · [485 exports](evidence/remap-power/verification.json) |
| T18 | v1.6.7 | Quartic spectrum and squeezed remainder at fixed rank | 2026-12-14 | [`44528eb324042406aa7110a504e664de9382e7be`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/44528eb324042406aa7110a504e664de9382e7be) · [543 exports](evidence/sky-polar/verification.json) |
| T19 | v1.7.0 | Ensemble variance and integrated change | 2026-12-14 | [`c6aa6377be11d8323db2988ff294914d7b5d87cc`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/c6aa6377be11d8323db2988ff294914d7b5d87cc) · [554 exports](evidence/sky-ensemble/verification.json) |
| T20 | v1.7.1 | Conditional enhanced terms and tensor shear | 2026-12-14 | [`9889d9b58f0962a631007c0b2dd1080ca86fef00`](https://github.com/timgebbie/frame-covariant-cmb-lean/commit/9889d9b58f0962a631007c0b2dd1080ca86fef00) · [563 exports](evidence/sky-observation/verification.json) |

### 5.4 Selected checkpoint anchors

| Checkpoint | Source / evidence | Classification |
|---|---|---|
| v1.3.22 | Tested SHA `ddde6cdcb1a2744de9f9f49fd8939b00fb112560`; [run 41674624713](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/41674624713); 211 exports | Historical evidence recorded in handoff and source recovery. |
| v1.3.24 | Tested SHA `cd2590305b516363a6310b1470c7d2288e6a01c0`; [run 42616478390](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/42616478390); 221 exports | Historical evidence recorded in handoff. |
| v1.6.2 | [run 49134930904](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49134930904); `evidence/circle-moments/verification.json`; tested SHA `1de554a6ed7e27bf72c89c34341627025a24d95a` as recorded in that file | Accepted in handoff; 496 exports and regression against 485 prior printed types and axiom sets. |
| v1.6.3 | Commit `4e7e8baafe1dea52fe36202518fcf9fc91a034ea`; subsequent pending work `90fd6283b9bd0dadaf8564089646b7bf4c2841bc` | Source/commit-evidenced pending T18 work; not an accepted release. |
| Documentation correction | Commit `b6909be0a4cce96167825c8a14b958cf6b9a2fca` | README LaTeX formatting only; no scientific version increment. |
| v1.6.3 checkpoint | Tested SHA `8895a5fc0fb4e180f793e6bc38876128bdfa1a08` · [run 49156993840](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49156993840) · [verification](evidence/sky-pair-power/verification.json) | Accepted after the planning snapshot. 506 exports with 496 earlier types and axiom sets preserved. Conditional synthesis of (90) and lens-variable change. T18 remains open. |
| v1.6.4 checkpoint | Tested SHA `5b437a929fe6d7f2dd74edfb728f5c9de5145987` · [run 49159887847](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49159887847) · [verification](evidence/sky-scalar-power/verification.json) | Accepted after the planning snapshot. 516 exports with 506 earlier types and axiom sets preserved. Scalar covariance derivatives, radial variance (89) and synthesis of (90). T18 remains open. |
| v1.6.5 checkpoint | Tested SHA `f6c88dca9596f260d49d05208378ff9ce2cf80bf` · [run 49162217768](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49162217768) · [verification](evidence/sky-uniqueness/verification.json) | Accepted after the planning snapshot. 522 exports with 516 earlier types and axiom sets preserved. Signed spectrum in (90) identified almost everywhere. T18 remains open. |
| v1.6.6 checkpoint | Tested SHA `a73ca59f6e81cbda4b008f8a3fab79e47c70f9bb` · [run 49165719906](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49165719906) · [verification](evidence/sky-retained/verification.json) | Accepted after the planning snapshot. 534 exports with 522 earlier types and axiom sets preserved. Exact radial cancellation and conditional limit in (91). T18 remains open. |
| v1.6.7 checkpoint | Tested SHA `44528eb324042406aa7110a504e664de9382e7be` · [run 49216004380](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49216004380) · [verification](evidence/sky-polar/verification.json) | Accepted after the planning snapshot. 543 exports with 534 earlier types and axiom sets preserved. T18 and C6 certified under the stated hypotheses, including concentration at fixed ℓ for (91). |
| v1.7.0 checkpoint | Tested SHA `c6aa6377be11d8323db2988ff294914d7b5d87cc` · [run 49218804554](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49218804554) · [verification](evidence/sky-ensemble/verification.json) | Accepted after the planning snapshot. 554 exports with 543 earlier types and axiom sets preserved. T19 and C7 certified for ensemble variance and the conditional spectral consequences. |
| v1.7.1 checkpoint | Tested SHA `9889d9b58f0962a631007c0b2dd1080ca86fef00` · [run 49226090982](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49226090982) · [verification](evidence/sky-observation/verification.json) | 563 exports with all 554 earlier types and axiom sets preserved. T20 closes C5 and C8 within the observation-map and operator hypotheses. Programme I release checks remain. |
| v1.8.0 candidate | Proof build `753d6314594f017ec75bfff19c7727f04915f25b` · [run 49236151172](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49236151172) · [verification](evidence/programme-i/verification.json) | Restored source build, all 563 types and transitive axiom sets preserved. This pre-release build has its own archive identity. |
| v1.8.0 release | `f3e2595924d2f6bcb24427d739ea39a8bb7cc04f` · [run 49239314136](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49239314136) · [source and checksum](SOURCE-RECOVERY.md#programme-i-release-candidate) | Immutable Programme I release. |

### 5.5 Completion of the backfill

The 14 December 2026 review compared the [historical handoff](history/HANDOFF.md), [forecast](history/PROJECT-FORECAST.md), [audit](AUDIT.md), retained evidence and available Git history. The v1.3.0–v1.3.25 work developed the representation, trace, projection and sphere restriction. The subsequent v1.3.26–v1.3.58 work supplied the finite and infinite sky reductions, rotation and shear, energy integration, hierarchy table and aligned comparison. Section 5.3 identifies the closing commits. Earlier supporting results remain indexed by the theorem maps and their original evidence. The log limitation at v1.3.30 is recorded in the audit. No previous stable publication is inferred. A complete historical tag inventory was unavailable during this review.

The original instructions for completing the record follow. Before the first stable release, reconcile the historical stage ledger against Git history, the historical handoff, the historical [`PROJECT-FORECAST.md`](history/PROJECT-FORECAST.md), `AUDIT.md`, the proof maps and the retained verification artifacts. Where recoverable, record individual checkpoint identifiers, dates, full source SHAs, mathematical contributions, acceptance evidence and tag/release status. Preserve the original history, including the long v1.3.x development, rather than inventing an idealised sequence. Recoverable supporting checkpoints can be grouped compactly where useful; there is no requirement to reproduce the entire Git log in prose.

Read-only inspection can use `git log --all`, `git show <sha>:lakefile.toml`, `git tag --list`, `git rev-parse` and existing evidence files. A reconstructed checkpoint is not a historical release. Where evidence is missing, mark it explicitly; do not invent a date, commit, proof result or tag. No history rewrite, backdated tag or retroactive publication is permitted. Public release enumeration returned no releases during planning; full tag enumeration was unavailable, so the exact historic tag ledger remains unverified.

## 6. Development workflow and authority

Retain the established workflow on `main`, preserving concurrent changes. Pending proof development may be present on `main`; do not equate the branch tip with the last accepted checkpoint. The source identity of an accepted result is the tested commit, not the moving branch name. Do not introduce a new branching model merely to conform to a generic template. If separate development branches are needed, their scope and integration require maintainer agreement.

At each normal checkpoint, use the existing handoff and proof evidence rather than duplicating reports. Use [`NEXT.md`](NEXT.md) as the single version-independent live handoff. Read the live handoff, then the relevant contract and direct Lean dependencies. Preserve the exact tested commit, the last accepted checkpoint, the pending working state and the next mathematical obligation.

Proof acceptance, scope changes, integration, release tagging and publication are distinct decisions. Approval of mathematical development does not by itself authorise a public release. Preserve the original source and evidence when a proof is superseded.

### 6.1 Handoff migration and documentary housekeeping

The maintainer approved the documentation-only migration on 13 December 2026. The migration preserves the active proof state at the inspected parent commit `b6909be0a4cce96167825c8a14b958cf6b9a2fca`. The following decisions govern this and future documentary housekeeping.

- Make `NEXT.md` the single current recovery entry point across both programme families. Keep Current situation and Future situation, including the accepted version and tested SHA, evidence, pending work, named contract, next proof and acceptance condition. Governance, live handoff and historical record filenames are version-independent. Record version-specific information, accepted checkpoints, tested commit identifiers and historical provenance within the documents; Git commits and release tags provide configuration control.
- Preserve the complete former handoff at an exact Git commit and link its historical design/progress from the policy ledger; if useful, retain a separate explicitly historical document under `history/`. Move the historical section out of the live handoff only after its completeness and links have been checked. Do not erase the record of early development or unresolved findings.
- Update all active references together. At the planning snapshot seven references to the old name were found across `README.md`, `VERSION_POLICY.md`, `CONTRACTS.md` (two), `CONTRIBUTING.md`, `PROJECT-FORECAST.md` and `AUDIT.md`. Re-scan the tracked tree immediately before implementation, including scripts, maps and workflow paths. Use `NEXT.md` for all new recovery instructions. The former compatibility pointer has been retired; do not maintain a second live handoff. Preserve historical statements and link them to the version-specific source where appropriate. If moving documents into a subdirectory, verify relative links and fragment anchors.
- Archive `PROJECT-FORECAST.md` as historical planning material after the version ledger has absorbed the useful milestone sequence. Its estimates through v1.3.24 are not a current work estimate or acceptance evidence. Remove it from active startup instructions; preserve the original text and traceable history. Retain or update a concise link for historical readers.
- Keep `AUDIT.md` as the chronological scientific fidelity record. Do not discard old negative results, qualifications or proof evidence. Add a concise index if useful; defer structural splitting unless the release audit establishes a clear benefit. `CONTRACTS.md` remains the scientific specification and is not replaced by the version policy.
- `CONTRIBUTING.md` remains a short operational and attribution guide; the version policy governs approval, history and release. Do not introduce additional governance files, duplicate version counters or routine milestone reports.

### 6.2 Targeted consistency and hygiene audit

Use one scoped read-only inventory and fixed-commit review before making an approved cleanup. Classify each candidate as active, historical, generated/derived or obsolete. Retire only material whose purpose, dependencies, retention and recovery have been established. Keep cosmetic changes separate from changes to proof code, validation infrastructure or scientific status.

| Area | Proposed decision | Required check |
|---|---|---|
| Working vs accepted status | `lakefile.toml` identifies the working package; `NEXT.md` identifies accepted evidence and pending work; README presents the accepted scientific status with explicit labels. | Compare actual source, verification records, both claim/group maps and pending entries. A working version is not an accepted checkpoint. |
| Theorem and coverage maps | Retain CSV and JSON interfaces. Prefer the CSV as the working source of truth because the existing checker and build consume it, subject to exact field-level reconciliation; generate or check the JSON mirror from it rather than maintaining two independently edited lists. | Establish one-to-one theorem and metadata parity, including hypotheses, limits, source anchors, evidence and pending status; preserve both formats and all records. Check claim/group statuses against contracts and accepted evidence. Any generation/checker change is separately approved and tested. |
| `work/` | Audit eight small diagnostic Lean wrappers; retire only wrappers shown redundant with the main imported library and `Audit.lean`. | Inspect all imports, references, scripts and actual diagnostic coverage; keep any unique utility. Do not delete proof modules or weaken the build. |
| Legacy branch automation | Review `.github/workflows/retire-merged-proofs.yml`; routine proof branches are no longer part of the established workflow. Prefer explicit/manual branch retirement if the automatic workflow is obsolete. | Confirm branch inventory, open pull requests, workflow consumers and current maintainer intent before disabling or removing anything. Preserve unmerged work. This is an automation change, not a documentation-only amendment. |
| CI and regression baseline | Retain full pinned build and type/axiom checks; advance the regression baseline only after acceptance. Review obsolete pilot naming only if useful. | Preserve existing required check identities unless approved; verify baseline source, all earlier types/axioms, test coverage, and exact source/toolchain pins. No relaxation of validation. |
| Evidence retention | Retain committed evidence, original verification records and audit history. Ensure accepted release evidence is durable independently of temporary Actions artifacts. | CI artifact retention is configured for 30 days; verify recoverability of necessary logs, printed types, axiom reports, hashes and release artifacts. No mass deletion or re-hashing. |
| Source maps for the two editions | Preserve original v1.1.6 indices and intake checker through Programme I. Introduce edition-aware organisation only at Programme II intake, if justified. | Verify immutable archive/member identities, cross-edition correspondence and backward reproduction before any migration. |

At the inspected snapshot `lakefile.toml` is 1.6.3, while the README, handoff and accepted audit describe v1.6.2. This is consistent with a pending proof checkpoint, not itself evidence of an error. Make the distinction explicit instead of advancing the accepted status to match the package string. The current axiom checker uses `evidence/circle-moments` and consumes `theorem-map.csv`; no field-level CSV/JSON reconciliation, exhaustive reference scan or clean build was performed as part of this planning revision. Recheck all observations at the implementation commit.

Implementation record (13 December 2026): [`NEXT.md`](NEXT.md) contains the live handoff; [`history/HANDOFF.md`](history/HANDOFF.md) preserves the former historical section; [`history/PROJECT-FORECAST.md`](history/PROJECT-FORECAST.md) preserves the superseded forecast. The complete original files remain at the [pre-migration commit](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/b6909be0a4cce96167825c8a14b958cf6b9a2fca). The initial migration retained `V1.3-NEXT.md` as a compatibility pointer; it has since been retired and the historical handoff renamed to `history/HANDOFF.md` without changing its contents. The accepted checkpoint remains v1.6.2; working v1.6.3 has ten pending theorem-map entries. A field-by-field comparison of all 506 CSV and JSON rows at that commit found no differences. CSV is the working authority; JSON remains the equivalent representation. The automatic consistency check, legacy wrapper/workflow disposition and durable evidence review are technical tasks subject to the required checks in the table. No proof, build script, dependency or evidence is changed by the documentation migration.

A housekeeping commit must record what moved, what was retained, any compatibility pointers and link checks. Where the proof sources, audit, build scripts and dependency pins are identical, reuse verified proof evidence according to §7 without incrementing the package version merely for documentation. Separately validate any approved script, workflow or source cleanup affecting the execution path. Do not delay the current mathematical programme for nonessential housekeeping.

## 7. Proof acceptance and scientific fidelity

For a new or revised proof checkpoint:

1. Identify the exact tested source SHA, applicable manuscript edition and contract.
2. Run the pinned Lean build and existing audit scripts with the recorded toolchain and Mathlib revision. Retain the run and verification evidence.
3. Compare earlier printed theorem types and transitive axiom sets against the accepted baseline, allowing only explicitly reviewed changes. Investigate unexpected differences, including changes that preserve a theorem name but weaken its conclusion or strengthen its assumptions.
4. Check the new declarations, theorem maps and source anchors. Verify that the formal result expresses the intended mathematical statement with the appropriate hypotheses, conventions, domains and order of approximation.
5. Preserve dependency coverage and the distinction between supporting results, conditional results, partial groups and certified groups. An unfinished or insufficiently faithful proof remains pending or partial.

The existing standard axiom baseline and audit rules continue to apply; no new assumptions, axioms, admissions or proof shortcuts are accepted without explicit scientific review. Document intentional changes to statements, domains or dependencies and their consequences for prior claims. A successful build alone cannot establish physical equivalence, completeness of a certificate group or the validity of an unproved premise.

Retain the existing practice of broader consistency audits only on explicit request or at substantive milestones (numbered-equation reduction, certificate closure, major scientific stage, or release). Routine proof development requires the ordinary targeted checks, not a repeated full release audit. Documentation-only amendments may reuse existing evidence when proof sources, audit and build scripts, and dependency pins are identical; record the tested SHA and the basis for reuse.

## 8. Programme I — completion and first stable release

Programme I closed at v1.8.0. The scientific and release criteria below record the basis of that closure.

At the initial inspection T18–T20 were outstanding. All three were subsequently certified by v1.7.1, subject to the qualifications in the group contracts. Close the eight primary claims through their mapped certificate groups within the scientifically justified domains; do not silently weaken a contract to obtain a release. If any target proves false, ambiguous or beyond the agreed scope, record the obstruction and obtain an explicit scientific decision before changing the release specification.

The first stable release requires:

- Completion of the agreed Programme I contracts, including all eight primary claims in their stated domains, or an explicitly approved and transparently recorded change of scope.
- Reconciliation of the immutable source identity, equation references, theorem statements, assumptions and certificate maps.
- Clean reproducible build, regression of earlier statements and transitive axiom audit; no unresolved release-blocking defects.
- Coherent package version, README status, evidence, historical ledger and recovery instructions.
- Explicit maintainer acceptance of the final source commit and separate authorisation to tag and publish.

On 14 December 2026, `git ls-remote --tags origin` returned the sole tag `v1.8.0` at `f3e2595924d2f6bcb24427d739ea39a8bb7cc04f`. Its release remains independently citable and recoverable.

## 9. Programme II — extension to manuscript v1.2.5

### 9.1 Intake and gap analysis

The approved v2.0.0 development line inherits the v1.8.0 tag in §8. The [source check](AUDIT.md#programme-ii-source-review) identifies both manuscripts. Follow the [requirements](CONTRACTS.md#programme-ii-requirements) to review each source independently, compare the claims and their evidence, and specify the Lean dependencies. No v2 tag is reserved.

Classify every relevant source statement:

| Class | Required treatment |
|---|---|
| Inherited | Existing certificate applies unchanged; verify identical mathematical content and hypotheses. |
| Remapped | Existing proof applies; update edition-specific references without modifying the original map. |
| Strengthened or revised | Identify the precise change in assumptions or conclusion and supply the necessary proof or compatibility theorem. |
| New | Define a new obligation and prove it with the appropriate dependencies. |
| Relocated, removed or editorial | Record its relationship to the original edition; no proof duplication or deletion of historical evidence. |
| Unresolved | Record the gap or ambiguity and its effect on certification. |

Stable labels help establish correspondence but do not prove equality of statements. Review relocated equations by content and reconcile duplicate or changed labels, numbering and section structure. A v4 theorem does not automatically certify a revised v5 physical claim. Record coverage and dependencies in a cross-edition ledger; existing identifiers are preserved and new identifiers allocated only after the gap analysis.

### 9.2 Provisional mathematical extension stages

The preliminary inspection of the two extracted main LaTeX manuscripts identifies the following candidate work packages. These are source-level observations, not a completed theorem-by-theorem gap audit. A stage may involve only remapping if the required mathematics is already certified.

| Development family | Candidate scope | Acceptance evidence |
|---|---|---|
| v2.0.x | Frozen v1.2.5 intake, source reconciliation and gap analysis | Edition-specific inventories, crosswalk, classification and agreed proof contracts. On acceptance of the reconciled claims and contracts, apply the [README transition](#11-scientific-documentation-and-visual-structure). Optional release-candidate suffix only for an actual candidate. |
| v2.1.x | Revised weakly nonlinear hierarchy and Thomson collision/rank ordering (`eq:linear-thomson`, `eq:thomson-high`) | Fidelity to the retained-order hierarchy, explicit collision assumptions and compatibility with C1/C5. No unsolicited polarisation programme. |
| v2.2.x | Emission and observer maps (App. G); source-distance lensing (App. H, `eq:sd-*`) | Endpoint specifications, lensing efficiency, source-distance ratios/differences and ordering within stated domains; reuse C2–C4. |
| v2.3.x | Covariant threading equivalence (App. I, `eq:thread-*`) | Affine/normalised transport, Doppler and bolometric factors, commutator and screen/PSTF identities, fixed physical endpoints; reuse C1/C2 and their dependencies. |
| v2.4.x | Aligned source estimates (App. J), aligned contractions, growth-factor weighting and weak-coupling estimates | Distinguish relocated material from new mathematical obligations; prove required weighting and approximation bounds under their stated assumptions. |
| v2.5.x | Consolidation and cross-edition fidelity audit | Reconcile inherited/revised/new results, including quartic lensing, variance and conditional tensor/enhanced-term statements; verify complete agreed coverage and reproducibility. |
| Actual accepted v2.x.y | Stable extended certification release against v1.2.5 | Explicit approval, actual package version and immutable release evidence. |

Stage boundaries and dependency order may be refined after intake. The original scope is Paper 1; extensions to other papers, full polarisation, nonlinear cosmological evolution or other research programmes require separate approval. The aim is to close the gaps of the revised Paper 1, not to expand the project without limit.

The second programme release uses its actual accepted v2.x.y version (anticipated closing family v2.5.x), not a predetermined `v2.0.0` or `v2.5.0` tag. Intermediate development checkpoints do not automatically become published releases.

## 10. Preservation and compatibility of formal results

Programme II extends Programme I cumulatively. Retain accepted theorem identifiers, contracts, mathematical hypotheses and printed types wherever compatible. New results should reuse proved foundations rather than introduce redundant or weaker alternative constructions.

If a revised manuscript requires a changed theorem, preserve the original theorem or its recoverable version and evidence. Prefer an additional declaration or explicit bridge where appropriate. Document changes to proof statements, dependencies, assumptions and certificate coverage; compare the new source against the first release. An inherited theorem whose type is unchanged still requires a review of its mapping to the new physical statement.

Keep C1–C8 and T00–T20 stable as Programme I identifiers. Additional claims and groups may use new identifiers (e.g. C9 onward or T21 onward) if the reconciled scientific scope warrants them. Do not allocate placeholder identifiers as though their contracts were already accepted. Preserve both manuscript editions' maps, with explicit edition identifiers and shared proof links where appropriate. Do not overwrite or reinterpret the original release's maps and evidence.

### Universal claim and certificate identifiers

**One register for both programmes.** Each C number identifies one physical claim. Each T number identifies one certificate group with a fixed statement, domain and hypotheses. A different equation number changes the reference only. A stronger conclusion or wider domain requires a new contract and a new T number. A distinct primary physical conclusion also requires a new C number.

The [released C1–C8](claim-coverage.csv), [T00–T20](certificate-groups.csv) and their 26 links remain fixed. Use a separate record for a later application of a result. Verify that the application supplies the original hypotheses. Record an open application separately from the status of its input. An extra lemma proving the same contract can belong to the existing group. A new implication gets a new group. Once assigned, identifiers are never recycled.

For example, T14 supplies the individual source weight in v4 Eqs. (54)–(56) and v5 Eqs. (43)–(45). T24 and T25 cover the new implications in v5 App. H. C4 retains its original content. C10 asks a different question about using a common remapping.

## 11. Scientific documentation and visual structure

The README connects physical questions and mathematical statements to their formal proofs. Keep the two programme citations above **Current situation**. The historical ledger remains here and [NEXT.md](NEXT.md) records the live handoff.

### Programme II in the README

As Programme II proofs are completed, follow the Programme I style in Current situation. Give each result a short physical explanation with the essential hypothesis, Paper 1 v5 anchor and direct Lean reference. Keep the primary-claim table, detailed proof entries, verification links, group map and remaining work in step with the evidence. For C9 and C10 use a physical question, the key displayed equations, the existing results and the outstanding proof obligations. Retain the established claim anchors.

The maintainer approved the presentation sequence on 16 December 2026. The independent readings preceded the allocation of C9 and C10. The accepted [Step 5 inventory](PROOF-ORDER.md#claim-inventory) adds C9 for collisionless transport and C10 for source-distance bias. Both conclusions enter as OPEN. C1–C8 retain their released v4 scope.

The v2.0.43 README transition records the [accepted proof contracts](CONTRACTS.md#accepted-step-5-scope). Maintain these four sections together, including open obligations.

- **Current situation.** Add **Programme II — Primary claims** immediately below the unchanged Programme I table. Use the same columns and give each claim's status in **Current evidence**.
- **Future situation.** Retain prospective extensions, unresolved questions and the next objectives. Move accepted claims to the current table and update the navigation links.
- **From the physics to the formal proofs.** After C8 and before **Verification**, give each accepted new or revised question, mathematical statement, hypotheses, v1.2.5 anchors and contract. Link available Lean declarations and evidence and identify any missing implication. Refer extensions back to the original claim without changing its entry.
- **Full certificate-group map.** After the complete Programme I table and evidence paragraph, before **Scientific boundary**, add **Programme II · manuscript v1.2.5.** Retain **Group**, **Claims** and **Current status**. Label the reference columns **v4 Equations / tables** and **v5 Equations / tables** respectively. Use the revised manuscript anchors and link the edition-specific coverage records. Preserve both editions' mappings under §10.

Identify inherited and remapped results by their existing groups. Use [separate rows](evidence/programme-ii/v1.2.5-groups.csv) for T21–T28 and later extensions. Record supporting relationships without altering the original claim or its certification.

### Evidence and presentation

Apply the [Programme I conventions](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/d68c4f8ef85cdc075daa518b35484b858efdbd04/README.md#L36-L69) to each accepted claim. Assess each group against its own contract. Repeat the status in words in each claim heading.

| Status | Evidence for the stated edition and domain | Mermaid outline |
|---|---|---|
| OPEN | The obligation is agreed. No reviewed result yet establishes a specific part of it. | Dashed grey · `classDef openClaim stroke:#888,stroke-dasharray:4 3` |
| PARTIAL | A reviewed, compiled result proves part of the statement. Identify the remaining gap. | Thin solid blue · `classDef partial stroke:#2563eb,stroke-width:2px` |
| CERTIFIED | The group contract holds under its recorded hypotheses. For a claim, all mapped groups together establish the stated conclusion. | Heavy solid green · `classDef certified stroke:#18713c,stroke-width:4px` |

Verified reuse can justify PARTIAL or CERTIFIED at first appearance. At each accepted change of evidence under §7, update the affected tables, entries and any approved diagram together. Neither a shared equation label nor a successful build alone establishes coverage.

### Diagram review

The [released Programme I diagram and caption](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/v1.8.0/README.md#L99-L122) remain fixed. Keep the [original Mermaid source](history/Programme-I-figure.md), its caption and the C1–C8 descriptions. Arrows connect physical questions. Record formal dependencies in the contracts.

The approved [cumulative figure](figures/claims.svg) at v2.1.0 uses the fixed coordinates of revision 3. Retain the eight square-cornered nodes and nine original connections. The approved spacing moves C3–C7 west together and C8 east so C2 connects directly down to C9. C4 connects to C10 to the left of C7. The fine solid and long-dashed frames identify Programmes I and II respectively. Only node outlines encode claim status. Keep the programme labels on the right and the additional legend separate from the released caption.

Check the GitHub rendering, legibility and correspondence with the claim register after any change. Maintain the agreed status convention as evidence changes. Obtain explicit maintainer approval before changing the layout or adding further branches.

## 12. Reproducibility, release integrity and tagging

Retain the pinned Lean toolchain, Mathlib revision, build and audit commands, original evidence, theorem maps and recovery instructions. At each proposed stable release:

1. Confirm the accepted scientific scope and final actual package version.
2. Freeze and identify the full source commit SHA; compare it with the tested revision if the branch has advanced.
3. Verify the source identity, clean build, theorem fidelity, earlier-type regression, transitive axioms and completed contract coverage.
4. Reconcile the package version, README, proof maps, evidence, policy and applicable integrity metadata. Preserve accepted historical manifests and artifacts.
5. Prepare concise release notes, source/recovery distribution and reproduction instructions. Record source and distribution digests where applicable and known limitations. Do not claim a distribution exists until it has been generated and verified.
6. Obtain explicit maintainer acceptance and authorisation to create the stable tag and publish the release.
7. Create `vMAJOR.MINOR.PATCH` at the exact approved commit, verify the tag target and publish only the approved artifacts. Record the actual tag, release URL, publication date, source identity and verification evidence.

Stable tags and published artifacts are immutable. Do not move a tag or replace a published artifact silently. Corrections require a new traceable version. Documentation-only amendments on `main` do not change a historical release. Keep the first programme independently reproducible after the second begins. Associated manuscript revisions remain immutable and independent; a Lean release does not update arXiv or the reproducibility repository.

Use existing files and evidence mechanisms wherever sufficient. The general template's metadata list does not require the introduction of redundant version files, changelogs, branches or administrative artifacts. A compact release record must identify the actual tag, full SHA, scientific baseline, previous accepted release (if any), scope, tests, artifact identities, source conformity and limitations.

## 13. Current and Future situation

At each handoff retain the existing concise reporting convention in the single live `NEXT.md` (after the approved migration):

**Current situation:** accepted mathematical result, exact tested evidence, current package/checkpoint identity and any pending obligations or failure. Distinguish the accepted state from work in progress.

**Future situation:** next mathematical objective, relevant source contract and dependency, and its acceptance condition. State any decision or unresolved issue that materially affects progression. No separate routine milestone report is required.

The v1.6.2 and pending v1.6.3 observations in §6.2 describe the planning snapshot. See §5 for subsequent milestones and [NEXT.md](NEXT.md) for current status.

The first stable release is v1.8.0. Programme II opened at v2.0.0. The current development checkpoint is recorded in [NEXT.md](NEXT.md). The eventual stable v2.x.y tag follows the accepted package version.

## 14. Adoption and maintenance

The maintainer retains authority over this policy, scientific scope, accepted statement changes, historical classifications, integration, version promotions, tagging and public distribution. The handoff migration and targeted cleanup review in §6 were explicitly approved on 13 December 2026. Future changes beyond that scope, a baseline substitution, an extension implementation or release publication require separate approval; preserve active proof work.

This policy preserves the general template's requirements for separate version identities, historical evidence classification, fixed-commit validation, provenance, reproducibility, immutable releases and explicit authorisation. Project-specific adaptations are the existing direct-on-main workflow, manuscript-defined major-version families, actual-version release tags, lightweight handoffs and proof-driven scientific stages. The proposal is intentionally not a duplicated administrative gate framework.

The tag check in §8 and the intake reconciliation in §4 complete the source identification for the two programmes. Preserve the qualifications on historical evidence in §5. The independent claim reviews, detailed gap classification and dependencies remain open under §9.

**Governing rule:** A release is an evidenced and accepted state of the project, not merely a version number. The mathematical work determines the actual release version; the version policy preserves its provenance.

---

### Planning references

- General `VERSION_POLICY.md` template, 12 November 2026 (maintainer's library; 14 sections).
- [Existing Lean version policy](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/b6909be0a4cce96167825c8a14b958cf6b9a2fca/VERSION_POLICY.md), [handoff](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/b6909be0a4cce96167825c8a14b958cf6b9a2fca/V1.3-NEXT.md), [historical forecast](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/b6909be0a4cce96167825c8a14b958cf6b9a2fca/PROJECT-FORECAST.md), [certificate map](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/main/certificate-groups.csv), [source recovery](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/main/SOURCE-RECOVERY.md) and [README](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/main/README.md).
- [Frozen source register](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/tree/0a5129ff62fd7fbaf42cd26dc926a1f0c83244e9/source), both frozen manuscript archives and [immutable manifest](https://github.com/timgebbie/frame-covariant-cmb-reproducibility/blob/main/IMMUTABLE-MANIFEST-SHA256.txt), inspected during planning on 13 December 2026.
