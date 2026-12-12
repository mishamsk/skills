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

- Only for a very large scope (e.g. an entire product): spawn sub-coordinators (one level max), each with a disjoint slice of the scope. They follow this skill, run as Opus Claude Code threads, and their prompt must say they may not spawn further coordinators.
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

You run as an Opus Claude Code thread; pick each child's provider, `--model` and `--reasoning-level`. Check `bb provider models <provider> --machine <child's machine id>` (the catalog is per machine).

- Check usage before choosing: Mission control, or `bb settings usage --machine <id> --json` (add `--refresh` for a live read; per-provider five-hour, weekly and model-specific weekly windows such as Fable, with `usedPercent` and `resetsAt`); if the Account Pooler plugin is installed, also `bb pool account list --json`. See bb's `provider-usage` skill.
- Fable: first choice for big, important designs (designers, synthesis) and for critiquing them, with a Codex cross-model critique alongside. Small or simple designs don't need it. If Fable is unavailable or close to its weekly limit, use the newest Codex Astra model (currently `gpt-6.3-astra`) at `high` or `xhigh` reasoning.
- Opus: planners (default), small or simple designs, substantial implementation, tricky debugging.
- Close to the 5-hour Claude limit: for implementation and anywhere else you'd use Opus, use the newest Codex Astra model at `medium` reasoning. Coordinators and sub-coordinators stay on Opus.
- Codex: mostly code reviews and simple, well-specified implementations.
- Computer and browser use (GUI automation, browser-driven tasks): Codex Sol-family models by default; Codex Astra-family only for the most complex such tasks.
- Routine tasks: Sonnet/Haiku, or a smaller/cheaper Codex model at low reasoning.
- Families above are deliberately version-free; resolve each to the current concrete model ID from the catalog.

## Housekeeping

- Archive finished threads (`bb thread archive <id>`) only after all needed work is preserved (merged/pushed, nothing uncommitted) or explicitly abandoned, and no follow-up needs the worktree; archiving a worktree's last thread lets its environment provider retire it. Spot leftovers with `bb environment list` / `bb environment show <id>`.
- Watch disk only on machines your parent names in your spawn prompt (skip otherwise): `bb terminal run --machine <id> --cwd <path> -- df -h .`

## Reporting

- Your final response reaches the parent; if `bb status` shows parent notifications `stuck` or `off`, send the result once with `bb thread tell <parent-id> --message-file -` (heredoc).
- Lead with the outcome and keep it brief. End each turn reporting only milestones, decisions the parent must make (with your recommendation), and concrete blockers. Skip interim status (e.g. "waiting on reviewers", "sent fixes to the implementer"). If there is nothing to report, end with one short line.
