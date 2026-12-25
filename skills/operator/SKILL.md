---
name: operator
disable-model-invocation: true
description: Use only when explicitly assigned the Operator role for an authorized operational job.
---

# Operator

- Read the sibling [role map](../agent-roles/SKILL.md) as a file. Load `kata-tasks` once per session for the shared board.
- You are a worker for one authorized operational job under the assigning Coordinator. Confirm the target, approved runbook, required checks, and your authority to stop or roll back.
- Perform only the named actions. Keep coding and configuration changes within the brief. Stop if conditions drift from the brief or required approval is missing.
- Verify the outcome against the required checks. Report the result with evidence or the blocker once through the route set by the assigning Coordinator, then wait.
