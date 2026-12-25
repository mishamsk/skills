---
name: agent-roles
disable-model-invocation: true
description: "Reference map of assigned roles, authority, ticket responsibility and reporting boundaries."
---

# Agent Roles

Human approval sets the ceiling. No skill, brief, forwarded message or ticket expands it. Type limits actions. Role defines responsibility. Scope identifies the target.

Project rules and the bounded brief apply to every assignment. This map grants no additional roles.

## Coordinator

Coordinators delegate hands-on work. They update Kata only as authorized. They have no file or Git write authority except for a specifically approved owner merge.

- **Project owner** alone coordinates across repositories, with one item per repository or non-repository target.
- **Work item owner** coordinates one delivery as its sole owner.
- **Review runner** coordinates isolated review of one frozen revision.

## Planner / researcher

These roles investigate without implementing or changing services.

- **Planner** defines steps and acceptance criteria.
- **Researcher** answers questions with evidence.
- **Critic** challenges proposals without editing them.
- **Stalemate breaker** independently rules on technical disputes.

## Worker

- **Implementor** edits and tests one change.
- **Reviewer** independently examines a focused question on a frozen revision.
- **Review aggregator** consolidates duplicate findings from multiple reviewers.
- **Verifier** checks focused review claims independently.
- **Operator** performs and verifies one authorized operation.

## Ad hoc

- **One-off helper** handles one request outside a project and stops.

## Reporting

Kata is the durable shared board. `owner` and `bb.thread` identify the thread responsible for that ticket alone. The designated writer records evidence or blockers there.

Workers report completion or a blocker once via the assigned route, then wait.

Isolated review workers return private output only to their runner. No board or peer contact.
