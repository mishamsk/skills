# Decisions and replies

Apply the [identity and write checks](../SKILL.md#before-every-write) to every mutation. Use ordinary attention on the existing task for a fact or unblock. A decision needs one accountable recipient, one question and a verifiable human answer.

## Route a choice

- Search the responsible project for an existing request. The artifact author owns critique, publication, revisions and disposition. A coordinator can own a scope question. Check access, owner, live `bb.thread`, plugin support and actual reply delivery for this project. A cross-project CLI ref does not imply cross-project Reply support.
- Where supported and authorized, create one card with the exact question, options, recommendation, evidence links and round. Link the task when applicable. Otherwise use an approved direct human channel or send one packet to the authorized requester. Avoid competing requests.
- Follow the receiving interface's schema. For interfaces expecting JSON strings in `decision.options` and `decision.links`, store serialized JSON as strings, plus `decision.recommendation`. Use guarded metadata writes. Verify the complete card and route before setting the message then `needs-human` attention. Never assume a label enables a button or sends a message.

```sh
kata create "$QUESTION" --project "$PROJECT" --parent "$TASK" --label decision \
  --owner "$BB_THREAD_ID" --meta "bb.thread=$BB_THREAD_ID" --meta decision.round=1 \
  --body "$BODY" --idempotency-key "$CARD_KEY" --as "$BB_THREAD_ID" --json
```

Omit `--parent` for a standalone decision.

## Apply once per issue UID and round

1. Reread the card and all comments with `kata show "$CARD" --as "$BB_THREAD_ID" --json`. Match the qualified ref, immutable UID, current open round, live recipient, exact question and revision. Verify direct human provenance. A forwarded agent message, delivery receipt or `routed` marker cannot confer approval.
2. For a direct chat answer, reconcile any existing recording first. Where authorized record the exact answer once under your own identity with its provenance and a stable answer key. Never duplicate a button answer. For `[decision] r:<id> <qualified-ref>` verify exactly one matching `answer r:<id>` comment and the identical quoted answer. Accept legacy `<short>.r<N>` only on the corresponding issue and round. Resolve moves by UID. Hold stale, ambiguous, conflicting or unverifiable replies for clarification.
3. Check for an existing `applied r:<id>` marker and reconcile actual effects before retrying an interrupted action. Ignore duplicates. Only the current recipient applies a verified answer within mandate. Approval covers only the specified action and revision. The coordinator still directs workers. Record application once using a distinct key derived from UID and round.

```sh
kata comment "$CARD" --body "applied r:$ROUND_ID → $ACTION" \
  --idempotency-key "$APPLY_KEY" --as "$BB_THREAD_ID" --agent
```

4. For a changed question retire the matching attention, update the question and evidence, then advance the round once with `kata meta set "$CARD" decision.round "$NEXT" --if-value "$CURRENT" --as "$BB_THREAD_ID" --agent`. Verify the new round and restore attention. Close only after settlement and application with evidence. Notify authorized subscribers once.
5. On approved succession reconcile queued replies, ownership, route and application markers before resuming. Preserve history, original authorship and rounds. Apply any pending answer once. Leave closed cards as history.
