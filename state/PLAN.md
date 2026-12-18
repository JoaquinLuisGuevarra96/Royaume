# Plan

## Goal
Zoning: paint tiles as residential, commercial or farming; store and save zones; show them on the map (T-011). Data and display only in v1; no gameplay effects yet.

## Milestones
- T-011: Zoning: residential, commercial, farming — contract T-011 v1 co-signed (digest sha256:126a4405878a1e248e922f35fc786439485663fcbac8cd84fc8180fcd51870de).

## Scope
In: zone storage in grid_map; set_zone/get_zone/get_zones; painting modes in main.gd; save/load of zones; zone display in ui and on grid; smoke test zone checks.
Out: zone effects on income/buildings/passerbys; placement rules by zone; residents/housing; farms/farming gameplay; events; art.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- None blocking.

## Agenda (step [0], accepted 2026-12-18T10:20:00Z)
- Ready tasks: T-011 zoning (controlled, development, depends T-010).
- Blocked tasks: none.
- Deferred tasks: resources in inns (next session); taverns + resources/tech (next); needs/wants for inn and tavern consumers (next); environmental events (future).
- Open decisions: final v1 building list; event trigger TBD.
- Accepted option: zoning first, then resources in inns, then taverns, then needs/wants.
- This session will NOT do: zone effects, placement rules, residents, farms, events, art.
- Predicted semver bump: MINOR (feat). Branch: feat/zoning. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Commit outline
1. feat(grid): add zone storage and painting
2. feat(main): add zone painting modes and save/load
3. feat(ui): show current zone tool and zone colors
4. test(smoke): add zone checks
5. docs(state): close T-011 session

## Carry-forward (written at session close)
- T-011 accepted: zoning paints residential/commercial/farming tiles; stored and saved; display only. Smoke PASS.
- Phase 3 complete (town stats, budget, tech tree v1 sketch, tech tree v2, zoning).
- Next: resources in inns (Phase 4 slice), then taverns, then needs/wants.
