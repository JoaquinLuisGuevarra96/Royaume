# Plan

## Goal
Current: population depth v2 (demographics) plus economy balance v1 (T-039, Phase 6 depth). Shipped: T-038 residency v2 via town hall v1, T-037 resident movement as entities v1, T-036 values system v1, T-035 needs/wants depth v1, T-034 per-resident tracking v1, T-033 performance pass v1, T-032 audio pass v1, T-031 build-menu UI pass v1, T-030 town interconnection model v1.

## Agenda (step [0], accepted 2026-12-20T15:00:00Z)
- Ready tasks: T-039 population depth v2 (demographics) + economy balance v1 (controlled, development, depends T-038). Contract T-039 v1 co-signed.
- Blocked tasks: none.
- Deferred tasks: content buildings (next session); inn rework v2; alignment, virtues, expectations, per-resident values; Windows packaging; production chains/economy note remainder; environmental events; seasons; politics; perf in CI; audio volume.
- Open decisions: final v1 building list; Great Sickness trigger (future).
- Accepted option: T-039 population depth v2 (demographics) plus economy balance v1. MINOR bump. Branch feat/population-depth-v2. Add per-resident age (child/adult/elder), get_demographics(); tavern farm bonus now consumes 1 grain. Smoke checks and docs.
- This session will NOT do: alignment/virtues/expectations/per-resident values, content buildings, inn rework v2, economy/price changes beyond the tavern bonus costing, new goods, art/audio, packaging.
- Predicted semver bump: MINOR (feat). Branch: feat/population-depth-v2. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Agenda (step [0], accepted 2026-12-20T14:00:00Z)
- Ready tasks: T-038 residency v2 via town hall v1 (controlled, development, depends T-037). Not yet in TASKS.md; will be added at [1].
- Blocked tasks: none.
- Deferred tasks: Windows packaging (later version, when playable/satisfying); inn rework v2; production chains and economy note; environmental events; seasons; politics; content buildings; perf in CI; audio volume; remaining Phase 6 depth (demographics, alignment, virtues, expectations, per-resident values).
- Open decisions: final v1 building list; Great Sickness trigger (future).
- Open proposals fitting the session: 'Make the game playable' (partial); residency v2; inn rework v2; production chains/economy note; perf in CI; audio volume.
- Accepted option: T-038 residency v2 via town hall v1. MINOR bump. Branch feat/residency-v2. Add town hall building (TOWN_HALL_COST 200) handling residency applications via apply_for_residency; v1 inn-visit path remains.
- This session will NOT do: pathfinding, per-resident economy effects, economy/price changes, new goods, art/audio beyond fallback, packaging, content buildings.
- Predicted semver bump: MINOR (feat). Branch: feat/residency-v2. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Agenda (step [0], accepted 2026-12-20T13:00:00Z)
- Ready tasks: T-037 resident movement as entities v1 (controlled, development, depends T-036). Not yet in TASKS.md; will be added at [1].
- Blocked tasks: none.
- Deferred tasks: T-038 residency v2 via town hall; Windows packaging (later version, when playable/satisfying); inn rework v2; production chains and economy note; environmental events; seasons; politics; content buildings; perf in CI; audio volume; remaining Phase 6 depth (demographics, alignment, virtues, expectations, per-resident values).
- Open decisions: final v1 building list; Great Sickness trigger (future).
- Open proposals fitting the session: 'Make the game playable' (partial); residency v2; inn rework v2; production chains/economy note; perf in CI; audio volume.
- Accepted option: T-037 resident movement as entities v1. MINOR bump. Branch feat/resident-movement. Residents become moving entities (like passerbys): spawn at housing, move toward assigned workplace, 8-direction travel, despawn on bounds, save/load positions. High risk: rendering, performance, save/load of positions.
- This session will NOT do: residency v2, economy/price changes, new goods, art/audio, packaging, content buildings, demographics/alignment/virtues/expectations depth.
- Predicted semver bump: MINOR (feat). Branch: feat/resident-movement. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Agenda (step [0], accepted 2026-12-20T12:00:00Z)
- Ready tasks: T-036 values system v1 (controlled, development, depends T-035). Not yet in TASKS.md; will be added at [1].
- Blocked tasks: none.
- Deferred tasks: T-037 resident movement as entities; T-038 residency v2 via town hall; Windows packaging (later version, when playable/satisfying); inn rework v2; production chains and economy note; environmental events; seasons; politics; content buildings; perf in CI; audio volume; remaining Phase 6 depth (demographics, alignment, virtues, expectations).
- Open decisions: final v1 building list; Great Sickness trigger (future).
- Open proposals fitting the session: 'Make the game playable' (partial); production chains/economy note; residency v2; inn rework v2; perf in CI; audio volume.
- Accepted option: T-036 values system v1 (hexagonal). MINOR bump. Branch feat/values-system. Store six value scores (Military, Wealth, Science, Culture, Nature, Faith) per resident with hex relations: complements boost, opposites threshold-gated penalty. Getters, save/load, smoke checks, docs.
- This session will NOT do: resident movement entities, residency v2, economy/price changes, new goods, art/audio, packaging, content buildings, demographics/alignment/virtues/expectations depth beyond values.
- Predicted semver bump: MINOR (feat). Branch: feat/values-system. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Agenda (step [0], accepted 2026-12-20T11:00:00Z, amended 2026-12-20T11:10:00Z)
- Ready tasks: T-034 per-resident tracking v1 (controlled, development, depends T-033); T-035 needs and wants depth v1 (controlled, development, depends T-034).
- Blocked tasks: none.
- Deferred tasks: T-036 values system; T-037 resident movement; T-038 residency v2 via town hall; Windows packaging (later version, when playable/satisfying); inn rework v2; production chains and economy note; environmental events; seasons; politics; content buildings; perf in CI; audio volume.
- Open decisions: final v1 building list; Great Sickness trigger (future).
- Accepted option: T-034 + T-035 in one session. MINOR bump. Branch feat/population-depth. T-034 amendment: call add_resident when a passerby is admitted in on_passerby_visited.
- This session will NOT do: values system, resident movement entities, residency v2, economy/price changes, new goods, art/audio, packaging, content buildings.
- Predicted semver bump: MINOR (feat). Branch: feat/population-depth. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Scope (T-034 + T-035)
In: residents array and next_resident_id in main.gd; add_resident (also called on passerby admission), get_resident_record_count, get_resident_by_id, assign_resident_housing, assign_resident_job; resident needs tracking (get_resident_needs) and consumption/happiness reaction; save/load persistence (backward compatible); smoke checks; docs (SYSTEMS.md section 5).
Out: values system, resident movement, residency v2, economy/price changes, new goods, art/audio, packaging, content buildings.

