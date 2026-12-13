# JSON Format Policy

**Rule:** Every tracked JSON file outside `toothpaste-kit/` must parse as
valid JSON.

Only parsing is gated. Indentation, trailing newlines, and trailing
whitespace are not checked by any gate, so no formatting style is
required; keep diffs small and consistent with the file you touched.

**Rationale:**

Gate 2 in `scripts/gates.sh` exists so a broken JSON file cannot land
unnoticed. Formatting beyond parseability is deliberately left to the
author: a checker nobody asked for would only add diff noise.

**Enforcement:**

Gate 2 in `scripts/gates.sh` parses every tracked `*.json` outside
`toothpaste-kit/` with Python's `json` module. Run:

```bash
scripts/gates.sh
```

Or check a single file:

```bash
python3 -c 'import json,sys; json.load(open(sys.argv[1]))' yourfile.json
```

**Violation remediation:**

Fix the parse error the gate names (file and line), then re-run
`scripts/gates.sh`.
