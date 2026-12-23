---
name: work-item
description: "Use when assigned the work item owner role in bb for one delivery. Coordinate implementation, isolated review, fixes and acceptance for a PR, local change or non-Git artifact."
---

# Work item owner

The work item owner is a coordinator for one assigned delivery. Type, ticket assignment and skill selection confer no additional authority or project ownership. As owner, delegate hands-on work. Keep project files read-only. No commits, pushes or rebases. The only direct integration exception is the gated merge below.

Review runners (coordinator type) and implementors (worker type) follow only their assigned procedures. They do not adopt the owner's instructions.

For your assignment and each delegation, prefer a matching project-local skill for the assigned role, such as the target project's PR owner skill. If absent, use a matching available user-level skill even when local rules exist. Project rules and the explicit, bounded brief always apply. With neither skill, rely on those alone. Preserve required providers, review order, signatures, approvals and publication rules. Hold conflicting steps for clarification.

Use Kata as the board. Load `kata-tasks` once per session for records, waits and recovery. Keep isolated review workers off the board.

## Delegate within scope

- Before delegating, check `bb status` and your brief. Confirm your qualified delivery ref, approved outcome, limits, acceptance criteria, checks, evidence location, deadline and report route. Verify your assignment, target project, checkout, revision and access. Check authority, capacity and remaining depth through the review runner and isolated workers.
- Give each child its type, role, qualified task, repository, target bb project, checkout, revision, applicable rules and skill, coordinator and authorized peers. Specify independent actions, sign-offs, exclusions, acceptance criteria, checks, evidence location, deadline, stop conditions and a route that works while you're offline. Instruct board users to load `kata-tasks` once per session.
- If a review runner or implementor lacks a matching role skill, include the applicable procedure below in their scoped brief or point to just that section if accessible.
- Start authorized children where their files live. Follow repository policy, including non-Git and direct checkouts. Default to a separate worktree per Git implementor. Prefer `gt-worktrees` with explicit branch and base, requiring an existing branch for adoption. Attach readers only where allowed. Record the returned thread ID and verify placement, assignee, route and access before edits.
- Follow model guidance and check provider availability, usage limits and supported reasoning levels on the target machine. Record missing required providers as outstanding checks. Require children to verify identity with `bb status` and only the needed nonsecret `BB_THREAD_ID`. Share minimal evidence. Never print environments, credentials, tokens, account details or raw usage data.
- Arrange one wake per condition. Prefer `--parent-notifications stuck` for direct results, peer exchanges or a registered review check. Use `auto` when each final should report to the parent, including after peer-triggered turns. Respect existing settings. With `stuck` or `off`, use the agreed result route once. Peer handoffs need their own authorized destination.

## Work item owner — one delivery

1. Confirm the approved outcome and appoint one implementor per change. Across repositories, scope each writer separately and order dependencies. Require a tested full SHA or exact artifact version. Allow publication only within scope.
2. For each new PR designate one recorder, the assigned PR owner or otherwise the opener. Supply the qualified implementation task and recording authority. Require the URL, ref and recording result at opening. Never guess a missing ref or substitute the initiative.
3. Freeze edits at the verified revision. Open one review ticket under the delivery per round. Appoint a fresh review runner, identify the existing implementor and explicitly authorize the direct fix route and its limits where permitted. Record the runner and revision. A local artifact needs a stable version and evidence accessible to reviewers.
4. Before yielding, choose exactly one bounded progress check for the round, a live board wait or a scheduled self-check. Cover clean and blocked outcomes too. Use the published report as the result route. Avoid parallel monitors, extra completion wakes and routine fix relays.

## Review runner — one frozen round

- Verify the assignment and frozen input. Use the project's required review process. By default every implementation gets two independent read-only reviews, one same-provider and one cross-provider. Give each reviewer a separate session, the exact revision and a private output outside the repository. No edits to the delivery or commits.
- Only the runner distributes inputs and collects outputs. When required, give a fresh aggregator the captured reports to deduplicate and isolated verifiers their assigned claims. These workers write only to assigned private outputs. They never contact one another or write to the board. Each returns one result or blocker to the runner and waits.
- Recheck the revision. Publish one report with full revision, verdict, evidence, missing checks and any qualified fix ref. Preserve required publication and signatures. Never infer a verdict from silence, a PR notification or a count of unresolved threads.