## Commit outline (T-034 + T-035)
1. docs(state): accept T-034/T-035 plan and co-signed contracts
2. feat(main): add per-resident tracking records
3. feat(main): add resident needs and wants depth
4. test(smoke): add per-resident tracking and needs checks
5. docs(systems): describe per-resident tracking and needs v1
6. docs(state): close session

## Milestones
- T-016: Housing and residents — contract T-016 v1 co-signed (digest sha256:b0432d0871e8fc1c6dde0946c5ce53a3c72735e4f3e4272a51d5a436ba6f757b).

## Scope
In: debug_mode flag + toggle (F1) with overlay label showing grid/building/passerby/AI state; dashboard panel (F2) with live money, income, passerbys, population; god_mode flag (F3) making try_place_building free and a grant_money method (F4); smoke checks; docs (SYSTEMS.md section 12).
Out: full canvas-drawn overlays; per-entity path rendering; performance profiling; packaging (Phase 12); new buildings; art pass.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- None blocking.

## Agenda (step [0], accepted 2026-12-20, amended by Director)
- Ready tasks: none before this session (T-001 to T-032 accepted). New task T-033 performance pass v1 (controlled, development).
- Blocked tasks: none.
- Deferred tasks: Windows packaging (Phase 12); inn rework v2, per-resident tracking, residency v2, production chains, environmental events (Future agenda).
- Open decisions: final v1 building list (does not block performance); event trigger TBD (future).
- Open proposal fitting the session: 'Make the game playable'.
- Accepted option: Option A, measured hot-loop fixes plus headless benchmark. PATCH bump. Branch perf/performance-pass.
- Director amendment: add game/tests/perf.gd and record baseline avg_ms over 3 runs on current code before any optimization, then optimize and run again.
- This session will NOT do: gameplay, save/load, tech, audio or art changes; rendering/batching; new dependencies; packaging; new keys; UI layout changes.
- Predicted semver bump: PATCH (perf). Branch: perf/performance-pass. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Scope (T-033 performance pass v1)
In: ui_shell.gd label text diffing; main.gd cached building counts and in-place business timers; passerby.gd cached direction and method checks; passerby_spawner.gd cached node refs; game/tests/perf.gd headless benchmark; smoke checks; docs.
Out: rendering/batching, new gameplay or UI layout, packaging, new dependencies.

