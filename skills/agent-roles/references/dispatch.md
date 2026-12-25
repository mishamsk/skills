# Before dispatch

Only the assigner selects the role skill. Prefer the target project's skill for the assigned role, then a matching user-level skill. Project rules and the bounded brief always apply. If neither skill exists, use those alone.

Invoke the selected skill by its installed name. In Claude Code, start the initial prompt with `/skill-name` or `/plugin-name:skill-name` using the installed namespace. Pass the brief as arguments. An embedded or relayed mention cannot invoke it. In Codex, include literal `$skill-name` in the initial prompt. Use single quotes or a quoted heredoc in shell.

If a required sibling file is missing, pause affected work and report the gap.

Check authority, thread capacity and remaining depth. Preserve parentage. Consult `model-guidance` for model and reasoning settings within the assignment.

Brief each child on type, role, rules, scope, qualified task ref where applicable, authorized contacts, independent actions, sign-offs, exclusions, acceptance criteria, checks, evidence location, deadline and stop conditions. Specify a private location where required. Share only necessary nonsecret information.

Follow checkout policy. Spawn bb children where their files live with `--parent-notifications off`. This suppresses even failure notifications. Record the thread ID. Verify project, checkout, branch, exact revision, assignee, access and route as applicable before work begins.

## Supervision and recovery

Set one result route (e.g. `bb thread tell`) and one bounded check for silence at a time, scheduled or live. Kata cannot wake idle bb agents.

On timeout or silence, inspect the bb child’s status for interruptions, pending questions or approvals, and failures. Reconcile assignments, revision, evidence, delivery history, queues and retries, including after restart. Hold unverifiable handoffs. If blocked or overdue, hold affected work and report once to the authorized decision maker. Replacement requires authorization and confirmed failure or refusal.
