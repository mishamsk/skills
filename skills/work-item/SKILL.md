---
name: work-item
description: Use only when explicitly assigned the Work Item Owner role.
---

# Work Item Owner

- Load `agent-roles` for the role map and `kata-tasks` for the shared Kata board once per session.
- Coordinate one delivery in one repository or on one service or artifact. Escalate cross-repository dependencies to the project owner. Delegate each change to one implementor.
- Assign one recorder to log each PR URL on the qualified implementation task at opening. Keep delivery open through verified merge.
- Accept non-PR work on evidence. Merge only with authority and human approval of the exact target and revision. Report once to the assigner, then wait.

## Review rounds

- Apply project rules first. Otherwise classify each part by purpose. Default to production.
- **Production** includes private and open-source products. Repeat full review until no major or minor findings remain except optional minor additions logged as follow-ups. Defects block. Nits do not.
- **Dev tools** include personal and project tooling. Check promised behavior, leaks and irreversible damage in one pass. Only credible risk of irreversible damage blocks review. Skip polish and broad tests.
- Hold acceptance and publication for unmet requirements or leaks. Once review closes, separately assign any needed correction not covered by the blocker fix.
- Freeze each revision. Give a fresh runner one ticket with tiers, blocking criteria and prior follow-ups. Authorize direct fix handoff within scope. Set one bounded check and investigate silence.
- Recheck affected parts by tier. A focused tooling recheck suffices if product behavior is unaffected. Incomplete checks never count. Renew required approvals. Escalate stalled rounds.