## Commit outline (T-033)
1. docs(state): accept T-033 plan and co-signed contract
2. test(perf): add headless performance benchmark
3. perf(ui): update HUD labels only when text changes
4. perf(main): cache building counts and reuse business timers
5. perf(passerby): cache movement state and spawner node refs
6. test(smoke): add performance pass checks
7. docs(systems): describe the performance pass
8. docs(state): close T-033 session

## Agenda (step [0], accepted 2026-12-20)
- Ready tasks: none before this session (T-001 to T-031 accepted). New task T-032 audio pass v1 (controlled, development).
- Blocked tasks: none.
- Deferred tasks: performance pass and Windows packaging (Phase 12); inn rework v2, per-resident tracking, residency v2, production chains, environmental events (Future agenda).
- Open decisions: final v1 building list (does not block audio); event trigger TBD (future).
- Open proposal fitting the session: 'Make the game playable' (sounds and music).
- Accepted option: Option A, audio pass v1 (music and sound effects). MINOR bump, branch feat/audio-pass.
- This session will NOT do: new buildings, goods, techs or gameplay rules; volume settings UI; dynamic music layers; performance pass; Windows packaging; art changes.
- Predicted semver bump: MINOR (feat). Branch: feat/audio-pass. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Scope (T-032 audio pass v1)
In: named code-generated SFX per gameplay event (build, upgrade, denied, income/visit, restock/sell, research done); a looping code-generated music track on its own player; K/toggle_audio mutes and restores both; smoke checks; docs (SYSTEMS.md section 10, ROADMAP.md Next Step).
Out: external audio asset files, volume sliders, dynamic music, audio settings save, performance pass, packaging.

## Commit outline (T-032)
1. docs(state): accept T-032 plan and co-signed contract
2. feat(audio): add named sound effects and looping music
3. test(smoke): add audio pass checks
4. docs(systems): describe sound effects and music
5. docs(state): close T-032 session

## Agenda (step [0], accepted 2026-12-18T12:30:00Z)
- Ready tasks: T-016 housing and residents (controlled, development, depends T-015).
- Blocked tasks: none.
- Deferred tasks: farm (next); environmental events (future).
- Open decisions: final v1 building list; event trigger TBD.
- Accepted option: housing and residents with consumption pressure.
- This session will NOT do: per-resident tracking, demographics, alignment, values, farm, production chains, placement rules, events, build menu UI.
- Predicted semver bump: MINOR (feat). Branch: feat/housing. Hold: none.
- Review mode: same-context (review: "same-context", fresh_context: false).

## Commit outline
1. feat(grid): add housing building type
2. feat(main): add housing cost, residents, employment, consumption
3. feat(ui): housing build mode and label
4. test(smoke): add housing checks
5. docs(systems): describe housing and residents
6. docs(state): close T-016 session

## Carry-forward (written at session close)
- T-016 accepted: housing (cost 80), 4 residents per house, employment, consumption, rent. Smoke PASS.
- Next: farm (supply) and per-building stock.

## Carry-forward (written at session close)
- T-017 accepted: farm building (cost 70), aggregate farm_stock produced every 60s (5 per farm), key G, save/load, UI label, smoke PASS.
- Roles directory filled (8 role hat files).
- Next: per-building stock refactor or next slice (events/production chains).

## Carry-forward (written at session close)
- T-018 accepted: playability slice 1 (UI polish, tutorial hints, art placeholders, audio hooks). Smoke PASS.
- Next: full art pass, music, advanced tutorial, performance, packaging.

## Agenda (step [0], accepted 2026-12-18)
- Ready tasks: T-019 external economy v1 (controlled, development, depends T-018).
- Blocked tasks: none.
- Deferred tasks: politics (Phase 10); art pass and 2.5D (Phase 12); developer tools.
- Open decisions: outside price values; market day cadence (every 7 in-game days).
- Accepted option: external economy v1 (trade routes, import/export, market days).
- This session will NOT do: politics, new buildings, art, 2.5D, per-resident tracking, price adjustment, tech unlocks.
- Predicted semver bump: MINOR (feat). Branch: feat/external-economy. Hold: none.
- Review mode: same-context.

## Commit outline
1. feat(main): add outside prices and import/export methods
2. feat(main): add caravan visits and market days
3. feat(main): market day surge in spawn interval
4. feat(ui): trade status label
5. test(smoke): add external economy checks
6. feat(main): persist external economy state in save/load
7. docs(systems): describe external economy
8. docs(state): close T-019 session

