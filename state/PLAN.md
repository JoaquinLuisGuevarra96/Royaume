# Plan

## Goal
Needs and wants for inn and tavern consumers: a visit grants a bonus based on available ale and food stock, and adjusts town happiness (T-014). Also add a build-menu concept to future plans.

## Milestones
- T-014: Needs and wants for inn and tavern consumers — contract T-014 v1 co-signed (digest sha256:9d4464000310845c030a55280c7d2535edcb71917c46b7209718591f6a640e85).

## Scope
In: bonus tiers based on stock; happiness adjustment on visit; docs on needs/wants; build-menu concept in future plans.
Out: per-consumer tracking; resident needs/wants; production chains; placement rules; events; build menu UI.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- None blocking.

## Agenda (step [0], accepted 2026-12-18T11:20:00Z)
- Ready tasks: T-014 needs and wants (controlled, development, depends T-013).
- Blocked tasks: none.
- Deferred tasks: environmental events (future); build menu UI (future).
- Open decisions: final v1 building list; event trigger TBD.
- Accepted option: needs and wants for inn and tavern consumers.
- This session will NOT do: per-consumer tracking, resident needs, production chains, placement rules, events, build menu UI.
- Predicted semver bump: MINOR (feat). Branch: feat/needs-wants. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Commit outline
1. feat(main): adjust visit bonus and happiness by stock
2. docs(systems): describe needs and wants for inn and tavern consumers
3. docs(roadmap): add build menu concept to future plans
4. test(smoke): add needs/wants checks
5. docs(state): close T-014 session

## Carry-forward (written at session close)
- T-014 accepted: partial bonus +2/+4 when one stock; base only when none; happiness +1/-1. Smoke PASS.
- Build menu concept added to future plans (TODO.md proposals).
