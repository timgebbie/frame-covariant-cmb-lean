# Frozen Paper 1 intake and source provenance

The baseline is the archived file `TG-FrameCovariantCMBR-v1.1.6-arxiv-overleaf.zip`. Its SHA-256 is `bf58004fc640f9c55f4eb2853f2124f01f300d24fe6efaf15fcabf76b929635f`. The manuscript member is `TG-FrameCovariantCMBR-v1.1.6-arxiv/TG-FrameCovariantCMBR-v1.1.6-arxiv.tex`, SHA-256 `84a05e1d8a0485abc99f9fec0a6b5a4bc312376c7a95c6e9f79cccad8c5182d3`. The theorem maps record this inner digest. [Public paper, v4](https://arxiv.org/abs/astro-ph/9912072v4)

The [equation inventory](numbered-equations.json) gives the opening line of each display. Several numbered rows can share one display. Nine unlabelled equation numbers are inferred from source order. The [label index](equation-map.json) gives each label line and the number/page retained from the original REVTeX build. Three figure labels are separately recorded in source order. For example, (20) begins on line 694 and its label is on line 701. Table I is labelled on line 915, its coefficient rows occupy lines 921–940, and Table III is labelled on line 2620. Lines are one-based.

Run `python scripts/check-intake.py PATH_TO_FROZEN_ZIP` from the checkout to verify both hashes, all source labels and the complete numbered displays. [Stage audit](AUDIT.md)

## Historical Lean source recovery at v1.3.22

The reconstructed modules came from the preserved source ZIP. The new cloud run reproduced the proofs for the exact committed bytes. The release evidence comes from run 41674624713, artifact 13250453136, SHA-256 4c865a3df7761e02b835298b078e0105a68e51ce61829f0a50256f62c6179ba0. The full artifact is retained in DR.
