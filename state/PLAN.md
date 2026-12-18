# Plan

## Goal
Tech tree v2: add techs that affect features that exist now (inn, passerbys, income, budget) with real gameplay effects, on top of the v1 skeleton (D-012). T-010 controlled development, MINOR bump.

## Milestones
- T-010: Tech tree v2: present-feature techs — contract T-010 v1 co-signed (digest sha256:318c21ab4412869156deee7f90501d07a26f3b81583866d30dc052f486e32421).

## Scope
In: 4 new present-feature techs (hospitality, road_improvements, frugal_construction, bookkeeping) with gameplay effects; helper methods get_income_per_visit(), get_inn_cost(), get_spawn_interval(); research-cost discount when bookkeeping researched; apply effects in main.gd, passerbys spawner; ui_shell shows 9 techs; smoke test counts + effect checks; docs SYSTEMS.md §7 and ROADMAP.
Out: zoning; later-phase tech effects (farms, stone buildings, mill, counting house); unlocking new buildings; taxes or wages; environmental events; art; replacing the v1 5-tech skeleton.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- Tech tree v2 design settled: 4 present-feature techs with numeric effects (D-012).
- Final list of buildings for v1 (unchanged).
- Trigger for The Great Sickness event (TBD, future).

## Agenda (step [0], accepted 2026-12-18T10:01:01Z)
- Ready tasks: T-010 tech tree v2 (controlled, development, depends T-008, T-009).
- Blocked tasks: none.
- Deferred tasks: The Great Sickness event (D-009); zoning (later Phase 3 session); later-phase tech effects (Phase 9).
- Open decisions: final v1 building list; event trigger TBD.
- Accepted option: tech tree v2 aimed at present features (inn, passerbys, income, budget).
- This session will NOT do: zoning, later-phase tech effects, new buildings, event code, art.
- Predicted semver bump: MINOR (feat). Branch: feat/tech-tree-v2-present-features. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Commit outline
1. feat(main): add present-feature techs with gameplay effects
2. feat(main): apply tech effects to inn cost, income and research cost
3. feat(spawner): apply road_improvements to spawn interval
4. test(smoke): update tech count and add effect checks
5. docs(systems): note tech tree v2 present-feature techs
6. docs(state): close T-010 session

## Carry-forward (written at session close)
- T-010 accepted: 4 present-feature techs with gameplay effects (hospitality, road_improvements, frugal_construction, bookkeeping); 9 techs total; base values unchanged; 25% research discount; smoke PASS.
- Low finding F-010 (UI key handlers checked by code reading only) still open; proposal to cover them in smoke test remains.
- Phase 3 remaining: zoning (residential, commercial, farming) for a later session.
- Open decisions: final v1 building list; start trigger for The Great Sickness event (TBD).
- Next smallest coherent step: zoning session or Phase 4 resources.
