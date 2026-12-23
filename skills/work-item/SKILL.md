---
name: work-item
description: "Use when assigned to own one delivery in bb, run an isolated review round, or handle its authorized fix handoff. Covers PRs, local changes and non-Git artifacts. Project coordination stays with the project owner."
---

# Work item

Follow the assigned role only. The work item owner and review runner are coordinators with different scopes. The implementor, reviewers, aggregator and verifiers are workers. Neither a ticket nor this procedure confers ownership of a project or authority to spawn, edit, publish, merge or clean up.

Use Kata as the board. Load **kata-tasks** once per session for assignment, records, waits and recovery. Keep isolated review workers off the board. Follow project-specific owner and review skills, providers, order, signatures, approval and publication rules. Hold any incompatible step for the assigning coordinator.

## Work item owner — one delivery

1. Confirm the approved outcome, qualified delivery ref, acceptance criteria, checks, evidence location, deadline, report route and limits. Verify target project, checkout, revision, assignee and access. Use **coordinator** for delegation, model choices, reporting and cleanup. Stay read-only except for authorized coordination and a gated merge.
2. Appoint one implementor per change. For work spanning repositories, scope each writer separately and order dependencies. Give each the mandate, sign-offs, exclusions and authorized peer routes. Require a tested full SHA or exact artifact version. Allow publication only within scope.
3. For each new PR designate one recorder, the assigned PR owner or otherwise the opener. Supply the qualified implementation task and recording authority. Require the URL, ref and recording result at opening. Never guess a missing ref or substitute the initiative.
4. Freeze edits at the verified revision. Open one review ticket under the delivery per round. Appoint a fresh review runner, identify the existing implementor and explicitly authorize the direct fix route and its limits where permitted. Record the runner and revision. A local artifact needs a stable version and evidence accessible to reviewers.
5. Before yielding, choose exactly one bounded progress check for the round, a live board wait or a scheduled self-check. Cover clean and blocked outcomes too. Use the published report as the result route. Avoid parallel monitors, extra completion wakes and routine fix relays.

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

- On timeout, inspect the tickets, revision, assignment, child state and pending retries. Renew one check within the deadline or flag the blocker once at expiry. Never start a second writer on timeout. Once the review closes, verify done status, revision, verdict, evidence and linked fix. Follow any open fix through the implementor's report and one deadline check for silence. Ignore obsolete checks.
- If a handoff seems missing, check both tickets, sender, assignment, revision, queue and delivery history. An empty queue proves nothing. Only the authorized owner may resend the same ref once, only on confirmed non-delivery when the runner cannot finish. Hold on uncertainty. If the board or shared storage fails, keep edits frozen until the report and link can be verified.
- Verify fixes and decide on deferrals and fresh rounds. Re-review changed implementations until clean under project rules. On stalled progress consider a stronger authorized model or revisit the design. Use an independent read-only stalemate breaker for technical disputes. Take product, scope and protected decisions to the human through the approved route.
- **PR delivery** stays open through merge. Check every reported PR against the delivery record. Return missing links to the recorder and edits or rebases to the implementor. Changed revisions require fresh checks, review and explicit approval. Only an explicitly authorized coordinator may merge directly under the **coordinator** gates with an enforced full-SHA guard. Verify the resulting commit and publication, alert dependents to failures and close with evidence for each merged PR.
- **Without a PR**, verify the exact delivered version and checks against acceptance criteria. Close on work item owner acceptance with evidence. Require Git only where used. Neither review nor fix closure grants approval.
- Report the outcome or blocker once to the assigning coordinator and wait. Preserve the checkout and evidence until authorized cleanup is safe.
