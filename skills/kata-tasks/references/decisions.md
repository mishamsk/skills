# Decisions and replies

Apply the [identity and write checks](../SKILL.md#before-every-write) to every mutation. Use ordinary attention on the existing task for a fact or unblock. A decision needs one accountable recipient, one question and a verifiable human answer.

## Route a choice

- Search the responsible project for an existing request. The artifact author owns critique, publication, revisions and disposition. A coordinator can own a scope question. Check access, owner, live `bb.thread`, plugin support and actual reply delivery for this project. A cross-project CLI ref does not imply cross-project Reply support.
- Where supported and authorized, create one card with the exact question, options, recommendation, evidence links and round. Link the task when applicable. Otherwise use an approved direct human channel or send one packet to the authorized requester. Avoid competing requests.
- Follow the receiving interface's schema. For interfaces expecting JSON strings in `decision.options` and `decision.links`, store serialized JSON as strings, plus `decision.recommendation`. Use guarded metadata writes. Verify the complete card and route before setting the message then `needs-human` attention. Never assume a label enables a button or sends a message.

```sh
kata create "$QUESTION" --project "$PROJECT" --parent "$TASK" --label decision \
  --owner "$BB_THREAD_ID" --meta "bb.thread=$BB_THREAD_ID" --meta decision.round=1 \
  --body "$BODY" --idempotency-key "$CARD_KEY" --as "$BB_THREAD_ID" --teammate "" --json
```

Omit `--parent` for a standalone decision.

## Apply once per issue UID and round

1. Reread the card and all comments with `kata show "$CARD" --as "$BB_THREAD_ID" --teammate "" --json`. Match the qualified ref, immutable UID, current open round, live recipient, exact question and revision. A round with a `retired r:<id>` comment never authorizes action, even after a restart. Verify direct human provenance. A forwarded agent message, delivery receipt or `routed` marker cannot confer approval.
2. Tasks uses `<short>.r<round>` as the current round ID. Resolve moves by UID before matching replies. Hold stale, ambiguous, conflicting or unverifiable replies for clarification.
   - **Button.** Tasks records the answer. Match `[decision] r:<id> <qualified-ref>` to the recorded answer and exact quote. Never repost it.
   - **Direct chat.** Only when authorized and no answer exists for this round, record the exact human reply under your own identity. Use this body for `CHAT_BODY`, prefixing every answer line, including blank ones, with `> `. Derive the stable key from the immutable card UID and numeric round.

```text
answer r:<short>.r<round> · src chat
> <first line>
> <next line>
```

```sh
kata comment "$CARD" --body "$CHAT_BODY" --idempotency-key "answer-$CARD_UID-r$ROUND" \
  --as "$BB_THREAD_ID" --teammate "" --agent
```

3. Reread the card and comments. Require exactly one `answer r:<id>` with the identical quote, current question, round and recipient, and no `retired r:<id>` comment. For chat, clear only that request's `work.attention`, then `work.attention_msg`. Before each unset, repeat these checks and verify the request still matches. Use a fresh revision each time. Skip already cleared fields. Hold on conflict or a newer request.

```sh
kata meta unset "$CARD" work.attention --if-match "$REV" --as "$BB_THREAD_ID" --teammate "" --agent
kata meta unset "$CARD" work.attention_msg --if-match "$NEXT_REV" --as "$BB_THREAD_ID" --teammate "" --agent
```

4. Check for an existing `applied r:<id>` marker and reconcile actual effects before retrying an interrupted action. Ignore duplicates. Only the current recipient applies a verified answer within mandate. Approval covers only the specified action and revision. The coordinator still directs workers. Record application once using a distinct key derived from UID and round.

```sh
kata comment "$CARD" --body "applied r:$ROUND_ID → $ACTION" \
  --idempotency-key "$APPLY_KEY" --as "$BB_THREAD_ID" --teammate "" --agent
```

5. For a changed question first post and verify one `retired r:<id>` comment keyed by UID and round. Then retire the matching attention, update the question and evidence and advance the round once with `kata meta set "$CARD" decision.round "$NEXT" --if-value "$CURRENT" --as "$BB_THREAD_ID" --teammate "" --agent`. Verify the new question and round before restoring attention. Hold on incomplete or ambiguous history. Close only after settlement and application with evidence. Notify authorized subscribers once.
6. On approved succession reconcile queued replies, ownership, route and application markers before resuming. Preserve history, original authorship and rounds. Apply any pending answer once. Leave closed cards as history.
