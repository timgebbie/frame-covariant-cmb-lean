# Contribution and continuation

The purpose is mathematical and physical recovery of the frozen Paper 1 through Lean certification, using the self-contained 1+3 covariant formulation.

Work directly on current `main`, as requested by the maintainer on 11 November 2026. Read the short current handoff at the top of `V1.3-NEXT.md`, the relevant theorem contract and direct Lean dependencies. Historical audits are reference material, not a mandatory cold-start sequence. Do not create proof branches or PRs as a routine step.

Compile changed proofs in the pinned cloud environment. Check each coherent, compiled proof stage into `main` as it passes its checks. If certification is still running, name the pending evidence in the handoff and follow up at the tested commit. Keep exported declarations, theorem maps and transitive axiom reports consistent. Preserve existing theorem statements and the frozen manuscript. Record the accepted source/build evidence and the next mathematical obligation in the existing handoff; distinguish unfinished work from accepted proofs. Reuse passing evidence only for byte-identical proof sources, audit and dependency pins. Use forward updates from the current head and preserve concurrent work.

For commits materially assisted by OpenAI Codex, append after a blank line:

```text
Co-authored-by: OpenAI Codex (AI assistant) <noreply@openai.com>
```

This records assistance, not manuscript authorship or scientific endorsement. Do not rewrite historical commits for attribution. Routine Drive ZIPs, Windows mirrors, restore tests and additional process documents are unnecessary.