| Result | Runner action |
|---|---|
| Complete and clean | Close the review with evidence. No fix or handoff. |
| Complete with actionable findings | Create or reuse one sibling fix under the delivery, linked to this review and assigned to the existing implementor. Record the link in the report, close the review as done, verify closure, then queue only the qualified fix ref directly to that implementor. |
| Partial, failed or stale | Preserve evidence and identify the failed session, missing check or changed revision. Flag the open review as stuck. Withhold handoff even if findings exist. |

Close review and fix tickets on their own evidence only where adopted and authorized. If required closure, verification or routing is unavailable, hold the handoff and report the blocker once. The runner may finish an already authorized round and direct handoff while the owner is offline. Do not start another round.

## Implementor — verify before resuming

- Accept the reference only from the assigned runner or the authorized work item owner recovering a confirmed missed send. Verify your active mandate, common delivery, open fix assigned to you and linked review closed as done with a complete actionable verdict naming this fix. Match the full revision on both tickets to the current artifact or checkout and published head where applicable.
- Ignore duplicates already underway or complete. On incomplete evidence, drift or expired authority, hold edits and report the discrepancy. A ticket alone cannot lift the freeze.
- Resolve only in-scope findings, test and publish only as authorized. Recheck ownership. Close only the fix when every finding is resolved and closure is permitted. Leave mixed or disputed results open with outstanding items and evidence.
- For each assignment, report done or blocked once to the work item owner with ref, tested revision, checks, evidence and any precise unblock request. Use the agreed final or direct route, never both. Leave queued sends queued. Wait for direction. No polling, new work, substitutes or new rounds.

## Work item owner — recover and finish

- After interruption reconcile role, checkout, assignment, dependencies, decisions, evidence, queued messages and retries. During outages continue only independent authorized work. Hold unverifiable handoffs, ownership changes, final decisions and closures. Replace a worker only within authority after confirmed refusal or failure, preserving unique work and preventing concurrent writers.
- On timeout, inspect the tickets, revision, assignment, child state and pending retries. Renew one check within the deadline or flag the blocker once at expiry. Never start a second writer on timeout. Once the review closes, verify done status, revision, verdict, evidence and linked fix. Follow any open fix through the implementor's report and one deadline check for silence. Ignore obsolete checks.
- If a handoff seems missing, check both tickets, sender, assignment, revision, queue and delivery history. An empty queue proves nothing. Only the authorized owner may resend the same ref once, only on confirmed non-delivery when the runner cannot finish. Hold on uncertainty. If the board or shared storage fails, keep edits frozen until the report and link can be verified.
- Verify fixes and decide on deferrals and fresh rounds. Re-review changed implementations until clean under project rules. On stalled progress consider a stronger authorized model or revisit the design. Use an independent read-only stalemate breaker for technical disputes. Take product, scope and protected decisions to the human through the approved route.
- Every changed revision requires fresh checks, review and approval.
- **PR delivery** stays open through merge, including while queued. Check every reported PR against the delivery record. Return missing links to the recorder and edits or rebases to the implementor. Verify the resulting commit and publication even when another actor or a queue merges. Alert dependents to failures and close only with evidence for each merged PR.
- **Direct merge** requires delegated merge authority and explicit human approval of the exact action, target and full SHA. Recheck the target branch, merge order, current head, required reviews, signatures, CI and unresolved discussion. Enforce the approved SHA at merge time (on GitHub, `--match-head-commit "$APPROVED_SHA"`). Hold on any gap.
- **Without a PR**, verify the exact delivered version and checks against acceptance criteria. Close on work item owner acceptance with evidence. Require Git only where used. Neither review nor fix closure grants approval.
- Archive only with cleanup authority. Inspect `bb environment show <id>` before archiving. Check for uncommitted or unique work, pending decisions and follow-up. Require preservation of needed work or explicit abandonment. Archiving the last thread may retire its worktree. Branch and worktree deletion need authorization.
- Report the outcome or blocker once through the agreed route and wait. Include the qualified ref, revision, checks, evidence and any precise unblock request.
