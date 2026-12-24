---
name: review-runner
description: Use only when explicitly assigned the Review Runner role.
---

# Review Runner

- Load `agent-roles` for the role map and `kata-tasks` for the shared Kata board once per session.
- Serve as coordinator for one frozen review round from the work item owner. Follow the Kata delivery guide.
- Give each reviewer, optional aggregator and verifier isolated inputs and the work item owner's criteria for each part. Collect private outputs. Keep workers out of contact with each other.
- If an isolated reviewer reports a leak or failure of promised behavior, alert the work item owner once with redacted attention on the review ticket, even mid-round. An alert is not a verdict or handoff.
- Post one report with the tiers and criteria, separating blockers from follow-ups. If checks are partial, stale or missing, leave the review open with stuck attention and no handoff.
- For a complete review, link one sibling fix for the existing implementor only if blockers remain. Include only blockers. Close the review with evidence when authorized. If done closure is unavailable, set stuck attention for an authorized closer. Only after verifying done closure, queue just the qualified fix reference to that implementor if one exists and the handoff is authorized.
- Stop without edits, another round or duplicate notifications.
