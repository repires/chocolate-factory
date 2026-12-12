# Q-Block Policy

**Rule:** Every pull request description must contain a Q-block — a fenced code block with the language tag `qblock` — summarizing:

1. **What** the PR changes
2. **Why** the change is needed (issue reference, motivation)
3. **How** it was verified (tests, manual steps)

**Format:**

````markdown
```qblock
What: Add policy-as-code directory with branch-name, json-format, script-executable, attribution, qblock policies

Why: ACMM Level 5 gap — governance category requires policy-as-code artifact (Fixes #14)

How: scripts/gates.sh passes; policies/ directory created with 5 policy files
```
````

**Rationale:**

- Standardizes PR descriptions for faster review
- Makes changes traceable to requirements
- Documents verification steps for reproducibility

**Enforcement:**

Gate 6 in `scripts/gates.sh` checks for a `qblock` in PR body. Run locally:

```bash
# Simulate gate check with a sample PR body file
echo '```qblock
What: test
Why: test
How: test
```' > pr-body.md
grep -q '```qblock' pr-body.md && echo "Q-block found"
```

**Violation remediation:**

Add a qblock to your PR description using the format above. Ensure all three sections (What, Why, How) are present.
