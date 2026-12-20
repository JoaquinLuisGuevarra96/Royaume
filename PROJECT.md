# PROJECT.md | royaume

Medieval town management simulation game (codename: royaume).

## Commands
- Open project: open `game/project.godot` in the Godot 4 editor.
- Run empty scene (headless): `"C:/Program Files/Godot/Godot_v4.8-stable_win64_console.exe" --headless --path game res://scenes/main.tscn`
- Import project (headless): `"C:/Program Files/Godot/Godot_v4.8-stable_win64_console.exe" --headless --path game --import`
- Version check: `"C:/Program Files/Godot/Godot_v4.8-stable_win64_console.exe" --version`

## Versioning
- This project follows Semantic Versioning (https://semver.org/): MAJOR.MINOR.PATCH.
- Version is stored in the VERSION file at the repository root (currently 0.1.0).
- Releases and changelog are managed by release-please (release-please-config.json + .release-please-manifest.json).
- Commit messages use Conventional Commits (feat, fix, chore, docs, ...); the commit type drives the semver bump:
  - feat  -> MINOR bump
  - fix   -> PATCH bump
  - feat! / BREAKING CHANGE -> MAJOR bump
- Branch names follow <type>/<theme-slug> (for example feat/town-economy), matching the dominant commit type.
- Merges and pull requests carry the predicted semver bump in their title or body, per docs/ORCHESTRATION.md section 6.1 (A1.8).
- Tagging and deploying are not authorized by a session plan; they happen through the release-please release PR.

## Version file
- VERSION (repository root). Managed by release-please (release-type: simple).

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
- State: TODO.md, HANDOFF.md, backlog/, inbox/, done/ (state/ removed for a clean agent start)
