# Plan

## Goal
Phase 2 Core Loop (First Playable): Starting Inn loop, executed feature by feature. Passerbys (T-002) accepted. This session: inn placement (T-003). Then income (T-004). (AGENDA_ACCEPTED, Option A. Game name settled as Royaume, D-003.)

## Milestones
- M1: Passerbys travel the road (T-002) — accepted
- M2: Inn placement (T-003) — this session
- M3: Income from passerbys visiting the inn (T-004)
- M4: Phase 2 exit check: place first building, attract passerbys, earn income

## Scope
In: inn placement on the grid (tracked, drawn distinctly). (later) income, cost, build menu.
Out: markets, farms, passerby depth, art pass, politics, seasons, external economy, sound, income, cost.
Deferred: final v1 building list; post-Black Death scenario.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- Final list of buildings for v1.
- Whether to include the post-Black Death event.

## Tasks this session
- T-003 Inn placement (ready, controlled, development) — contracted this session.
- T-004 Income from passerbys (blocked on T-003) — contract later.

## G6 preview — T-003 Inn placement
Objective: A player can place an inn building on a grid cell; the inn is tracked and drawn distinctly.
Files touched: game/scripts/grid_map.gd (add buildings dict and place_building), game/scripts/main.gd (add build interaction for inn), game/tests/smoke.gd (add inn checks).
What it does NOT do: no income, no cost, no build menu, no save/load of buildings, no pause integration, no art.
How it is checked: smoke test prints SMOKE PASS and exits 0; place_building returns true and tracks the inn; placing on an occupied cell returns false.

## Verification (mechanical)
- Import: `godot --headless --path game --import` exits 0, no ERROR.
- Smoke: `godot --headless --path game --script res://tests/smoke.gd` prints "SMOKE PASS" and exits 0.
- Scene run: `timeout 8 godot --headless --path game res://scenes/main.tscn` shows no ERROR (exit 124 acceptable).

## Carry-forward (written at session close)
- T-003 accepted. Inn placement on grid, tracked and drawn distinctly. Smoke test passes.
- T-004 (income) remains blocked; contract next session.
- Low findings F-003 (loose verify substring) and F-004 (no cost) noted; not blocking.
