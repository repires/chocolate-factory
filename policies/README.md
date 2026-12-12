# Policies

Policy-as-code for chocolate-factory. Each rule restates an existing gate or
practice the repository already holds; the source of authority is that gate,
and this directory is where an agent or a tool looks first.

No rule here is enforced in CI. A rule becomes enforceable only when a
pull request wires it into a workflow and the change is reviewed and merged.

## Rules

- `sha-pinned-actions.rego` — every `uses:` in a GitHub Actions workflow must
  reference a full commit SHA, not a floating tag. Restates the posture already
  used in `.github/workflows/` (checkout is pinned by SHA, e.g.
  `actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1`).