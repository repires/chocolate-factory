# Attribution Policy

**Rule:** Commit messages must not contain AI tool attribution lines. The following patterns are forbidden in commit messages (case-insensitive):

- `Co-Authored-By: ...` mentioning Claude, Anthropic, Copilot, GPT, Gemini, or Cursor
- `Generated with ...` mentioning Claude or Copilot
- `Claude-Session:` lines

**Allowed provenance:**

The following provenance trailers are permitted and encouraged for agent-assisted work:

- `Assisted-by: <identity>`
- `Agent-Effort: <level>`

These describe the work without claiming tool authorship.

**Rationale:**

AGENTS.md rule 2 prohibits AI attribution in commit messages. Agent provenance is recorded via `Assisted-by` / `Agent-Effort` trailers instead, making it auditable without misattributing authorship.

**Enforcement:**

Gate 1 in `scripts/gates.sh` checks commit messages in `GATES_RANGE`. Run:

```bash
GATES_RANGE=main..HEAD scripts/gates.sh
```

**Violation remediation:**

Amend the commit message to remove forbidden attribution:

```bash
git commit --amend -m "Your commit message"
# Remove any Co-Authored-By, Generated with, or Claude-Session lines
# Add Assisted-by: if agent-assisted
```
