# Policies

This directory contains the policy-as-code definitions for chocolate-factory.
Each policy file documents a gate, the rule it enforces, and how to run it.

## Available policies

- `branch-name.md` — Branch naming convention
- `json-format.md` — JSON file format rules
- `script-executable.md` — Script and hook permissions
- `attribution.md` — Commit message attribution rules
- `qblock.md` — Q-block format for agent replies carrying open questions
- `workflow-actions-sha-pinned.rego` — Executable Rego rule: every `uses:` in
  `.github/workflows/` that names a GitHub Action is pinned to a full
  40-character commit SHA, not a floating tag. Local actions (`./…`) and
  Docker image references (`docker://…`) are the only exemptions.

The SHA-pin rule restates the posture already visible in every workflow
in `.github/workflows/`, where each third-party action is pinned by
commit SHA with the release tag as a comment (for example
`actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1`).
Pinning by SHA means a moved tag cannot silently change what a workflow
runs.

## Running the Rego rule

Install [conftest](https://www.conftest.dev/) and run it against the
workflows:

```sh
conftest test --policy policies/ .github/workflows/
```

A clean tree prints no failures. A workflow that references an action
by tag, or by a short SHA, fails with the offending step named.

To check a single file before opening a pull request:

```sh
conftest test --policy policies/workflow-actions-sha-pinned.rego .github/workflows/ci.yml
```

The Rego rule is not wired into CI yet; wiring is a maintainer
decision, recorded here when it happens.

## Adding a rule

One rule, one file, one existing gate restated. A rule earns its place
only when the posture it checks is already enforced somewhere else in
the repository (a workflow, a script, or a ruleset record); a rule that
invents a new requirement belongs in a discussion first.
