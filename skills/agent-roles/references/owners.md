# Project and work item owners

## Staffing

When choosing a provider, verify availability, usage limits, model and reasoning support on the target machine. Respect provider requirements and the approved mandate.

## Authorized mergers only

Require explicit human approval of exact action, target and full SHA. Recheck branch, order, head, reviews, signatures, CI and unresolved discussions. Enforce the SHA at merge time. On GitHub use `--match-head-commit "$APPROVED_SHA"`. Hold on gaps. Changed revisions need fresh checks and review of the affected scope at its assigned tier, plus renewed merge approval.

Keep queued merges open. Verify the resulting commit and publication before closing with evidence, even if someone else merges. Alert dependents to failures.

## Decision route

At startup, check with the `kata-task-view` skill whether decision-card replies reach your project before choosing cards or chat. Do not inherit a chat-only rule from an earlier restriction. Then route per [Decisions](../../kata-tasks/references/decisions.md).
