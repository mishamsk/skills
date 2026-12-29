# Decisions and replies

Apply the [identity and write checks](../SKILL.md#before-every-write) to every mutation. Use ordinary attention on the existing task for a fact or unblock. Use a decision ticket for one question that needs a verifiable human answer.

## Ask

- Search the responsible project for an existing request. The artifact author owns critique, publication, revisions and the decision ticket. A coordinator can own a scope question. Check access, plugin support and reply delivery for this project. A cross-project CLI ref does not imply Reply support. Where Reply is unsupported, use an approved direct human channel. Avoid competing requests.
- The asker creates one ticket per question with the exact question, options, recommendation and evidence links. The `decision` label makes it a card. Without it Tasks shows a plain task with no options, links or Reply. The card also needs `--owner` and `bb.thread` set to your own live thread. Replies go only to the creator. Omit `--parent` if there is no delivery.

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
- Guard each write with a `$REV` reread just before that command, never reused. Add the flags chosen in the identity check.

```sh
REV=$(kata meta get "$DECISION" --json | jq -er .revision) &&
  kata meta set "$DECISION" decision.options \
    '[{"key":"A","label":"Merge now"},{"key":"B","label":"Hold for load tests"}]' --if-match "$REV" --agent
REV=$(kata meta get "$DECISION" --json | jq -er .revision) &&
  kata meta set "$DECISION" decision.recommendation A --if-match "$REV" --agent
REV=$(kata meta get "$DECISION" --json | jq -er .revision) &&
  kata meta set "$DECISION" decision.links \
    '[{"label":"PR 42","kind":"url","href":"https://github.com/example/app/pull/42"},{"label":"Test report","kind":"thread-storage","threadId":"thr_abc123","path":"reports/tests.md"},{"label":"Design doc","kind":"file","path":"/srv/app/docs/design.md"}]' \
    --if-match "$REV" --agent
```

- Verify the complete ticket and route. The asker checks that the label, owner and `bb.thread` are set, options and any links fit the schema above and the recommendation is an option key (only `true` passes, `false` or an error fails), and that the Tasks card shows its buttons and links with no "Could not read" warning.

```sh
kata show "$DECISION" --json | jq -e '
  def text($max): type == "string" and length <= $max;
  def thread: test("^thr_[A-Za-z0-9]+$");
  def no_dots: test("(^|/)\\.\\.(/|$)") | not;
  def link_ok: (.label | text(300)) and
    if .kind == "url" then .href | test("^https?://\\S+$"; "i")
    elif .kind == "thread" then .threadId | thread
    elif .kind == "thread-storage" then (.threadId | thread) and (.path | test("^[^/\\\\\\s][^\\\\]*$") and no_dots)
    elif .kind == "file" then .path | startswith("/") and no_dots
    else false end;
  .issue | any(.labels[]; . == "decision") and (.owner | thread) and (.metadata | (."bb.thread" | thread)
    and (."decision.recommendation" as $r | ."decision.options" | fromjson | type == "array" and length <= 26 and any(.key == $r)
      and all((.key | text(40) and test("\\S")) and (.label | text(500))))
    and (."decision.links" // "" | if test("\\S") then fromjson else [] end
      | type == "array" and length <= 50 and all(link_ok)))'
```

- Then set `work.attention_msg` before `work.attention=needs-human`.

```sh
REV=$(kata meta get "$DECISION" --json | jq -er .revision) &&
  kata meta set "$DECISION" work.attention_msg "$REQUEST" --if-match "$REV" --agent
REV=$(kata meta get "$DECISION" --json | jq -er .revision) &&
  kata meta set "$DECISION" work.attention needs-human --if-match "$REV" --agent
```

## Record the answer

Tasks saves the reply and its annotations as a comment, stores its `uid` in `decision.answer_id`, clears the human flag and notifies only the creator. The decision stays open. Never repost a saved reply.

For a direct chat reply, only when authorized and `decision.answer_id` is unset, the creator records the exact human words as a comment marked with their source. Verify the saved comment. Store its `uid`, then clear `work.attention` and `work.attention_msg`. Before each write refresh the revision, then confirm the request still matches. Hold on conflict.

```sh
kata comment "$DECISION" --body "$SOURCE_AND_REPLY" --idempotency-key "answer-$DECISION_UID" --json
REV=$(kata meta get "$DECISION" --json | jq -er .revision)
kata meta set "$DECISION" decision.answer_id "$COMMENT_UID" --if-match "$REV" --agent
REV=$(kata meta get "$DECISION" --json | jq -er .revision)
kata meta unset "$DECISION" work.attention --if-match "$REV" --agent
REV=$(kata meta get "$DECISION" --json | jq -er .revision)
kata meta unset "$DECISION" work.attention_msg --if-match "$REV" --agent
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
