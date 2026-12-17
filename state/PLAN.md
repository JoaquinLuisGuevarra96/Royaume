# Plan

## Goal
Fix the open low findings from Phase 2 (F-002, F-004, F-005, F-006) and write the open proposals into the future plan. (AGENDA_ACCEPTED by Director instruction in chat.)

## Milestones
- T-005: Fix Phase 2 low findings — accepted
- T-006: Put NPC movement and developer tools in the future plan — accepted

## Scope
In: pause gates for passerby movement and spawning; inn cost gate and deduction; single visited_inn emit per passerby; T-004 AC-3 verify tightened (contract v3); roadmap and systems entries for 8-directional or omni-directional NPC movement and developer tools (debug mode, dashboard, god mode).
Out: build menu, new buildings, tech tree, save/load of buildings, art, Phase 3 implementation.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- Final list of buildings for v1.
- Whether to include the post-Black Death event.

## G6 preview — T-005 Fix Phase 2 low findings
Objective: Fix findings F-002, F-004, F-005, F-006.
Files touched: game/scripts/passerby.gd (pause gate, single visited_inn emit), game/scripts/passerby_spawner.gd (pause gate, pass TimeSystem to passerbys), game/scripts/main.gd (INN_COST 50 and try_place_building), game/tests/smoke.gd (pause, cost, single-trigger checks).
What it does NOT do: no build menu, no new buildings, no tech tree, no art.
How it is checked: grep -w checks for each behavior and headless smoke test prints SMOKE PASS and exits 0.

## Verification (mechanical)
- Smoke: `godot --headless --path game --script res://tests/smoke.gd` prints "SMOKE PASS" and exits 0.
- Behavior greps: paused in passerby.gd and passerby_spawner.gd; func try_place_building in main.gd; _visited in passerby.gd; func on_passerby_visited in main.gd.

## Carry-forward (written at session close)
- Phase 2 low findings F-002, F-004, F-005, F-006 fixed and accepted (T-005). T-004 contract amended to v3 (v2 archived).
- Proposals written into the future plan: 8-directional or omni-directional NPC movement (ROADMAP Phase 6, SYSTEMS.md §5); developer tools debug mode, dashboard, god mode (ROADMAP Phase 12, SYSTEMS.md §12).
- Open tasks: none active. Next is Phase 3 (Macro Management v1).
- Open decisions: final v1 building list; post-Black Death scenario.
- Open low findings: none.
- Next smallest coherent step: open the Phase 3 session and accept its agenda.
