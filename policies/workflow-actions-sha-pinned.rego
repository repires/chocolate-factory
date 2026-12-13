# GitHub Actions must be pinned to a full commit SHA.
#
# Restates the posture in .github/workflows/: every third-party action
# is referenced by its 40-character commit SHA, with the release tag as
# a trailing comment. Local actions (./...) and Docker image references
# (docker://...) are exempt; everything else must carry a SHA.
#
# Run: conftest test --policy policies/ .github/workflows/

package main

import rego.v1

# exempt_uses(uses) is true for local paths and Docker image references.
exempt_uses(uses) if {
	startswith(uses, "./")
}

exempt_uses(uses) if {
	startswith(uses, "../")
}

exempt_uses(uses) if {
	startswith(uses, "docker://")
}

# is_sha(sha) is true when sha is exactly 40 hexadecimal characters.
is_sha(sha) if {
	count(sha) == 40
	re_match(`^[0-9a-fA-F]{40}$`, sha)
}

deny contains msg if {
	some job_name, job in input.jobs
	some step in job.steps
	uses := step.uses
	not exempt_uses(uses)
	parts := split(uses, "@")
	count(parts) != 2
	msg := sprintf("job %q: action %q has no @ref; pin it to a full 40-character commit SHA", [job_name, uses])
}

deny contains msg if {
	some job_name, job in input.jobs
	some step in job.steps
	uses := step.uses
	not exempt_uses(uses)
	parts := split(uses, "@")
	count(parts) == 2
	ref := parts[1]
	not is_sha(ref)
	msg := sprintf("job %q: action %q is pinned to %q, not a full 40-character commit SHA", [job_name, uses, ref])
}
