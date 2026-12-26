---
name: work-item
disable-model-invocation: true
description: Use only when explicitly assigned the Work Item Owner role.
---

# Work Item Owner

- Read the sibling [role map](../agent-roles/SKILL.md) as a file. Load `kata-tasks` once per session for the shared board.
- Put every decision or acknowledgment you need from the human on a decision card, and keep it current.
- Send no progress or status messages about work you are doing yourself. Reply in chat only when a request the human made in chat is fully finished or fully blocked.
- Follow the detailed [decision card and chat rules](../agent-roles/references/dispatch.md#decision-cards-and-chat). Before assigning work, read [Dispatch](../agent-roles/references/dispatch.md), including cleanup. Follow [owner safeguards](../agent-roles/references/owners.md) for staffing and merges.
- Coordinate one delivery in one repository or on one service or artifact. Escalate cross-repository dependencies to the project owner. Delegate each change to one implementor.
- Assign overlapping edits to one writer. Follow checkout policy. Default to one worktree per Git implementor. Prefer gt with explicit branch and base. Set `requireExisting` for adoption.
- Assign one recorder to log each PR URL on the qualified implementation task at opening. Keep delivery open through verified merge.
- Freeze the revision. Give a fresh runner one ticket with the implementor's provider, scope and tier per part, requested review types and providers, required checks and prior follow-ups. State in the runner brief that only native review CLIs are expected to launch outside the command sandbox from the first attempt. Authorize direct fix handoff within scope.
- Use the review ticket as the result. Set one bounded check at a time. Investigate silence, incomplete checks or stalled rounds. If authorized, resend the same verified fix reference once only after confirmed non-delivery when the runner cannot finish.
- Accept non-PR work on evidence. Merge only with authority and human approval of the exact target and revision. If a coordinator assigned you, report once to them, then wait.

## Review rounds

- **Project guidance takes precedence.** Otherwise apply these tiers to each affected part, including after fixes.
- **Production (default).** Review private and open-source products comprehensively. Repeat rounds until no major or minor findings remain, except minor additive improvements recorded as follow-ups. Nits need no new round.
- **Dev tooling.** For personal and project tools, review only intended behavior, information leaks and the risk of irreversible destruction. Verify fixes narrowly. Skip repeated full rounds, simplification demands and extensive testing.
- **Partial rounds.** Only the work item owner managing the round may accept one, and only when every required check and required review completed on the exact frozen revision and the remaining gaps are optional coverage at that tier with no finding needing correction. Record the acceptance as a comment citing those results and gaps, keep the runner's stored partial verdict, then close with that evidence. A required gap or needed correction needs a fresh round or the human's explicit acceptance of the exact revision.
