# PROJECT.md | royaume

Medieval town management simulation game (codename: royaume).

## Commands
- Open project: open `game/project.godot` in the Godot 4 editor.
- Run empty scene (headless): `"C:/Users/joaqu/Godot/Godot_v4.8-stable_win64_console.exe" --headless --path game res://scenes/main.tscn`
- Import project (headless): `"C:/Users/joaqu/Godot/Godot_v4.8-stable_win64_console.exe" --headless --path game --import`
- Version check: `"C:/Users/joaqu/Godot/Godot_v4.8-stable_win64_console.exe" --version`

## Version file
- (none yet; release-please not configured for this project)

## ID formats
- Tasks: T-### (monotonic, never reused)
- Decisions: D-###
- Acceptance criteria: AC-# (scoped to its contract)
- Findings: F-###

## Domain invariants
- Setting: generic medieval Europe, High Middle Ages (about 1000 to 1300), optional post-Black Death late-game.
- Systems must match or try to match real medieval data (see docs/REQUIREMENTS.md §3, research/historical.md).
- Engine: Godot 4, GDScript for v1.

## Authorized files
- Planning docs: docs/REQUIREMENTS.md, docs/SYSTEMS.md, docs/ROADMAP.md, docs/ORCHESTRATION.md
- Research: research/*.md
- Game: game/**
- State: state/**, TODO.md, PLAN.md (via state/PLAN.md)