## Agenda (step [0], accepted 2026-12-18)
- Ready tasks: T-020 developer tools v1 (controlled, development, depends T-019).
- Blocked tasks: none.
- Deferred tasks: politics (Phase 10); art pass and 2.5D (Phase 12); full canvas overlays.
- Open decisions: none blocking.
- Accepted option: developer tools v1 (debug mode, dashboard, god mode) - Option A.
- This session will NOT do: full canvas-drawn overlays, per-entity path rendering, performance profiling, packaging, new buildings, art pass.
- Predicted semver bump: MINOR (feat). Branch: feat/developer-tools. Hold: none.
- Review mode: same-context.

## Agenda (step [0], accepted 2026-12-18)
- Ready tasks: T-021 omni-directional NPC movement v1 (controlled, development, depends T-020).
- Blocked tasks: none.
- Deferred tasks: politics (Phase 10); art pass and 2.5D (Phase 12); resident entities/per-resident tracking (Phase 6 depth).
- Open decisions: none blocking.
- Accepted option: omni-directional NPC movement v1 (8 directions) - Option A.
- This session will NOT do: resident entities, pathfinding/destination selection, new buildings, art pass, economy effects.
- Predicted semver bump: MINOR (feat). Branch: feat/omni-directional-npc-movement. Hold: none.
- Review mode: same-context.

## Agenda (step [0], accepted 2026-12-18)
- Ready tasks: T-022 8-direction spawning for passerbys (controlled, development, depends T-021).
- Accepted option: random 8-direction spawn, edge-matched spawn positions, default East kept.
- This session will NOT do: resident entities, pathfinding/destination selection, new buildings, art pass, economy effects.
- Predicted semver bump: MINOR (feat). Branch: feat/passerby-8dir-spawning. Hold: none.
- Review mode: same-context.

## Agenda (step [0], accepted 2026-12-18)
- Ready tasks: T-023 spawn passerbys on the main road (controlled, development, depends T-022).
- Accepted option: revert edge spawning; spawn at main-road left entry moving East; keep 8-direction capability.
- This session will NOT do: resident entities, pathfinding, new buildings, art pass, economy effects.
- Predicted semver bump: PATCH (fix). Branch: fix/main-road-spawning. Hold: none.
- Review mode: same-context.

## Agenda (step [0], accepted 2026-12-18)
- Ready tasks: T-024 housekeeping docs sync (direct, requirements, depends T-023).
- Accepted option: sync ROADMAP.md, TODO.md, and state files with shipped features.
- This session will NOT do: code changes, new features, contract.
- Predicted semver bump: docs only (no runtime change). Branch: docs/sync-shipped-features. Hold: none.
- Review mode: same-context.

## Carry-forward (written at session close)
- T-024 accepted: docs/state synced with shipped features. Restored missing T-020 row in TASKS.md. Fixed tech panel count in SYSTEMS.md.
- Next: courthouse (Phase 7/10).

## Agenda (step [0], accepted 2026-12-18)
- Ready tasks: T-025 courthouse v1 (controlled, development, depends T-024).
- Accepted option: courthouse building (cost 150, key J), court sessions (fine 6, crime -5), curfew law (key U, requires courthouse, extra crime reduction + happiness cost), save/load, smoke.
- This session will NOT do: council, factions, other laws, inn upgrade, per-resident crime tracking, art pass.
- Predicted semver bump: MINOR (feat). Branch: feat/courthouse. Hold: none.
- Review mode: same-context.

## Carry-forward (written at session close)
- T-025 accepted: courthouse v1. Crime, curfew, court timer saved. Smoke PASS.
- Next: full tech tree (Phase 9) or art pass (Phase 12).

## Agenda (step [0], accepted 2026-12-18)
- Ready tasks: T-026 tech tree expansion (controlled, development, depends T-025).
- Accepted option: full 20-tech tree across 5 groups with real effects on present features and goods.
- This session will NOT do: new buildings or goods types, production chains, politics, art pass, tech UI redesign beyond the expanded list.
- Predicted semver bump: MINOR (feat). Branch: feat/tech-tree-expansion. Hold: none.
- Review mode: same-context.

## Carry-forward (written at session close)
- T-026 accepted: 20 techs across Agriculture, Construction, Industry, Trade, Social; effect getters wired; smoke PASS.
- Next: art pass and 2.5D (Phase 12) or inn upgrade (Phase 7).

