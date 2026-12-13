# Continue on main

**Current situation.** The accepted checkpoint is v1.6.6, tested at `a73ca59f6e81cbda4b008f8a3fab79e47c70f9bb`. [Pinned Lean build](https://github.com/timgebbie/frame-covariant-cmb-lean/actions/runs/49165719906)

The [retained radial integral](CMBLean/SkyRetained.lean) cancels the quadratic contribution in (C4) against $-\ell^2 R C_\ell$ using (89). For $\ell>0$ the remaining weight is $L^5 C^\psi_L/(2\pi)$ multiplying $C_\ell+17\ell C'_\ell/16+3\ell^2 C''_\ell/16$. This is an exact identity for the retained terms.

The [radial error bound](CMBLean/SkyRadialError.lean) separates $0<L\le d<\ell$ from the tail. For fixed $\ell$ let $J_n(d)=\int_d^\infty |L^5 P_n(L)|\,dL$, with $P_n$ the lens spectrum and $J_n(0)>0$. If $d_n\to0$ and $J_n(d_n)=o(d_n^2 J_n(0))$, the [radial error in (91)](CMBLean/SkySqueezed.lean) is $o(J_n(0))$. This also covers a vanishing quartic bracket.

The third and fifth radial moments and the exact weighted angular mean must be integrable. The temperature spectrum has a continuous extension to $\mathbb R$, is bounded on nonnegative radii, differentiable at positive arguments and twice differentiable at $\ell$. The [shifted spectrum](CMBLean/SkyLocal.lean) is $C^3$ on each $[0,d_n]$ with a common third derivative bound over all directions and cuts. [Detailed hypotheses](CONTRACTS.md#t18--quartic-kernel-and-remainder)

The pinned build checked 534 exports. All 522 earlier printed types and transitive axiom sets match v1.6.5. T00–T17 are certified, covering 18 of 21 groups. C1–C4 are certified within their stated hypotheses. T18 remains open and C6 partial. [Verification](evidence/sky-retained/verification.json) [Physics-to-proofs map](README.md#from-the-physics-to-the-formal-proofs)

**Future situation.** Continue T18 by proving the polar change of variables for the exact convolution in [sky_lens_variable](CMBLean/SkySpectrum.lean) with radial temperature and lens spectra. At $|k|=\ell>0$ identify the explicit density with [skyRadialChange](CMBLean/SkyRetained.lean) applied to [skyExactMean](CMBLean/SkyAngularError.lean). Justify rotation, the Jacobian, integrability and the angular integral with the Fourier weight $(2\pi)^{-2}$. Transfer the estimate and limit to this representative, keeping the [almost-everywhere qualification](CMBLean/SkyUniqueness.lean) for other densities. Review the scope of (91) before closing [T18](CONTRACTS.md#t18--quartic-kernel-and-remainder).

Compare the next proof build with the [v1.6.6 evidence](evidence/sky-retained/). Set the baseline in [the axiom check](scripts/check-axioms.py) to `evidence/sky-retained`. Check the new statements and their transitive axioms, retain all previous printed types and update both theorem maps. T19 and T20 are separate.

**Recovery references.** [Version policy](VERSION_POLICY.md) · [Contracts](CONTRACTS.md) · [Fidelity audit](AUDIT.md) · [Source recovery](SOURCE-RECOVERY.md). Earlier design and progress are preserved in [historical handoff](history/HANDOFF.md).
