# Contribution and AI attribution

For commits materially assisted by OpenAI Codex, append this trailer after a blank line in the commit message:

```text
Co-authored-by: OpenAI Codex (AI assistant) <noreply@openai.com>
```

This convention was requested by the maintainer on 27 October 2026. Apply it prospectively; do not rewrite earlier commits solely to add attribution. Do not invent model identifiers or session IDs. Include a model/session label only when it is available from a verified record and its inclusion is appropriate. The neutral tool identity is the default.

This trailer records AI assistance, not manuscript authorship, legal responsibility or organizational endorsement. Keep the README contributor and AI-disclaimer sections accurate.

Scientific changes must preserve the frozen manuscript baseline and the self-contained 1+3 formulation. Update every exported theorem's equation map and axiom inspection. Compile in the tested cloud environment; retain evidence and a versioned DR ZIP. A documentation-only update may reuse the successful build for byte-identical Lean sources and pinned dependencies, with that distinction recorded.