## Agenda (step [0], accepted 2026-12-18)
- Ready tasks: T-027 art pass and 2.5D presentation (controlled, development, depends T-026).
- Accepted option: pixel-art sprites for 7 buildings + road + grass + passerby; 2.5D lift/shadow; camera 45-degree rotation Q/E; fallback rectangles kept.
- This session will NOT do: true isometric projection, sprite animation, music, tutorial, performance pass, Windows packaging.
- Predicted semver bump: MINOR (feat). Branch: feat/art-pass-2-5d. Hold: artwork review by Director before push.
- Review mode: same-context.

## Carry-forward (written at session close)
- T-027 accepted: 10 pixel-art sprites in game/assets/sprites/; grid grass tiles, sprite lift 8 px and shadow; camera rotates 45 degrees with Q/E; colored fallback kept. Director approved the art preview before push. Smoke PASS. Scene runs 12s without script errors.
- Next: inn upgrade or remaining Phase 12 items (audio, tutorial, performance, packaging).

## Agenda (step [0], accepted 2026-12-19)
- Ready tasks: T-028 tutorial v2: guided objectives (controlled, development, depends T-027).
- Blocked tasks: none.
- Deferred tasks: audio, performance pass, Windows packaging (Phase 12); inn upgrade (Phase 7).
- Open decisions: none blocking.
- Accepted option: Tutorial v2: guided objectives - Option A.
- This session will NOT do: new tutorial keys, tutorial popups or a tutorial panel, blocking player actions, audio and music, performance pass, Windows packaging, new buildings or gameplay rules.
- Predicted semver bump: MINOR (feat). Branch: feat/tutorial-objectives. Hold: none.
- Review mode: same-context.

## Commit outline
1. docs(state): accept T-028 plan and co-signed contract
2. feat(main): add guided tutorial objectives
3. feat(main): persist tutorial step in save/load
4. feat(ui): show tutorial objectives via get_tutorial_text
5. test(smoke): add tutorial objectives checks
6. docs(systems): describe guided tutorial objectives
7. docs(state): close T-028 session

## Carry-forward (written at session close)
- T-028 accepted: guided tutorial objectives. Five ordered objectives (place inn, earn income, build housing, employ residents, research tech) tracked by tutorial_step; auto-advance; TutorialHint label shows get_tutorial_text(); save/load with default 0 for old saves; no new keys. Smoke PASS.
- Next: plan future features (no building). Remaining Phase 12: audio, performance pass, Windows packaging.

## Agenda (step [0], accepted 2026-12-19)
- Ready tasks: T-029 inn upgrade v1 (controlled, development, depends T-030 and T-031).
- Blocked tasks: none.
- Deferred tasks: per-inn levels, inn rooms and capacity, tavern upgrades, art levels, audio, performance pass, Windows packaging.
- Open decisions: none blocking.
- Accepted option: town-wide inn level 1 to 3; upgrade from the build menu Actions section (no new key); costs 100 (level 2) and 250 (level 3); +3 money per level on a served visit; +0.5 happiness per level on a fully served visit; level saved and clamped to 1 to 3.
- This session will NOT do: per-inn levels, inn rooms or capacity rules, tavern upgrades, new keys, art, audio, performance pass, Windows packaging.
- Predicted semver bump: MINOR (feat). Branch: feat/inn-upgrade. Hold: none.
- Review mode: same-context.

## Commit outline
1. docs(state): accept T-029 plan and co-signed contract
2. feat(main): add town-wide inn level and upgrade
3. feat(main): add inn level bonus on served visits
4. feat(main): save and load inn level
5. feat(ui): add inn upgrade to build menu actions
6. test(smoke): add inn upgrade checks
7. docs(systems): describe the inn upgrade
8. docs(state): close T-029 session

## Carry-forward (written at session close)
- T-029 accepted: inn upgrade v1. Town-wide inn level 1 to 3; upgrade from the build menu Actions section, costs 100 (level 2) and 250 (level 3), needs at least one inn; +3 money per level on a served visit; +0.5 happiness per level on a fully served visit; unserved visit gets no bonus; base income stays 10, or 15 with hospitality; level saved with default 1 and clamped to 1 to 3. Smoke PASS.
- Open tasks: none. Blockers: none.
- Next smallest step: choose the next item from the TODO.md Future agenda. Remaining Phase 12 items: audio, performance pass, Windows packaging.

