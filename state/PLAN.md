# Plan

## Goal
Resources in inns (Phase 4 slice): define ale and food (bread) that an inn consumes, and a stock bonus that raises income per visit; add restocking that costs money (T-012).

## Milestones
- T-012: Resources in inns: goods and income — contract T-012 v1 co-signed (digest sha256:bd7538ff65514c639b09b33bac5b67210d7c312dd118486bbe3f4ee0fe5dacd2).

## Scope
In: ale and food stock fields; restock_inn method; on_passerby_visited grants bonus when both stocks > 0; save/load of stock; UI shows stock; smoke test goods checks.
Out: per-inn stock; production chains; caravans/trade; residents; taverns; needs/wants; events.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- None blocking.

## Agenda (step [0], accepted 2026-12-18T10:45:00Z)
- Ready tasks: T-012 resources in inns (controlled, development, depends T-011).
- Blocked tasks: none.
- Deferred tasks: taverns (next); needs/wants (next); environmental events (future).
- Open decisions: final v1 building list; event trigger TBD.
- Accepted option: resources in inns first.
- This session will NOT do: per-inn stock, production chains, trade, residents, taverns, needs/wants, events.
- Predicted semver bump: MINOR (feat). Branch: feat/inn-resources. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Commit outline
1. feat(main): add inn goods stock and restocking
2. feat(main): apply stock bonus to income
3. feat(ui): show inn stock
4. test(smoke): add goods checks
5. docs(state): close T-012 session

## Carry-forward (written at session close)
- T-012 accepted: inn ale and food stock; restock costs 20 and adds 5 each; stocked visit +5 bonus; stock saved. Smoke PASS.
- Next: taverns (with resources, tech, existing features), then needs/wants for inn and tavern consumers.
