# Plan

## Goal
Phase 1 Foundation: 2.5D camera (pan, zoom), grid map, tile placement, basic UI shell, save/load skeleton, time system with pause/speed, day/night light. (AGENDA_ACCEPTED, Option A.)

## Milestones
- M1: camera + grid map + tile placement
- M2: UI shell + time system + day/night
- M3: save/load skeleton
- M4: headless smoke test (game/tests/smoke.gd) passes
- M5: headless import and scene-run verification

## Scope
In: camera pan/zoom, grid map, tile placement, UI shell (top bar + panels), save/load skeleton, time system (pause, 1x/2x/4x, day/night light).
Out: Phase 2 content (inn, passerbys, income), art pass, politics, seasons, external economy, sound.
Deferred: none.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- Exact name of the game (codename "royaume").
- Final list of buildings for v1.
- Whether to include the post-Black Death event.

## Verification (mechanical)
- Import: `godot --headless --path game --import` exits 0, no ERROR.
- Smoke: `godot --headless --path game --script res://tests/smoke.gd` prints "SMOKE PASS" and exits 0.
- Scene run: `timeout 8 godot --headless --path game res://scenes/main.tscn` shows no ERROR (exit 124 acceptable).

## Carry-forward (written at session close)
- T-001 accepted. Phase 1 Foundation complete (camera, grid, time, UI, save/load). Smoke test passes.
- Next: Phase 2 (inn, passerbys, income) in a new session.
