# Plan

## Goal
Phase 3 (Macro Management v1), tech tree v1: the player sees 5 techs and can research one tech. Research costs money and time. Research progress and completed techs are saved with the game. (AGENDA_ACCEPTED by Director in chat, D-010.)

## Milestones
- T-008: Tech tree v1 — accepted

## Scope
In: a table of 5 techs (name, group, cost in money, time in game hours, optional prerequisite, unlock note); start research with money and prerequisite checks, one research at a time; research advances with game time and stops while paused; completed tech marked as researched; tech panel toggled with key T; tech state saved and loaded with the game; headless smoke test checks for the new behavior; docs note for The Great Sickness in ROADMAP.md and SYSTEMS.md; F-008 docs fix (budget view and key B in SYSTEMS.md section 10).
Out: tech effects on buildings or goods, zoning, taxes, wages, new buildings, event code (The Great Sickness), art, new dependencies.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- Final list of buildings for v1 (does not block T-008).
- Trigger for The Great Sickness event (TBD; does not block T-008).

## Agenda (step [0], accepted 2026-12-18T09:01:21Z)
- Ready tasks: T-008 tech tree v1 (controlled, development, medium risk).
- Blocked tasks: none.
- Deferred tasks: The Great Sickness event (future distant version, D-009); zoning (later Phase 3 session).
- Open decisions: final v1 building list (does not block T-008); event trigger TBD (does not block T-008).
- Open proposals: NPC 8-directional or omni-directional movement (planned, Phase 6); developer tools (planned, Phase 12). Both are out of this session.
- Accepted option: tech tree v1 (first planned agenda item). Events are planned for future distant versions.
- This session will NOT do: event code, zoning, taxes or wages, tech effects, new buildings, art.
- Predicted semver bump: MINOR (feat commit). Branch: feat/tech-tree-v1. Hold: none.
- Review mode: same-context (Freebuff has no coding subagents).

## Commit outline
1. docs(state): accept tech tree v1 agenda and record event decision
2. docs(contracts): add T-008 contract for tech tree v1
3. feat(ui): add tech tree v1 with timed research
4. docs(state): record T-008 test, review and verdict
5. docs(state): close tech tree v1 session and write carry-forward

## G6 preview — T-008 Tech tree v1
Objective: The player can open a tech panel with key T and see 5 techs. Each tech shows its group, money cost, time cost (game hours), prerequisite and what it will unlock later. The player can start one research if they have enough money and the prerequisite tech is done. Research takes game time, stops while paused, and marks the tech as done when the time is over. Researched techs, current research and time left are saved with the game.
Files touched: game/scripts/main.gd (tech table, start_research, research timer, save/load), game/scripts/ui_shell.gd (tech panel, toggle_tech, key T, tech labels and buttons), game/tests/smoke.gd (checks for the tech table, cost gate, prerequisite gate, one research at a time, pause, completion, save/load and panel toggle).
What it does NOT do: no tech effects on buildings or goods (unlock notes name later phases only), no zoning, no taxes or wages, no new buildings, no event code, no art, no change to money, income or inn cost rules.
How it is checked: grep -w checks for start_research and toggle_tech, a count check for 5 tech groups, and the headless smoke test prints SMOKE PASS and exits 0.

## Verification (mechanical)
- AC-1: `grep -qw "func start_research" game/scripts/main.gd && [ "$(grep -c '"group":' game/scripts/main.gd)" -eq 5 ]` exit 0.
- AC-2: `grep -qw "func toggle_tech" game/scripts/ui_shell.gd && grep -qw "KEY_T" game/scripts/ui_shell.gd` exit 0.
- AC-3: `"C:/Users/joaqu/Godot/Godot_v4.8-stable_win64_console.exe" --headless --path game --script res://tests/smoke.gd` prints SMOKE PASS, exit 0.

## Evaluation (Phase 5)
Verdict: Complete. All three ACs pass. One declared deviation: research cost is added to budget expenses. Verdict accepted (state/verdicts/T-008.json), review same-context. Low findings F-009 (stale hours left when a saved current research id is unknown) and F-010 (T key and Research button not exercised by the smoke test) are notes only.

## Carry-forward (written at session close)
- T-008 accepted: 5 techs (Heavy Plow, Three-Field Rotation, Stone Buildings, Water Mill, Scales and Ledgers); research costs money and game time, one at a time, stops while paused; tech panel opens with key T; researched techs and current research are saved with the game. Phase 3 exit check is met.
- Techs have unlock notes only (later phases); no gameplay effects yet. Tech effects belong to Phase 9 (Technology Expansion).
- Phase 3 remaining: zoning (residential, commercial, farming) for a later session. Zoning is the last Phase 3 deliverable.
- Docs: ROADMAP.md Phase 14 (Future): Environmental Events; SYSTEMS.md section 14 The Great Sickness; trigger TBD (D-009). F-008 docs fix done (SYSTEMS.md section 10).
- Open decisions: final v1 building list; start trigger for The Great Sickness event (TBD).
- Open proposal: cover UI key handlers in the smoke test (F-007, F-010).
- Next smallest coherent step: open a new session for Phase 3 zoning (closes Phase 3).
