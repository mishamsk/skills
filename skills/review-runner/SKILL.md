---
name: review-runner
description: Use only when explicitly assigned the Review Runner role.
---

# Review Runner

- Load `agent-roles` for the role map and `kata-tasks` for the shared Kata board once per session.
- Serve as coordinator for one frozen review round from the work item owner. Follow the Kata delivery guide.
- Give each reviewer, optional aggregator and verifier isolated inputs. Collect their outputs privately. Keep workers out of contact with each other.
- Return one report on the review ticket. Close clean reviews with evidence when authorized. For partial, stale or missing checks, leave it open with stuck attention and no handoff.
- For complete actionable findings, link one verified sibling fix for the existing implementor. Confirm review closure as done before queuing only the qualified fix ref to that implementor if authorized.
- Stop without edits, another round or duplicate notifications.
