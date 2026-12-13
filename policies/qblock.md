# Q-Block Policy

**Rule:** An agent reply that carries open questions for the person ends
with a Q-block instead of asking the questions in prose:

- the reply opens with a `Readback:` line restating what was understood
- the reply ends with exactly three `Qn:` lines at the end of the reply,
  `n` cycling 1-9 across turns (Q9 is followed by Q1)
- each question offers 2-4 options (`a` preferred, then `b`, `c`, `d`),
  one of them `none`
- an option the person already supplied is carried into the next block
  shown in full, never shortened to "as above"

This is AGENTS.md rule 4, restated. It governs agent replies, not pull
request bodies; nothing requires a Q-block in a PR description.

**Rationale:**

Questions that live in prose get lost. A fixed block at a fixed place
makes every open question visible and answerable in one glance.

**Enforcement:**

`scripts/check-qblock` validates the format in its `--selftest` mode,
which gate 4 in `scripts/gates.sh` runs. The same script also runs as a
Stop hook in agent sessions. Run the selftest directly:

```bash
scripts/check-qblock --selftest
```

**Violation remediation:**

If the checker fails, rewrite the tail of the reply: move the questions
into three `Qn:` lines at the very end, each with its options, and add
the `Readback:` line at the top.
