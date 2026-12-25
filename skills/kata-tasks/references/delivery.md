# Delivery records

Apply the [identity and write checks](../SKILL.md#before-every-write) to every mutation. Use qualified refs. Follow the project's review and closure policy. Custom labels and metadata below are conventions requiring agreement between participants. They do not dispatch work.

## Record a new PR

At opening, the one authorized recorder uses the implementation issue in its own project. Report the ref, URL and result. If the ref is missing, report the URL and gap without writing. Never use the initiative or backfill old PRs.

1. For GitHub use only `https://github.com/<owner>/<repo>/pull/<n>`. Use other hosts' approved conventions where applicable. Read `kata meta get "$REF" --as "$BB_THREAD_ID" --teammate "" --json`. Require readable metadata and revision. Validate both keys when present, a URL string in `work.pr_url` and an array of URL strings in `pr.urls`. On malformed data hold and report.
2. Skip a URL already in either key. If the primary key is absent, set it. Otherwise append to the existing array (default empty), preserving every URL. Encode the updated array as JSON. Choose only the applicable command.
3. On revision conflict reread both keys, deduplicate and recompute, with at most three retries. Verify the result. Leave both keys intact on merge or abandonment.

```sh
kata meta set "$REF" work.pr_url "$URL" --if-match "$REV" --as "$BB_THREAD_ID" --teammate "" --agent
kata meta set "$REF" pr.urls "$URLS_JSON" --json-value --if-match "$REV" --as "$BB_THREAD_ID" --teammate "" --agent
```

## Review and fix

On create exit 5, read the matches, including earlier rounds. Reuse the ticket for the same key and work. Only if all matches are distinct rounds or fixes and no duplicate exists, retry a look-alike refusal with `--force-new` and the original idempotency key. Never force an idempotency mismatch.

1. **Work item owner.** Freeze the full SHA or exact artifact version. Search open and closed tickets by a stable key from delivery UID and round number. Include the key in the title so it stays searchable. Verify any match, including the revision. Create only if absent. Record the implementor's provider, requested reviews, required checks, scope and tier per part, and prior follow-ups in the round body. In mixed changes recheck each affected part at its tier. Record the fresh runner on the delivery and verify assignment and route before review.

```sh
kata create "$ROUND_KEY" --project "$PROJECT" --parent "$DELIVERY" --label review-round \
  --meta "review.head=$HEAD" --meta "review.writer=$WRITER" --meta "review.manager=$BB_THREAD_ID" \
  --body "$SCOPE" --idempotency-key "$ROUND_KEY" --as "$BB_THREAD_ID" --teammate "" --json
```

2. **Review runner.** Confirm ownership or claim the authorized unowned round and set your route. Keep isolated workers off the board. Recheck the frozen revision. Only confirmed unavailability of an optional provider counts as a skip. Mark the round partial if no review completed, required coverage is missing, scope is unsupported, a check failed or any result is uncertain, incomplete or stale. Report redacted findings and gaps even then. Leave partial rounds open with stuck attention and no fix or handoff.
3. **Fix ticket.** An incomplete report never creates a fix. A complete report may have findings. Separate those needing correction in this delivery from follow-ups. If none need correction, skip the ticket. Otherwise search by a stable key derived from the review UID. Reuse or create one linked sibling fix for all findings needing correction and list follow-ups separately. Verify the parent, linked round, revision, existing implementor and route.

```sh
kata create "$FIX_KEY" --project "$PROJECT" --parent "$DELIVERY" --related "$ROUND" \
  --label review-fix --owner "$WRITER" --meta "bb.thread=$WRITER" \
  --meta "review.round=$ROUND" --meta "review.head=$HEAD" --body "$FINDINGS" \
  --idempotency-key "$FIX_KEY" --as "$BB_THREAD_ID" --teammate "" --json
```

4. **Publish once.** Record full revision, verdict, tiers, review scope, findings, follow-ups, evidence, coverage gaps and optional qualified fix ref. Redact sensitive values. Reread and verify the report, then use the new issue revision for closure. Only where independent child closure is adopted, close the completed review with real evidence and any required confirmation. On incomplete or unauthorized closure, preserve evidence and set stuck attention for the authorized closer.

```sh
kata meta set "$ROUND" review.result "$RESULT_JSON" --json-value --if-match "$REV" --as "$BB_THREAD_ID" --teammate "" --agent
kata close "$ROUND" --done -m "$SUMMARY" --reviewed "$REVIEWED_PATH" \
  --if-match "$UPDATED_REV" --idempotency-key "$CLOSE_KEY" --as "$BB_THREAD_ID" --teammate "" --agent
kata show "$ROUND" --as "$BB_THREAD_ID" --teammate "" --json
```

5. **Handoff.** Only after verifying successful done closure and the exact linked fix, the authorized runner sends just its qualified ref via `bb thread tell "$WRITER" "$FIX" --mode queue --json`. Withhold the handoff on partial results or when no fix exists. The work item owner does not routinely relay.
6. **Implementor.** Verify sender, active assignment, both tickets, common delivery, exact completed verdict and unchanged full head before editing. Ignore work underway or done. Hold on uncertainty. Test all authorized fixes. Leave unresolved or disputed items open with specifics. Where permitted close only the fully resolved fix with the tested revision and checks. Report once to the work item owner and wait. If a partial fix moves the head, the old handoff authorizes no further edits. The work item owner preserves its evidence and reconciles remaining disputed findings against the tested revision, with fresh review or authorization where still required. Never replay an old handoff onto a different head.

## One progress check per round

The work item owner chooses **one** before yielding. A live wait works only during a running turn.

```sh
kata wait "$ROUND" --until attention --timeout 5m --as "$BB_THREAD_ID" --teammate "" --json
```

Alternatively schedule one authorized check for the owner's own thread and verify the queue.

```sh
bb thread tell "$BB_THREAD_ID" "Check $ROUND at $HEAD" --send-at "$ISO_TIME" --mode queue --json
bb thread queue list "$BB_THREAD_ID" --json
```

- Reread the issue on return. Inspect `results[].reason` for live waits. On attention, inspect the blocker. Clear only the matching resolved request when authorized, with a fresh revision guard. If attention remains set, schedule one bounded check instead of waiting on the same flag. Closure, even before the wait began, requires verifying `issue.closed_reason` is `done`, the verdict, revision and evidence. Stop waiting on a closed review. Follow any open fix via the writer's report and one deadline check for silence. Ignore obsolete timers.
- Exit 8 means timeout. Inspect pending refs, progress, current head and any interrupted handoff. Renew one check within the deadline or flag the stalled task once at expiry. For several dependencies use `--all --until closed` to join or `--any --until attention` for the first signal. Check errors and abandoned refs separately.
- Comments and ordinary metadata cannot release an attention wait. `--until reply` watches inbox changes after its initial read. Neither inbox notifications nor a live wait can start an idle bb turn. Thread status and external PR events cannot establish a verdict.
- Inspect both tickets, assignment, revision, queue and delivery history before any resend. Leave accepted or queued sends alone. Only the authorized work item owner may resend the same ref once after confirmed non-delivery if the runner cannot finish. On uncertainty or expiry hold edits and report once. Never add a writer on timeout.

## Delivery closure

For PR work keep the delivery open through merge. Before closing, verify every reported PR in the metadata. Return missing records to the designated writer and recheck. The authorized closer cites each merged URL with a separate `--pr "$URL"`, the resulting commit and verification evidence. Check publication. Without a PR close on work item owner acceptance with exact artifact and verification evidence. Child closures confer no merge or delivery approval.
