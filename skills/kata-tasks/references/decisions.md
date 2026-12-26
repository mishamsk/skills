# Decisions and replies

Apply the [identity and write checks](../SKILL.md#before-every-write) to every mutation. Use ordinary attention on the existing task for a fact or unblock. Use a decision ticket for one question that needs a verifiable human answer.

## Ask

- Search the responsible project for an existing request. The artifact author owns critique, publication, revisions and the decision ticket. A coordinator can own a scope question. Check access, plugin support and reply delivery for this project. A cross-project CLI ref does not imply Reply support. Where Reply is unsupported, use an approved direct human channel. Avoid competing requests.
- The asker creates one ticket per question with the exact question, options, recommendation and evidence links. Link the delivery if there is one, otherwise omit `--parent`. Record your own live thread in `bb.thread`. Replies go only to the creator.

```sh
kata create "$QUESTION" --project "$PROJECT" --parent "$DELIVERY" --label decision \
  --owner "$BB_THREAD_ID" --meta "bb.thread=$BB_THREAD_ID" \
  --body "$BODY" --idempotency-key "$DECISION_KEY" --as "$BB_THREAD_ID" --teammate "" --json
```

- Follow the receiving interface's schema. For interfaces expecting JSON strings in `decision.options` and `decision.links`, store serialized JSON as strings, plus `decision.recommendation`. Verify the complete ticket and route, then set `work.attention_msg` before `work.attention=needs-human`. Guard each write with a fresh revision.

```sh
kata meta set "$DECISION" "$KEY" "$VALUE" --if-match "$REV" --as "$BB_THREAD_ID" --teammate "" --agent
```

## Record the answer

Tasks saves the reply and its annotations as a comment, stores the comment's `uid` in `decision.answer_id`, clears the human flag and notifies only the creator. The decision stays open. Never repost a saved reply.

For a direct chat reply, only when authorized and `decision.answer_id` is unset, the creator records the exact human words as a comment marked with their source. Verify the saved comment. Store its `uid`, then clear `work.attention` and `work.attention_msg`. Before each write confirm the request still matches and refresh the revision. Hold on conflict.

```sh
kata comment "$DECISION" --body "$SOURCE_AND_REPLY" --idempotency-key "answer-$DECISION_UID" --as "$BB_THREAD_ID" --teammate "" --json
kata meta set "$DECISION" decision.answer_id "$COMMENT_UID" --if-match "$REV" --as "$BB_THREAD_ID" --teammate "" --agent
kata meta unset "$DECISION" work.attention --if-match "$NEXT_REV" --as "$BB_THREAD_ID" --teammate "" --agent
kata meta unset "$DECISION" work.attention_msg --if-match "$LAST_REV" --as "$BB_THREAD_ID" --teammate "" --agent
```

## Handle and close

1. The creator rereads the ticket and the comment named by `decision.answer_id`. Verify direct human provenance. A forwarded agent message or delivery receipt confers no approval. Hold stale, ambiguous or conflicting answers for clarification.
2. Approval covers only the specified action and revision. The coordinator still directs workers. Implementation continues on the delivery ticket.
3. Record the outcome in the close message and close only the decision as done, with actual evidence. Closure confirms the answer was handled, including a refusal. If the ticket changed, reread it first.

```sh
kata close "$DECISION" --done -m "$OUTCOME" --reviewed "$REVIEWED_PATH" \
  --if-match "$REV" --as "$BB_THREAD_ID" --teammate "" --agent
```

A different question gets a new decision ticket linked with `--related "$DECISION"`. When a question changes before it is answered, the creator opens a new decision ticket linked with `--related` and closes the old one with an outcome naming the new ref ("superseded by <project#ref>").

## After a restart

Use only ticket state and `decision.answer_id`. Comment wording never sets state. An open ticket with an answer ID is in its creator's queue. A closed decision needs no action. If the creator is unavailable, preserve the reply on the ticket.
