# Plan

## Goal
Phase 2 Core Loop (First Playable): Starting Inn loop, executed feature by feature. Passerbys (T-002) and inn placement (T-003) accepted. This session: income from passerbys visiting the inn (T-004). (AGENDA_ACCEPTED, Option A. Game name Royaume, D-003.)

## Milestones
- M1: Passerbys travel the road (T-002) — accepted
- M2: Inn placement (T-003) — accepted
- M3: Income from passerbys visiting the inn (T-004) — accepted
- M4: Phase 2 exit check: place first building, attract passerbys, earn income

## Scope
In: income when a passerby visits an inn (money increases by a fixed amount). (later) cost, build menu, economy.
Out: markets, farms, passerby depth, art pass, politics, seasons, external economy, sound, cost, build menu.
Deferred: final v1 building list; post-Black Death scenario.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- Final list of buildings for v1.
- Whether to include the post-Black Death event.

## Tasks this session
- T-004 Income from passerbys (ready, controlled, development) — contracted this session.

## G6 preview — T-004 Income from passerbys
Objective: When a passerby visits an inn, the player's money increases.
Files touched: game/scripts/passerby.gd (add visited_inn signal and inn detection), game/scripts/passerby_spawner.gd (connect signal to main), game/scripts/main.gd (add on_passerby_visited handler), game/scripts/grid_map.gd (add is_inn_at), game/tests/smoke.gd (add income checks).
What it does NOT do: no cost, no build menu, no save/load, no pause integration, no art, no economy.
How it is checked: smoke test prints SMOKE PASS and exits 0; placing a passerby on an inn cell increases money by the fixed amount.

## Verification (mechanical)
- Import: `godot --headless --path game --import` exits 0, no ERROR.
- Smoke: `godot --headless --path game --script res://tests/smoke.gd` prints "SMOKE PASS" and exits 0.
- Scene run: `timeout 8 godot --headless --path game res://scenes/main.tscn` shows no ERROR (exit 124 acceptable).

## Carry-forward (written at session close)
- Phase 2 complete. T-001..T-004 accepted. Phase 2 exit check met: place inn, attract passerbys, earn income.
- Open tasks: none in scope. Phase 3 (Macro Management v1) not yet decomposed; blocker: needs a new session agenda.
- Open decisions: final v1 building list; post-Black Death scenario.
- Open proposals (TODO.md): omni-directional NPC movement; developer features (debug/dashboard/god mode).
- Resolved: F-001 (AC verify commands tightened to grep -w, contracts v2, D-004). Open low findings: F-002 (pause gating), F-004 (inn cost), F-005, F-006.
- Next smallest coherent step: open a new session and draft the agenda for Phase 3, or adopt a proposal.
