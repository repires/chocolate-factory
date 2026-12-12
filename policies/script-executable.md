# Script Executable Policy

**Rule:** Every tracked file under `scripts/` and `.githooks/` must carry the executable bit:

```bash
test -x <path>
```

**Rationale:**

- Scripts in `scripts/` are invoked directly (e.g., `scripts/gates.sh`)
- Git hooks in `.githooks/` must be executable to run via `core.hooksPath`
- A missing executable bit causes "permission denied" errors

**Enforcement:**

Gate 3 in `scripts/gates.sh` verifies executable bits. Run:

```bash
scripts/gates.sh
```

Or check manually:

```bash
find scripts .githooks -type f -not -executable
# Should return nothing
```

**Violation remediation:**

```bash
chmod +x scripts/your-script.sh
git add scripts/your-script.sh
```
