# Programme I · Paper 1 v4 · manuscript v1.1.6

[Released v1.8.0 figure](https://github.com/timgebbie/frame-covariant-cmb-lean/blob/v1.8.0/README.md#L99-L122) · [Cumulative figure](../README.md#from-the-physics-to-the-formal-proofs)

```mermaid
flowchart TD
    C1["C1 · Angular operator"]
    C2["C2 · Frame covariance"]
    C3["C3 · Scalar bending"]
    C4["C4 · Source efficiency"]
    C5["C5 · Enhanced terms"]
    C6["C6 · Quartic power"]
    C7["C7 · Ensemble variance"]
    C8["C8 · Tensor shear"]
    C1 --> C2
    C1 --> C3
    C3 --> C4
    C2 --> C5
    C4 --> C5
    C4 --> C6
    C4 --> C7
    C1 --> C8
    C2 --> C8
    classDef certified stroke:#18713c,stroke-width:4px
    class C1,C2,C3,C4,C5,C6,C7,C8 certified
```

*Arrows connect physical questions. Heavy solid outlines mark all eight claims as certified within their stated hypotheses. Each heading repeats the status in words. Formal dependencies and assumptions are recorded in the [group contracts](../CONTRACTS.md).*
