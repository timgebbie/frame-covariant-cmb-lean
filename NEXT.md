# Continue on main

**Current situation.** Programme I release candidate v1.8.0 retains the [accepted v1.7.1 checkpoint](https://github.com/timgebbie/frame-covariant-cmb-lean/tree/f269a2a3727dbcf90670141ca06bc1d0455fcccb). All eight claims and 21 certificate groups are certified under the [recorded hypotheses](CONTRACTS.md). No proof obligation is pending. The [restored source build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49236151172) at `753d6314594f017ec75bfff19c7727f04915f25b` preserved all 563 exported statements and transitive axiom sets. [Closing audit](AUDIT.md) · [Verification](evidence/programme-i/verification.json) · [Release notes](README.md#current-situation)

The closing records change the source distribution. Use the successful Actions run, ZIP comment and SHA-256 sidecar belonging to the exact candidate commit. The earlier proof-build checksum applies only to that earlier archive. [Reproduction and recovery](SOURCE-RECOVERY.md#programme-i-release-candidate)

**Future situation.** Review the exact candidate revision and its clean build against the [release policy](VERSION_POLICY.md#12-reproducibility-release-integrity-and-tagging). Require explicit maintainer acceptance of that revision and separate authority to tag and publish. If a correction is required, preserve this checkpoint and rerun the affected checks. Keep the first programme recoverable independently. Programme II intake of v1.2.5 follows the first stable release and a separate decision to proceed.

**Recovery references.** [Version policy](VERSION_POLICY.md) · [Contracts](CONTRACTS.md) · [Fidelity audit](AUDIT.md) · [Source recovery](SOURCE-RECOVERY.md). Earlier design and progress are preserved in [historical handoff](history/HANDOFF.md).
