# Plan

## Goal
Taverns: a tavern building that draws passerbys and grants income, consumes ale and food stock for a bonus, and a tech that boosts tavern income; integrate with existing resources, tech tree and UI (T-013).

## Milestones
- T-013: Taverns: building, resources, tech tree — contract T-013 v1 co-signed (digest sha256:20584c8fd0994044b512fd114a47bc28fe8ab50d9414e9bab8cd46131c040e6b).

## Scope
In: tavern building type and cost; passerbys visit taverns; tavern income + stock bonus; tavern_keeping tech; key V build mode; UI label; smoke tests.
Out: production chains; per-building stock; placement rules by zone; needs/wants; residents; events.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- None blocking.

## Agenda (step [0], accepted 2026-12-18T11:00:00Z)
- Ready tasks: T-013 taverns (controlled, development, depends T-012).
- Blocked tasks: none.
- Deferred tasks: needs/wants (next); environmental events (future).
- Open decisions: final v1 building list; event trigger TBD.
- Accepted option: taverns first.
- This session will NOT do: production chains, per-building stock, placement rules, needs/wants, residents, events.
- Predicted semver bump: MINOR (feat). Branch: feat/taverns. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Commit outline
1. feat(grid): add tavern building type
2. feat(main): add tavern placement, income and stock bonus
3. feat(passerby): visit taverns
4. feat(main): add tavern_keeping tech
5. feat(ui): tavern build mode and stock
6. test(smoke): add tavern checks
7. docs(state): close T-013 session

## Carry-forward (written at session close)
- T-013 accepted: tavern building (cost 100), income 20 + stock bonus 10, tavern_keeping tech +5, passerbys visit taverns, key V. Smoke PASS.
- Next: needs and wants for inn and tavern consumers.
