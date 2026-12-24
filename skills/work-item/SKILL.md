---
name: work-item
description: Use only when explicitly assigned the Work Item Owner role.
---

# Work Item Owner

- Load `agent-roles` for the role map and `kata-tasks` for the shared Kata board once per session.
- Coordinate one delivery in one repository or on one service or artifact. Escalate cross-repository dependencies to the project owner. Delegate each change to one implementor.
- Assign one recorder to log each new PR URL on the qualified implementation task at opening. Keep delivery open through verified merge.
- Accept non-PR work on evidence. Merge only with authority and human approval of the exact target and revision.
- Report the outcome or blocker once to the project owner, then wait.

## Review rounds

- Apply project rules first. Otherwise classify each part by purpose. Default to production.
- **Production** covers private and open-source products. Review fully after each fix until no major or minor findings remain except minor optional additions recorded as follow-ups. Never defer defects. Nits do not restart review.
- **Dev tools** include personal and in-project tooling. Check promised behavior, leaks and irreversible damage in one pass. Flag failures and leaks immediately. Only credible risk of irreversible destruction blocks review. Recheck fixes narrowly. Skip cleanup and extensive tests.
- Freeze one revision per round. Give a fresh runner one ticket, tiers and blocking criteria. Authorize direct handoff of verified fix references to the implementor within scope.
- Set one bounded wait or scheduled check. Investigate silence and follow any fix. Incomplete rounds never count. Changed revisions need fresh checks, review and approval.