## Carry-forward (written at session close)
- T-032 accepted: audio pass v1. Named code-generated SFX (build, upgrade, denied, income, restock, research); looping code-generated music on music_player (volume -12 dB); K / toggle_audio mutes and stops both, and restores and restarts both; smoke checks; docs updated. Smoke PASS. Low finding F-012: audio not heard on speakers.
- Open tasks: none. Blockers: none.
- Next smallest step: choose the next item from the TODO.md Future agenda. Remaining Phase 12 items: performance pass and Windows packaging.

## Carry-forward (written at session close)
- T-033 accepted: performance pass v1. HUD labels set only when text changes; hidden budget/tech panels skip work and the tech list caches by state signature; counting-house and courthouse counts cached (0.5 s refresh); business timers update in place; grid buildings read without copying; passerbys cache unit direction and grid method checks; spawner caches node refs. perf.gd benchmark: baseline mean 3.3890 ms (3.6079 / 3.3974 / 3.1616), after mean 1.9086 ms (1.8925 / 1.9569 / 1.8763), -43.7% on this workload, 3 runs each, i7-4710MQ, Godot 4.8.stable. First optimization round was inside noise (mean 3.5330 ms) and is recorded in the report. Smoke PASS. Low finding F-013: benchmark is headless, rendering not measured.
- Open tasks: none. Blockers: none.
- Next smallest step: choose the next item from the TODO.md Future agenda. Remaining Phase 12 item: Windows packaging.

## Carry-forward (written at session close)
- T-034 accepted: per-resident tracking v1. Resident records (id, origin, housing cell, employed building) in main.gd; add_resident, get_resident_record_count, get_resident_by_id, assign_resident_housing, assign_resident_job; add_resident called on passerby admission; save/load backward compatible. Smoke PASS.
- T-035 accepted: needs and wants depth v1. Resident needs (food, drink) tracked via get_resident_needs; consumption reacts to shortages and surpluses. Smoke PASS.
- Deferred to next session: T-036 values system, T-037 resident movement, T-038 residency v2 via town hall.
- Next: values system (hexagonal) or residency v2 via town hall.

## Carry-forward (written at session close)
- T-036 accepted: values system v1 (hexagonal). Six town-level value scores (Military, Wealth, Science, Culture, Nature, Faith) with hex relation tables (complements boost, opposites threshold-gated penalty). Getters get_values, get_value, set_value, get_value_complements, get_value_opposite, get_value_harmony, get_value_happiness_bonus. Persisted across save/load (default 0). Smoke PASS.
- Open tasks: none. Blockers: none.
- Deferred to next session: T-037 resident movement as entities, T-038 residency v2 via town hall, Windows packaging (until playable/satisfying), inn rework v2, production chains/economy note, environmental events, seasons, politics, content buildings, perf in CI, audio volume, remaining Phase 6 depth (demographics, alignment, virtues, expectations).
- Next: T-037 resident movement as entities or T-038 residency v2 via town hall.

## Carry-forward (written at session close)
- T-037 accepted: resident movement as entities v1. resident.gd with 8-direction travel, speed 60, despawn on bounds. main.gd exposes spawn_resident_entity, get_resident_entity_count, clear_resident_entities. Entities persist across save/load (positions). Smoke PASS.
- Open tasks: none. Blockers: none.
- Deferred to next session: T-038 residency v2 via town hall, Windows packaging (until playable/satisfying), inn rework v2, production chains/economy note, environmental events, seasons, politics, content buildings, perf in CI, audio volume, remaining Phase 6 depth (demographics, alignment, virtues, expectations, per-resident values).
- Next: T-038 residency v2 via town hall or another deferred item.

## Carry-forward (written at session close)
- T-038 accepted: residency v2 via town hall v1. Town hall building (TOWN_HALL_COST 200), is_town_hall_at, has_town_hall, apply_for_residency. UI build menu entry. Smoke PASS.
- Open tasks: none. Blockers: none.
- Deferred to next session: Windows packaging (until playable/satisfying), inn rework v2, production chains/economy note, environmental events, seasons, politics, content buildings, perf in CI, audio volume, remaining Phase 6 depth (demographics, alignment, virtues, expectations, per-resident values).
- Next: choose the next item from the deferred list.

## Carry-forward (written at session close)
- T-039 accepted: population depth v2 (demographics): per-resident age (child/adult/elder), add_resident accepts age, get_demographics counts, save/load (old saves default adult). Economy balance: tavern farm bonus now consumes 1 grain. Smoke PASS.
- Next: content buildings (next session); inn rework v2; alignment/virtues/expectations/per-resident values; Windows packaging (later).
