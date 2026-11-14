# Version policy

`lakefile.toml` identifies the Lean package. Paper 1 has its own frozen manuscript revision, v1.1.6. A package number alone is neither an accepted proof nor a Git tag. Keep historical evidence at its original revision.

| Change | Version |
|---|---|
| Compatible supporting theorem, proof repair or evidence correction within the current stage | Patch |
| Newly accepted scientific stage or certificate group warranting a release | Minor |
| Incompatible change to the certification specification or scientific baseline | Major; requires the maintainer’s decision |

A documentation clarification alone need not advance the package version. Work directly on `main`; preserve concurrent changes. An unfinished proof is labelled pending. To accept a proof, identify the tested source commit, pass the pinned build, compare prior printed theorem types, check transitive axioms, and map new statements to the frozen equations with their assumptions. Record any intentional type or claim change explicitly. Evidence can be reused for a documentation-only change when the proof sources, audit, build scripts and dependency pins are identical. Acceptance does not publish a release or move a tag.

Run a broader repository consistency audit only on explicit request or at a major scientific milestone: completion of a numbered-equation reduction or major proof stage, closure of a certificate group, or a major/minor release. Routine builds and type/axiom checks belong to proof development. An export count cannot close a group.

For a cold start, open [the handoff](V1.3-NEXT.md), then the named contract and direct Lean dependencies. Report **Current situation** (accepted result and evidence; any pending work) and **Future situation** (next proof and its acceptance condition) at each handoff. No separate report is required.
