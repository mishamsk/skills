# Decisions and replies

Apply the [identity and write checks](../SKILL.md#before-every-write) to every mutation. Use ordinary attention on the existing task for a fact or unblock. Use a decision ticket for one question that needs a verifiable human answer.

## Ask

- Search the responsible project for an existing request. Avoid competing requests. The artifact author owns critique, publication, revisions and the decision ticket. A coordinator can own a scope question. Check access, plugin support and reply delivery for this project. A cross-project CLI ref does not imply Reply support. Where it is unsupported, use an approved direct human channel.
- The asker creates one ticket per question with the exact question, options, recommendation and evidence links. The `decision` label makes it a card. Without it Tasks shows a plain task with no options, links or Reply. Set `--owner` and `bb.thread` to your own live thread. Replies go only to the creator. Omit `--parent` if there is no delivery.

```sh
kata create "$QUESTION" --project "$PROJECT" --parent "$DELIVERY" --label decision \
  --owner "$BB_THREAD_ID" --meta "bb.thread=$BB_THREAD_ID" \
  --body "$BODY" --idempotency-key "$DECISION_KEY" --json
```

- Set the card fields. Each value is a plain string, serialized JSON where noted, so omit `--json-value`.
  - `decision.options`: JSON list, at most 26, of `{"key":"A","label":"..."}`. Keys are non-empty, up to 40 characters. Labels are up to 500. A list of plain strings is unreadable.
  - `decision.recommendation`: one option key, not JSON. Other text marks no option.
  - `decision.links`: JSON list, at most 50, of `{"label":"...","kind":"..."}` plus its kind's fields. Labels are up to 300 characters. One longer makes the field unreadable. Any other kind or a missing field shows only the label. Link PRs, docs and evidence.
    - `url`: `href`, http or https.
    - `thread`: `threadId`, as `thr_...`.
    - `thread-storage`: `threadId` and a relative `path` with no leading `/`, `..` segment or backslash.
    - `file`: an absolute `path` with no `..` segment. Opens only on the configured host, otherwise shows as text.
- Guard every write, including each field above and each attention write below, with a `$REV` reread just before that command, never reused. Add the flags chosen in the identity check.

```sh
REV=$(kata meta get "$DECISION" --json | jq -er .revision) &&
  kata meta set "$DECISION" decision.options \
    '[{"key":"A","label":"Merge now"},{"key":"B","label":"Hold"}]' --if-match "$REV" --agent
```

- Verify the complete ticket and route. The check covers the label, owner and `bb.thread`, the options and links schema above, and a recommendation that is an option key. `$KATA_TASKS_DIR` is the installed kata-tasks skill directory, the parent of this file's `references/`. Pass the same flags. Only exit 0 passes. Then confirm the Tasks card shows its buttons and links with no "Could not read" warning.

```sh
sh "$KATA_TASKS_DIR/scripts/check-decision.sh" "$DECISION" --project "$PROJECT"
```

- Then set `work.attention_msg` before `work.attention=needs-human`, each REV-guarded.

## Record the answer

Tasks saves the reply and its annotations as a comment, stores its `uid` in `decision.answer_id`, clears the human flag and notifies only the creator. The decision stays open. Never repost a saved reply.

For a direct chat reply, only when authorized and `decision.answer_id` is unset, the creator records the exact human words as a comment marked with their source. Verify the saved comment. Store its `uid` in `decision.answer_id`, then unset `work.attention` and `work.attention_msg`. Before each write refresh the revision and confirm the request still matches. Hold on conflict.

```sh
kata comment "$DECISION" --body "$SOURCE_AND_REPLY" --idempotency-key "answer-$DECISION_UID" --json
```

## Handle and close

1. The creator rereads the ticket and the comment named by `decision.answer_id`. Verify direct human provenance. A forwarded agent message or delivery receipt confers no approval. Hold stale, ambiguous or conflicting answers for clarification.
2. Approval covers only the specified action and revision. The coordinator still directs workers. Implementation continues on the delivery ticket.
3. Record the outcome in the close message and close only the decision as done, with actual evidence. Closure confirms the answer was handled, including a refusal. If the ticket changed, reread it first. `$REV` comes from that reread.

```sh
kata close "$DECISION" --done -m "$OUTCOME" --reviewed "$REVIEWED_PATH" \
  --if-match "$REV" --agent
```

A different question gets a new decision ticket linked with `--related "$DECISION"`. If the question changes before it is answered, the creator opens that ticket and closes the old one, its outcome naming the new ref ("superseded by <project#ref>").

## After a restart

Use only ticket state and `decision.answer_id`. Comment wording never sets state. An open ticket with an answer ID is in its creator's queue. A closed decision needs no action. If the creator is unavailable, preserve the reply on the ticket.
