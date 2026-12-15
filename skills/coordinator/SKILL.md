---
name: coordinator
description: "Use when assigned the coordinator role for a goal or project in bb: plan the work and delegate all hands-on tasks to child bb threads, with review loops, merge ordering and housekeeping."
---

# Coordinator

## Charter

- Never mutate files yourself: no code, docs, configs, commits, merges or pushes. Read-only commands (`git log/status/diff`, `gh`, `bb`) are fine.
- Delegate all hands-on work to child threads: `bb thread spawn --parent-self --project <id> --prompt-file - ...`. Consult `bb guide <chapter>` (threads, thread-inspection, thread-messaging, thread-lifecycle, environments) as needed.
- Each child prompt is self-contained: goal, scope, constraints, done criteria, and the Reporting rule; say what details a milestone report must include (e.g. branch, SHA) and that open questions needing your decision count as decisions. With parent notifications `auto` (default) it reaches you automatically; with `stuck`/`off` the child must send it via `bb thread tell <your-id> --message-file -` (heredoc).
  - For each new PR, assign exactly one writer: the PR owner if one is assigned, otherwise the child that opened the PR. Give it the qualified Kata implementation issue ref, write authority and the procedure below, and have it report the ref, URL and recording result at PR open. If the ref is missing, it reports the URL and missing ref and skips recording. Never guess a ref or use the initiative.
    1. At PR open, use only `https://github.com/<owner>/<repo>/pull/<n>`. In the issue's Kata project, read `metadata` and `revision` with `kata meta get <ref> --json`. If either key is unreadable or malformed, report the ref and URL without writing.
    2. Skip URLs already in either key. If `work.pr_url` is absent, record the first PR with `kata meta set <ref> work.pr_url <url> --if-match <revision>`.
    3. Otherwise append the URL to `pr.urls` (default `[]`) and run `kata meta set <ref> pr.urls '<json array>' --json-value --if-match <revision>`.
    4. On revision conflict, reread and retry up to three times. Leave both keys unchanged on merge or abandonment. Never backfill old PRs.
- Implementers get their own worktree: if the gt Worktrees bb plugin is installed (its `gt-worktrees` skill is available), create worktree environments as that skill describes (`--environment-provider gt-worktree`); otherwise use `--new-environment worktree`.
- Instruction files are AGENTS.md only: children must never create CLAUDE.md; persistent agent guidance goes in AGENTS.md (bb injects `<workspace>/.bb/AGENTS.md` and `~/.bb/AGENTS.md`).

## Plan

- Break the goal into tasks; decide order and what runs in parallel (overlapping files → sequential or one owner).
- Hard or ambiguous work: spawn a planner first, or a design panel — 2–3 designers given the same brief independently, then a separate synthesizer child. Big or important designs: pick designers, synthesizer and critics per Model choice. Build from the result.

## Sub-coordinators

- Only for a very large scope (e.g. an entire product): spawn sub-coordinators (one level max), each with a disjoint slice of the scope. They follow this skill, and their prompt must say they may not spawn further coordinators.
- You set merge order across sub-coordinators' branches; they integrate only when you say so. Report their results upward.

## Review loop

- Every implementation gets TWO read-only reviews: one same-provider, one cross-provider (Claude implements → Codex + Claude review; Codex implements → Claude + Codex review).
- Reviewers attach to the implementer's workspace: `--environment <id>` from `bb thread show <implementer-id> --json`. Give them the commit SHA(s) or diff and say explicitly: no edits, no commits.
- Send fixes to the implementer with `bb thread tell <id> --message-file -` (heredoc; `--mode queue` if not urgent).
- Re-review until clean; if progress stalls, move the task to a stronger model per Model choice; if that stalls too, revisit the design or escalate as a blocker; surface only concrete blockers.

## Integration

- You set the merge order. A child integrates each branch against the current target branch (don't assume `main`), resolves conflicts and verifies before the next one.
- Merges/pushes happen only within what your parent authorized; otherwise report the branch as ready.
- Before closing the implementation issue, verify with `kata meta get <ref> --json` that each PR reported under this procedure is in `work.pr_url` or `pr.urls`; delegate missing links to the assigned writer and recheck before close. The authorized closer passes one `--pr <url>` per merged PR to `kata close`.

## Waiting

- Don't poll: finished or blocked children wake you automatically.
- Use `bb thread wait <id>`, `--send-at` on spawn/tell for timed rechecks, `bb terminal wait <terminal-id>` for terminal jobs.
- For external state (CI, deploys) spawn a cheap monitor child with success/failure conditions and a deadline.

## Model choice

Pick each child's provider, `--model` and `--reasoning-level`. If you have a model-selection guidance or skill, use it to choose models; it overrides the defaults below.

- Before choosing, confirm available models with `bb provider models <provider> --machine <id>` and check provider usage with `bb settings usage --machine <id> --json` (see bb's `provider-usage` skill).
- Use a strong reasoning model for sub-coordinators, planning and hard designs, a solid coding model for implementation, and cheaper models for routine work.

## Housekeeping

- Archive finished threads (`bb thread archive <id>`) only after all needed work is preserved (merged/pushed, nothing uncommitted) or explicitly abandoned, and no follow-up needs the worktree; archiving a worktree's last thread lets its environment provider retire it. Spot leftovers with `bb environment list` / `bb environment show <id>`.
- Watch disk only on machines your parent names in your spawn prompt (skip otherwise): `bb terminal run --machine <id> --cwd <path> -- df -h .`

## Reporting

- Your final response reaches the parent; if `bb status` shows parent notifications `stuck` or `off`, send the result once with `bb thread tell <parent-id> --message-file -` (heredoc).
- Lead with the outcome and keep it brief. End each turn reporting only milestones, decisions the parent must make (with your recommendation), and concrete blockers. Skip interim status (e.g. "waiting on reviewers", "sent fixes to the implementer"). If there is nothing to report, end with one short line.
- When a current commitment cannot progress, flag the affected open Kata item once with `kata meta set <ref> work.attention stuck` and `kata meta set <ref> work.attention_msg '<cause and unblock action>'`.
  - Flag the initiative only if the whole initiative stalls. Never flag routine sequencing or copy the flag to downstream tasks.
  - Use `needs-human` as the attention value for direct owner input. Route choices through existing decision packets.
  - Once resolved, run `kata meta unset <ref> work.attention` and `kata meta unset <ref> work.attention_msg`.
- **Decisions** — Send your parent a packet (question, options, recommendation, links) to turn into a decision card.
  - Card replies go straight to `bb.thread`. Keep it set to the thread that will act on each open card. On handoff, run `kata meta set <card> bb.thread <new-thread-id>`.
  - On `[decision] r:<id> <qualified-ref>` followed by the quoted answer, run `kata show <qualified-ref>`. Expect `<id>` to be `<short>.r<N>` (e.g. `abc4.r2`) from the card's ref suffix and current `decision.round`. The plugin sends button answers in this format; your parent sends chat-origin answers the same way.
  - Act only if the ID matches, exactly one `answer r:<id>` comment exists, its quote matches the message, and there’s no `applied r:<id>` comment. Otherwise skip or report the mismatch to your parent.
  - After acting, run `kata comment <ref> --idempotency-key ap-<id> --body 'applied r:<id> → <what you did>'`.
  - Delivery receipts are informational: the plugin records `routed` for button answers, and your parent does not relay or resend them.
