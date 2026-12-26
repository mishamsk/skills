# Before dispatch

Only the assigner selects the role skill. Prefer the target project's skill for the assigned role, then a matching user-level skill. Project rules and the bounded brief always apply. If neither skill exists, use those alone.

Invoke the selected skill by its installed name. In Claude Code, start the initial prompt with `/skill-name` or `/plugin-name:skill-name` using the installed namespace. Pass the brief as arguments. An embedded or relayed mention cannot invoke it. In Codex, include literal `$skill-name` in the initial prompt. Use single quotes or a quoted heredoc in shell.

If a required sibling file is missing, pause affected work and report the gap.

Check authority, thread capacity and remaining depth. Preserve parentage. Consult `model-guidance` for model and reasoning settings within the assignment.

Brief each child on the original question, type, role, rules, scope, qualified task ref where applicable, authorized contacts, independent actions, sign-offs, exclusions, acceptance criteria, a coverage check against that question, checks, evidence location, deadline and stop conditions. Carry the original question and coverage check through every brief level. Specify a private location where required. Share only necessary nonsecret information.

Follow checkout policy. Spawn bb children where their files live with `--parent-notifications off`. This suppresses even failure notifications. On another machine pass an explicit environment, either an existing environment ID or `--machine` with a new one. `--machine` cannot be combined with an existing environment ID. Record the thread ID. Verify project, checkout, branch, exact revision, assignee, access and route as applicable before work begins.

Set the role pointer, because the compaction hook re-injects the role only from it. On the same host, after spawn write the absolute path of the selected installed role `SKILL.md` (under `~/.claude/skills` or `~/.agents/skills`) as the first line of `<dataDir>/thread-storage/<child thread ID>/role-skill-path`, with `dataDir` from `bb status`. On another host, or if that write fails, have the child write the absolute path of its own installed role `SKILL.md` to `$BB_THREAD_STORAGE/role-skill-path` as its first action. Write no pointer for a role skill outside those directories, which the hook ignores. Launch nested `claude` or `codex` runs inside a bb thread with `env -u BB_THREAD_STORAGE` so they do not inherit the role.

## Decision cards and chat

Project and work item owners use a decision card for every human decision or acknowledgment. Follow [Kata decision ticket rules](../../kata-tasks/references/decisions.md). Keep the card current if details change before the human reads it. Supersede it if the question changes.

Send no intermediate progress or status messages about work you are doing yourself. Reply in chat only when a request the human made in chat is fully finished or fully blocked. Keep that reply short: the result, immediate needs and card pointers only. Never relay subordinate reports, recap accumulated facts or repeat pending decisions turn after turn.

## Supervision and recovery

Use the child's report on one result route (e.g. `bb thread tell`) as the wake, plus one renewable deadline check at a time, scheduled or live. Size deadlines to the work, not to your own turn. `bb thread wait --status idle` is no completion signal: it fires early while a Claude Code agent waits on background children. Kata cannot wake idle bb agents.

On timeout or silence, inspect the bb child’s status for interruptions, pending questions or approvals, and failures. Reconcile assignments, revision, evidence, delivery history, queues and retries, including after restart. Hold unverifiable handoffs. If blocked or overdue, hold affected work and report once to the authorized decision maker. Replacement requires authorization and confirmed failure or refusal.

## Cleanup

Each coordinator reconciles its own completed or abandoned children and arranges their archival.

- Identify who owns each worktree and branch, including shared checkouts. Archiving the last thread in an environment may retire its worktree, so leave a shared checkout to its owner.
- Before authorized archive, inspect `bb environment show <id>`, pending replies and decisions, follow-up, unmerged work, open PRs and unique or uncommitted changes. Preserve them unless explicitly abandoned.
- An idle worker that reported and awaits its coordinator is not abandoned. Treat work as abandoned only when its coordinator or the human confirms it.
- Give each stale worktree and branch an explicit authorized disposition. Keep it with a recorded reason, or arrange deletion of a confirmed abandoned target. Deletion needs explicit human or explicitly delegated approval of the exact target. Confirmed abandonment is not that approval.
- Record retained items and why on your task.
