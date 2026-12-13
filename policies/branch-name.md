# Branch Name Policy

**Rule:** Every branch name must pass `scripts/check-branch-name`, the one
definition of the naming rule. In summary:

- `<prefix>/<rest>` where the prefix is one of: `feat`, `fix`, `docs`,
  `chore`, `sync`, `acmm`, `record`, `ci`, `quality`, `skills`, `scripts`,
  `release`, `test`, `licence` (the default prefix is `feat`)
- the name is at most 40 characters
- the part after the prefix uses lowercase letters, digits, hyphens, and
  dots, with no consecutive dots, no trailing dot or hyphen, and no dotted
  segment that is a lone dot or `.git`
- branches created by Dependabot always pass

**Examples:**

- `feat/add-policy-as-code`
- `acmm/policy-as-code`
- `fix/build-failure-14`

**Rationale:**

AGENTS.md rule 3: one definition of the naming rule, repeated in the
ruleset record and checked in several places, so a branch that passes one
check passes them all.

**Enforcement:**

- the pre-push hook runs `scripts/check-branch-name`
- the `branch-name` CI workflow runs it via `scripts/gates.sh` gate 4

**Violation remediation:**

Rename the branch locally, or delete and recreate it if it is already on
the remote:

```bash
git branch -m <old-prefix>/<name> <new-prefix>/<name>
git push origin :<old-prefix>/<name> <new-prefix>/<name>
```
