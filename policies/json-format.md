# JSON Format Policy

**Rule:** All tracked JSON files outside `toothpaste-kit/` must satisfy:

1. **Parses as valid JSON** — The file must be parseable by `jq` or Python's `json` module
2. **2-space indent** — Nested objects must be indented with 2 spaces
3. **Single trailing newline** — File must end with exactly one `\n` character
4. **No trailing whitespace** — No line may end with spaces or tabs
5. **No tab indentation** — Indentation must use spaces only, no tabs

**Rationale:**

- Consistent formatting reduces diff noise
- Makes code review easier
- Prevents merge conflicts from formatting changes

**Enforcement:**

Gate 2 in `scripts/gates.sh` checks all tracked JSON files. Run:

```bash
scripts/gates.sh
```

Or check a single file:

```bash
# Check if file is valid JSON
jq empty yourfile.json && echo "Valid JSON"

# Check formatting
cat -A yourfile.json | head -20
```

**Violation remediation:**

Use `jq` to reformat:

```bash
jq . yourfile.json > tmp.json && mv tmp.json yourfile.json
```

Or use Python:

```bash
python3 -m json.tool yourfile.json > tmp.json && mv tmp.json yourfile.json
```
