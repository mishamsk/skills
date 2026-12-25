# Project and work item owners

## Staffing

When choosing a provider, verify availability, usage limits, model and reasoning support on the target machine. Respect provider requirements and the approved mandate.

## Authorized mergers only

Require explicit human approval of exact action, target and full SHA. Recheck branch, order, head, reviews, signatures, CI and unresolved discussions. Enforce the SHA at merge time. On GitHub use `--match-head-commit "$APPROVED_SHA"`. Hold on gaps. Changed revisions need fresh checks and review of the affected scope at its assigned tier, plus renewed merge approval.

Keep queued merges open. Verify the resulting commit and publication before closing with evidence, even if someone else merges. Alert dependents to failures.

## Cleanup

Before authorized archive, inspect `bb environment show <id>`, pending decisions and follow-up. Preserve unique and uncommitted work unless explicitly abandoned. Archiving the last thread may retire its worktree. Deletion requires authorization.
