# Plan

## Goal
Phase 3 (Macro Management v1), Option A: the player sees town stats (money, population, happiness) and a simple budget view. (AGENDA_ACCEPTED by Director in chat.)

## Milestones
- T-007: Town stats HUD and budget view — ready

## Scope
In: top bar shows money, population and happiness with full labels; budget view with total income, total expenses and net, toggled with key B; budget totals saved with the game; headless smoke test checks for the new behavior.
Out: tech tree, zoning, taxes, wages, new buildings, art, post-Black Death event.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- Final list of buildings for v1.
- Whether to include the post-Black Death event. The Director wants to discuss it in a future session; it is not in this session.

## Agenda (step [0], accepted)
- Ready tasks: none with a contract yet; T-007 was authored in this session from Option A.
- Blocked tasks: none.
- Deferred tasks: none.
- Open decisions: final v1 building list (does not block T-007); post-Black Death scenario (does not block T-007).
- Open proposals: NPC 8-directional or omni-directional movement (planned, Phase 6); developer tools (planned, Phase 12). Both are out of this session.
- Accepted option: A — Town stats HUD only. Later Phase 3 work (tech tree v1, zoning) is left for later sessions.
- This session will NOT do: tech tree, zoning, taxes or wages, new buildings, art.
- Predicted semver bump: MINOR (feat commit). Branch: feat/macro-stats-hud. Hold: none.
- Review mode: same-context (Freebuff has no coding subagents).

## Commit outline
1. docs(state): accept Phase 3 agenda and lock plan
2. docs(contracts): add T-007 contract for town stats HUD
3. feat(ui): show town stats and toggleable budget view
4. docs(state): record T-007 build, test, review and verdict
5. docs(state): close Phase 3 session and write carry-forward

## G6 preview — T-007 Town stats HUD and budget view
Objective: The top bar shows money, population and happiness with full labels. The player can open a budget view that shows total income, total expenses and net.
Files touched: game/scripts/main.gd (income and expense totals, get_budget function, save/load of the totals), game/scripts/ui_shell.gd (full top bar labels, budget panel, toggle with key B), game/tests/smoke.gd (checks for labels, totals, net and toggle).
What it does NOT do: no tech tree, no zoning, no taxes or wages, no new buildings, no art, no change to money, income or inn cost rules.
How it is checked: grep -w checks for get_budget in main.gd, toggle_budget and the full labels in ui_shell.gd; headless smoke test prints SMOKE PASS and exits 0.

## Verification (mechanical)
- Smoke: `"C:/Users/joaqu/Godot/Godot_v4.8-stable_win64_console.exe" --headless --path game --script res://tests/smoke.gd` prints "SMOKE PASS" and exits 0.
- Behavior greps: func get_budget in main.gd; func toggle_budget, Population and Happiness in ui_shell.gd.
