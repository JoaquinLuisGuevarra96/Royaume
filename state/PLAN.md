# Plan

## Goal
Phase 2 Core Loop (First Playable): Starting Inn loop, executed feature by feature, starting with passerbys (T-002), then inn placement (T-003), then income (T-004). (AGENDA_ACCEPTED, Option A. Game name still deferred, non-blocking.)

## Milestones
- M1: Passerbys travel the road (T-002) — this session's first feature
- M2: Inn placement (T-003)
- M3: Income from passerbys visiting the inn (T-004)
- M4: Phase 2 exit check: place first building, attract passerbys, earn income

## Scope
In: passerby entities moving along the road; (later) inn placement; (later) income.
Out: markets, farms, passerby depth, art pass, politics, seasons, external economy, sound.
Deferred: exact game name; final v1 building list; post-Black Death scenario.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- Exact name of the game (codename "royaume"). (non-blocking, deferred)
- Final list of buildings for v1.
- Whether to include the post-Black Death event.

## Tasks this session
- T-002 Passerbys travel the road (ready, controlled, development) — contracted this session.
- T-003 Inn placement (blocked on T-002) — contract later.
- T-004 Income from passerbys (blocked on T-002, T-003) — contract later.

## G6 preview — T-002 Passerbys travel the road
Objective: A passerby entity spawns and travels along the road path in the game world.
Files touched: game/scripts/passerby.gd (new), game/scripts/passerby_spawner.gd (new), game/scenes/main.tscn (add spawner node), game/tests/smoke.gd (add passerby checks).
What it does NOT do: no inn, no income, no build menu, no pause integration, no save/load of passerbys, no art.
How it is checked: smoke test prints SMOKE PASS and exits 0; a passerby's position changes after _process runs; the spawner creates a passerby.

## Verification (mechanical)
- Import: `godot --headless --path game --import` exits 0, no ERROR.
- Smoke: `godot --headless --path game --script res://tests/smoke.gd` prints "SMOKE PASS" and exits 0.
- Scene run: `timeout 8 godot --headless --path game res://scenes/main.tscn` shows no ERROR (exit 124 acceptable).

## Carry-forward (written at session close)
- T-002 accepted. Passerbys spawn and travel the road. Smoke test passes.
- T-003 (inn placement) and T-004 (income) remain blocked; contract next session.
- Low findings F-001 (loose verify substring) and F-002 (no pause gating) noted; not blocking.
