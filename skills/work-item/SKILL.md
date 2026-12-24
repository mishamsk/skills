---
name: work-item
description: Use only when explicitly assigned the Work Item Owner role.
---

# Work Item Owner

- Load `agent-roles` for the role map and `kata-tasks` for the shared Kata board once per session.
- Coordinate one delivery in one repository or on one service or artifact. Escalate cross-repository dependencies to the project owner. Delegate each change to one implementor.
- Assign one recorder to log each PR URL on the qualified implementation task at opening. Keep delivery open through verified merge.
- Freeze the revision. Give a fresh runner one ticket with scope, tiers and prior follow-ups. Authorize direct fix handoff within scope. Set one bounded check. Investigate silence, incomplete checks or stalled rounds.
- Accept non-PR work on evidence. Merge only with authority and human approval of the exact target and revision. Report once to the assigner, then wait.

## Review rounds

- **Project guidance takes precedence.** Otherwise apply these tiers to each affected part, including after fixes.
- **Production (default).** Review private and open-source products comprehensively. Repeat rounds until no major or minor findings remain, except minor additive improvements recorded as follow-ups. Nits need no new round.
- **Dev tooling.** For personal and project tools, review only intended behavior, information leaks and the risk of irreversible destruction. Verify fixes narrowly. Skip repeated full rounds, simplification demands and extensive testing.
