# Script Executable Policy

**Rule:** Every tracked file under `scripts/`, `.githooks/`, and
`tests/run` must be recorded in git with mode `100755` (not `100644`).
Gate 3 in `scripts/gates.sh` reads the mode from the git index, so the
bit must be staged, not just set on disk.

**Rationale:**

- Scripts in `scripts/` are invoked directly (e.g., `scripts/gates.sh`)
- Git hooks in `.githooks/` must be executable to run via `core.hooksPath`
- A missing executable bit causes "permission denied" errors

**Enforcement:**

Gate 3 in `scripts/gates.sh` verifies the recorded modes. Run:

```bash
scripts/gates.sh

```

Or check the index directly:

```bash
git ls-files -s scripts .githooks tests/run
# Every line should start with 100755
```

**Violation remediation:**

```bash
chmod +x scripts/your-script.sh
git add scripts/your-script.sh
```
