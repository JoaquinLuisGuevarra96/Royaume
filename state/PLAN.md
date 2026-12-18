# Plan

## Goal
Market: a market building with internal prices for ale and food, a market stock pool, caravan supply on a timer, buy and sell methods, and income on visit (T-015).

## Milestones
- T-015: Market: building, prices, caravan supply — contract T-015 v1 co-signed (digest sha256:d84942a3c6d9849f6366bbcd7295bcf80a843eba9fc133770d167873d729fe85).

## Scope
In: market building type and cost; internal buy/sell prices; market stock pool; caravan timer supply; buy/sell methods; income on visit; key M build mode; UI label; smoke tests; docs.
Out: per-building stock; player buy/sell UI; market day schedule; residents; farm; production chains; placement rules; events; build menu UI.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- None blocking.

## Agenda (step [0], accepted 2026-12-18T12:00:00Z)
- Ready tasks: T-015 market (controlled, development, depends T-014).
- Blocked tasks: none.
- Deferred tasks: housing/residents (next); farm (after); environmental events (future).
- Open decisions: final v1 building list; event trigger TBD.
- Accepted option: market first, with caravan supply.
- This session will NOT do: per-building stock, buy/sell UI, market day schedule, residents, farm, production chains, placement rules, events, build menu UI.
- Predicted semver bump: MINOR (feat). Branch: feat/market. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Commit outline
1. feat(grid): add market building type
2. feat(main): add market cost, stock, prices, caravan supply, buy/sell
3. feat(ui): market build mode and label
4. test(smoke): add market checks
5. docs(systems): describe market, prices, caravans
6. docs(state): close T-015 session

## Carry-forward (written at session close)
- T-015 accepted: market building (cost 150), fee 5 per visit, buy/sell prices, caravan supply 5/30s, key M. Smoke PASS.
- Next: housing and residents.
