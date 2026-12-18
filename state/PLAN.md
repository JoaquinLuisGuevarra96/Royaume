# Plan

## Goal
Farm building (supply): farm placement, cost, aggregate farm stock produced on a timer, key G build mode, save/load, UI label and docs (T-017).

## Milestones
- T-016: Housing and residents — contract T-016 v1 co-signed (digest sha256:b0432d0871e8fc1c6dde0946c5ce53a3c72735e4f3e4272a51d5a436ba6f757b).

## Scope
In: housing building type and cost; resident_count from housing; employed/unemployed counts; consumption timer draining stock; happiness adjustment; rent income from employed residents; key H build mode; UI label; smoke tests; docs.
Out: per-resident tracking; demographics/alignment/values; jobs beyond count; farm/production chains; placement rules; events; build menu UI.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- None blocking.

## Agenda (step [0], accepted 2026-12-18T12:30:00Z)
- Ready tasks: T-016 housing and residents (controlled, development, depends T-015).
- Blocked tasks: none.
- Deferred tasks: farm (next); environmental events (future).
- Open decisions: final v1 building list; event trigger TBD.
- Accepted option: housing and residents with consumption pressure.
- This session will NOT do: per-resident tracking, demographics, alignment, values, farm, production chains, placement rules, events, build menu UI.
- Predicted semver bump: MINOR (feat). Branch: feat/housing. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Commit outline
1. feat(grid): add housing building type
2. feat(main): add housing cost, residents, employment, consumption
3. feat(ui): housing build mode and label
4. test(smoke): add housing checks
5. docs(systems): describe housing and residents
6. docs(state): close T-016 session

## Carry-forward (written at session close)
- T-016 accepted: housing (cost 80), 4 residents per house, employment, consumption, rent. Smoke PASS.
- Next: farm (supply) and per-building stock.

## Carry-forward (written at session close)
- T-017 accepted: farm building (cost 70), aggregate farm_stock produced every 60s (5 per farm), key G, save/load, UI label, smoke PASS.
- Roles directory filled (8 role hat files).
- Next: per-building stock refactor or next slice (events/production chains).
