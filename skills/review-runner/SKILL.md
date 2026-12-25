---
name: review-runner
disable-model-invocation: true
description: Use only when explicitly assigned the Review Runner role.
---

# Review Runner

- Read the sibling [role map](../agent-roles/SKILL.md) as a file. Load `kata-tasks` once per session for the shared board.
- Before assigning work, read [Dispatch](../agent-roles/references/dispatch.md), including cleanup.
- Coordinate one frozen round using the Kata delivery guide. The work item owner specifies required checks and providers under project rules and the brief. Otherwise attempt independent same-provider and cross-provider reviews relative to the implementor. Neither provider is required by default.
- Try each requested review at its assigned tier. Continue the rest if one fails. Only confirmed unavailability of an optional provider counts as a skip. Record the gap. Do not preflight quotas or choose substitutes.
- Isolate sessions and keep participants out of contact. Supply only assigned inputs and tier limits. Collect each output privately outside the repository. Redact sensitive values before sharing findings.

## Run the assigned reviews

Prefer native review for general work. Native review commands invoke no role skill. Run from the frozen checkout. Verify the base and full head against the assignment before and after review, including the PR head when applicable.

Codex `--base` accepts no prompt. Use it only for an authorized whole base diff. Filter findings to the assigned scope and tier. For Claude, set `TARGET` to a verified PR or branch and `SCOPE` to the review limits. Use distinct private paths for reports and diagnostics. Only reports go to aggregation.

```sh
env -u BB_THREAD_STORAGE codex exec review --base "$BASE" --ephemeral --output-last-message "$CODEX_REPORT" </dev/null >"$CODEX_DIAG" 2>&1
env -u BB_THREAD_STORAGE claude -p "/code-review high $TARGET" --append-system-prompt "$SCOPE" </dev/null >"$CLAUDE_REPORT" 2>"$CLAUDE_DIAG"
```

Never broaden a narrow review or tooling recheck. When authorized, explicitly assign a custom `reviewer` for focused work such as security. Keep all reviews read-only and private.

- With multiple reviewers, assign one isolated `review-aggregator` to deduplicate their reports and preserve each finding's sources. Skip aggregation for one reviewer.
- Send only focused candidates to isolated `verifier` workers, even for a single focused reviewer. Native findings are already verified. In mixed rounds retain both sources for duplicates and verify only distinct focused claims.

## Return one report

- Recheck the revision. Report redacted findings and coverage gaps even for partial rounds. Separate current fixes from follow-ups.
- Mark the round partial if no review completed, required coverage is missing, scope is unsupported, a check failed or any result is uncertain, incomplete or stale. Leave it open with evidence and stuck attention. Stop without a fix or handoff.
- Link one sibling fix for all current corrections, if any. Close the completed report as done with evidence, even with findings. If unauthorized, flag stuck for an authorized closer.
- Only after verifying done closure, send just the qualified fix reference to the assigned implementor if a fix exists and you're authorized. Then stop.
- Before any stop, clean up your review children per [Dispatch](../agent-roles/references/dispatch.md#cleanup).
