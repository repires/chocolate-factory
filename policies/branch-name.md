# Branch Name Policy

**Rule:** Branches must be named according to the following pattern:

`<type>/<description>[-<number>]`

Where:

- `<type>` is one of: `feature`, `bugfix`, `hotfix`, `chore`, `docs`, `test`, `refactor`
- `<description>` is a short, kebab-cased summary of the change
- `<number>` is the related issue number (optional, recommended)

**Examples:**

- `feature/add-policy-as-code`
- `bugfix/fix-build-failure`
- `hotfix/security-patch`
- `chore/update-dependencies`
- `docs/update-readme`
- `test/add-unit-tests`
- `refactor/cleanup-utils`
- `feature/support-json-v2-42`

**Rationale:**

- Consistent naming improves repository hygiene
- Makes it easy to identify the purpose of a branch at a glance
- Supports automation (e.g., version bump determination, release notes generation)

**Enforcement:**

This policy is enforced via a pre-push hook or CI check. The check:

1. Reads the current branch name
2. Validates it matches the pattern `^(feature|bugfix|hotfix|chore|docs|test|refactor)/[a-z0-9-]+(-[0-9]+)?$`
3. Fails the push if the branch name does not match

**Violation remediation:**

If your branch name does not match this policy, rename it:

```bash
git branch -m <old-name> <new-name>
git push origin :<old-name> <new-name>
```
