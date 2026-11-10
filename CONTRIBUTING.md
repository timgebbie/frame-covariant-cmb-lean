# Contribution and AI attribution

For commits materially assisted by OpenAI Codex, append this trailer after a blank line in the commit message:

```text
Co-authored-by: OpenAI Codex (AI assistant) <noreply@openai.com>
```

This convention was requested by the maintainer on 27 October 2026. Apply it prospectively; do not rewrite earlier commits solely to add attribution. Do not invent model identifiers or session IDs. Include a model/session label only when it is available from a verified record and its inclusion is appropriate. The neutral tool identity is the default.

This trailer records AI assistance, not manuscript authorship, legal responsibility or organizational endorsement. Keep the README contributor and AI-disclaimer sections accurate.

Scientific changes must preserve the frozen manuscript baseline and the self-contained 1+3 formulation. Update every exported theorem's equation map and axiom inspection. Compile changed proofs in the pinned cloud environment and retain the accepted evidence in Git. A documentation-only update may reuse the successful build for byte-identical Lean sources and pinned dependencies, with that distinction recorded.


## Continuation from a fresh cloud session

1. Open the live private GitHub `main` and [the current handoff](V1.3-NEXT.md). An open proof PR holds unfinished source and its next action. Push substantive unfinished work there before leaving a session. Resume that PR when work continues.
2. Develop against the current base. Compile the changed module while editing. For acceptance, run the pinned project build and type/axiom audit on the final source. Reuse an existing passing run when the proof files, audit and dependency pins are identical. Record the tested commit and run link, exact Lean types, axioms, theorem maps and mathematical scope in Git. The maintainer's frozen-manuscript and 1+3 requirements apply throughout.
3. Integrate by a forward update from the current head. If another commit has landed, apply the outstanding change to the newer source and resolve any overlap there. Keep the next proof and accepted evidence link at the top of `V1.3-NEXT.md`. The GitHub commit or PR link is the handoff.

Routine Drive ZIPs, Windows mirrors and restore tests are retired. Existing recovery archives are historical backups. Normal startup requires only authorized access to this private repository and the pinned cloud build environment.

## Proof branches

Keep one open proof PR for this project at a time. Resume that PR after a session change. Create the next proof branch from current `main` once the previous result and evidence have landed. The accepted proof, audit and next obligation belong together on `main`.

After a push to `main`, the cleanup workflow retires a same-repository `proof/` branch only when its exact tip belongs to a PR merged into `main`, all of its commits are reachable from `main`, and it has no open PR. A Git lease protects work pushed after the check. A branch that fails any check stays available for inspection. Use a history-preserving merge or fast-forward when integrating proofs.
