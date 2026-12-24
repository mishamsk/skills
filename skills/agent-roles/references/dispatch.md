# Before dispatch

Only the assigner selects the role skill. Prefer a target project match, then an available user-level match. Otherwise use project rules and the bounded brief.

Check authority, capacity and remaining depth through isolated workers. Preserve parentage. Verify provider availability, usage limits, model and reasoning support on the target machine. Honor reviewer requirements. For implementation reviews, default to two independent read-only sessions, one same-provider and one cross-provider, with private outputs outside the repository. Both reviewers can serve in one round. Flag missing checks.

Brief each child on type, role, skill, rules, scope, qualified ref, authorized contacts, independent actions, sign-offs, exclusions, acceptance criteria, checks, evidence location, deadline and stop conditions. Share only necessary nonsecret information.

Follow checkout policy. Default to one worktree per Git implementor. Prefer gt with explicit branch and base. Set `requireExisting` for adoption. Assign overlapping edits to one writer.

Spawn bb children where their files live with `--parent-notifications off`. This suppresses even failure notifications. Record the thread ID. Verify project, checkout, branch, exact revision, assignee, access and route before edits.

## Supervision and recovery

Set one result route (e.g. `bb thread tell`) and one bounded check for silence at a time, scheduled or live. Kata cannot wake idle bb agents.

The frozen review ticket is the runner’s result. The work item owner sets one check at a time.

For findings that need a fix in this delivery, the runner sends the verified linked fix ref directly to the existing implementor only after confirming review closure as done. If non-delivery is confirmed and the runner cannot finish, only the authorized work item owner may resend it once.

On timeout or silence, inspect the bb child’s status for interruptions, pending questions or approvals, and failures. Reconcile assignments, revision, evidence, delivery history, queues and retries, including after restart. Hold unverifiable handoffs. If blocked or overdue, hold affected work and report once to the authorized decision maker. Replacement requires authorization and confirmed failure or refusal.

Before authorized archive, inspect `bb environment show <id>`, pending decisions and follow-up. Preserve unique and uncommitted work unless explicitly abandoned. Archiving the last thread may retire its worktree. Deletion requires authorization.

## Authorized mergers only

Require explicit human approval of exact action, target and full SHA. Recheck branch, order, head, reviews, signatures, CI and unresolved discussions. Enforce the SHA at merge time. On GitHub use `--match-head-commit "$APPROVED_SHA"`. Hold on gaps. Changed revisions need fresh checks and review of the affected scope at its assigned tier, plus renewed merge approval. Keep queued merges open. Verify resulting commit and publication before closing with evidence. Alert dependents to failures.
