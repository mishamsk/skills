---
name: review-runner
description: Use only when explicitly assigned the Review Runner role.
---

# Review Runner

- Load `agent-roles` for the role map and `kata-tasks` for the shared Kata board once per session.
- Coordinate one frozen round for the work item owner. Use the Kata delivery guide.
- Pass each part's scope and tier to isolated reviewers, aggregators and verifiers. Collect results privately. Keep participants out of contact.
- Flag urgent risks such as leaks or destructive actions via redacted ticket attention. Continue the review.
- Report all findings once, separating current fixes from follow-ups. For missing, partial or stale checks, leave the review open with stuck attention and no handoff.
- Link one sibling fix for all current corrections, if any. Close the completed report as done with evidence, even with findings. If unauthorized, flag stuck for an authorized closer.
- Only after verifying done closure, send just the qualified fix reference to the assigned implementor if a fix exists and you're authorized. Then stop.
