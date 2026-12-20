# TODO

## Agenda
- Phase 3 session: tech tree v1 (5 techs) — T-008, accepted. Event design note (D-009); F-008 docs fix (D-010).
- Docs session: record tech tree v1 as a rough sketch and plan tech tree v2 (T-009, accepted; D-012).
- Phase 3 session: tech tree v2 present-feature techs (inn, passerbys, income, budget) — T-010, accepted. Smoke PASS.
- Phase 3 session: zoning (residential, commercial, farming) — T-011, accepted. Smoke PASS.
- Phase 4 slice: resources in inns (goods and income) — T-012, accepted. Smoke PASS.
- Phase 5 slice: taverns (building, resources, tech tree) — T-013, accepted. Smoke PASS.
- Phase 6 slice: needs and wants for inn and tavern consumers — T-014, accepted. Smoke PASS.
- Phase 5 slice: market (building, prices, caravan supply) — T-015, accepted. Smoke PASS.
- Phase 6 slice: housing and residents — T-016, accepted. Smoke PASS.
- Phase 7 session: worker assignment (feat/worker-assignment). MINOR. Per-building job slots and assigned counts; auto-assign unemployed to open slots on consumption tick; rent from assigned; save/load; smoke. Manual per-resident UI and passerbys-becoming-residents deferred.
- Phase 8 session: clear resource alerts (feat/resource-alerts). MINOR. Alert bar shows low food, low money, unhappy residents; smoke checks.
- Phase 9 session: resident growth (feat/resident-growth). MINOR. Passerbys become residents via inn visit + fee + housing capacity; residents tracked as count; save/load; smoke. No children, no per-resident tracking, no town hall.
- Phase 8 session: external economy (feat/external-economy). MINOR. Trade routes, import/export at outside prices, caravan visits, market days with surge and stall fees. Smoke checks.
- Phase 12 session: developer tools (feat/developer-tools). MINOR. Debug mode (F1), dashboard (F2), god mode (F3/F4). Smoke checks.
- Phase 6 session: omni-directional NPC movement (T-021, T-022, T-023). MINOR/PATCH. 8-direction movement capability; edge spawning added then reverted to main-road spawning; smoke checks.
- Phase 7/10 session: courthouse (feat/courthouse). MINOR. Court sessions, crime, curfew law, save/load, smoke checks.
- Phase 9 session: tech tree expansion (feat/tech-tree-expansion). MINOR. Full 20-tech tree with real effects on present features and goods; smoke checks.
- Phase 12 session: art pass and 2.5D presentation (feat/art-pass-2-5d). MINOR. Pixel-art sprites, sprite lift/shadow, Q/E camera rotation; smoke checks.
- Phase 12 session: tutorial v2 guided objectives (feat/tutorial-objectives). MINOR. Five ordered objectives tracked by tutorial_step, hint label text, save/load, smoke checks.
- Phase 4/5 slice: town interconnection model (feat/town-interconnection). MINOR. One good registry, one capped town stock, one generic business tick, farm grain and a brewery (build menu, cost 140); inn and tavern serve from the town stock; save/load and migration.
- Phase 12 slice: build-menu UI pass (feat/build-menu-ui). MINOR. Build menu becomes the main way to place buildings, zones and other actions; keys stay as shortcuts; smoke and docs.
- Phase 7 slice: inn upgrade (feat/inn-upgrade). MINOR. Town-wide inn level 1 to 3; upgrade from build menu Actions (costs 100 and 250); +3 money per level on a served visit; +0.5 happiness per level on a fully served visit; level saved and clamped 1 to 3.

## Next agenda
- Next session: choose the next item from the Future agenda. Remaining Phase 12 item is Windows packaging.
- 2026-12-20: performance pass v1 (Phase 12) — T-033, accepted. PATCH bump, branch perf/performance-pass. Smoke PASS; baseline mean 3.3890 ms, after mean 1.9086 ms (-43.7%).

## Session log
- 2026-12-20: audio pass v1 (music and sound effects) — T-032, accepted. MINOR bump, branch feat/audio-pass. Smoke PASS.

## Future agenda
- Inn rework v2: more rooms, lodging capacity, and appeal details for the inn. (Roadmap Phase 7; the level upgrade shipped as T-029.)
- Inn rework: comprehensive inn changes. (future plan.)
- Per-resident tracking and demographics. (Roadmap Phase 6 depth.)

## Open decisions
- Final list of buildings for v1 (see SYSTEMS.md draft).
- Start trigger for The Great Sickness environmental event (TBD; future distant version, D-009).

## Decisions settled
- Game name: Royaume (D-003).
- Post-Black Death and environmental events: planned for a future distant version; trigger TBD (D-009).

## Proposals
- 8-directional or omni-directional movement for NPCs. (user proposal, T-004 session) — delivered: T-021 (8-direction capability); spawning stays on the main road (T-023).
- Developer features: debug mode, dashboard, god mode. (user proposal, T-004 session) — delivered: T-020 (debug mode, dashboard, god mode).
- Done (PR #15): Cover UI key handlers in the smoke test. The smoke test now sends real key events for B and T and presses a Research button. Closes F-007 and F-010.
- Build menu for buildings: a left panel listing buildings (inn, tavern, zones) instead of single keys. (future plan) Why: easier placement as the building list grows. Director direction (2026-12-19): in a future UI pass the build menu becomes the main way to place buildings, zones and other actions, not keys. T-030 adds the brewery to the menu only; existing keys stay until that pass.
- Onboarding / tutorial: deferred to a later, playable version. (future plan) Why: first-run hints help only once the core loop is playable; revisit after worker assignment, alerts, and resident growth land. — delivered: tutorial hints (T-018) and guided objectives (T-028).
- Production chains (deferred): (a) farms can sell produce into market stock for caravans and merchants; (b) taverns get a small bonus when farm stock is above zero. (future plan) Why: connect farms to trade and taverns once production chains are designed; keep v1 aggregate stock simple.
- Residency v2 (future): comprehensive residency process in a courthouse (or town hall), bound to historical research. Replaces the v1 inn-visit + fee process. (future plan) Why: more historically grounded and gives a dedicated building a role.
- Economy note (future): farm-to-market/tavern exchanges should be net-zero or costed, not net-positive; consider whether sell_produce and tavern farm bonus create free money. (future plan) Why: avoid inflation and keep economic balance.
- Make the game playable (near future): UI polish, art assets, sounds and music, tutorials/onboarding, and general playability pass. (future plan) Why: move from sim prototype to a playable game.

## Done log
- T-002 (passerbys travel the road) accepted. Smoke PASS. Low findings F-001, F-002 noted.
- T-003 (inn placement) accepted. Smoke PASS. Low findings F-003, F-004 noted.
- T-004 (income from passerbys) accepted. Phase 2 exit check met. Smoke PASS. Low findings F-005, F-006 noted.
- Contract verify commands tightened to grep -w (T-002/T-003/T-004 v2, D-004).
- Retro: Phase 2 loop shipped feature by feature; friction: loose AC verify substrings (fixed by D-004).
- T-005 (fix Phase 2 low findings) accepted. Pause gating, inn cost, single income trigger, T-004 v3 verify. Smoke PASS.
- T-006 (future plan) accepted. NPC movement in ROADMAP Phase 6; developer tools in ROADMAP Phase 12; SYSTEMS.md updated.
- Retro: smoke test pinned every low finding fix; friction: tightening T-004 AC-3 needed a full contract v3; proposal: none.
- Phase 3 session opened (Option A: town stats HUD and budget view, T-007). Post-Black Death event noted for a future discussion.
- T-007 (town stats HUD and budget view) accepted. Top bar labels Population and Happiness; budget view (key B) shows income, expenses and net; totals saved. Low finding F-007 closed by PR #15; F-008 noted. Smoke PASS.
- T-007 (town stats HUD and budget view) accepted. Top bar labels Population and Happiness; budget view (key B) shows income, expenses and net; totals saved. Low finding F-007 closed by PR #15; F-008 noted. Smoke PASS.
- Retro: smoke test checked budget totals, net, toggle and save/load; friction: SYSTEMS.md section 10 lacks the budget view key, left for a docs pass (F-008); proposal: none.
- T-008 (tech tree v1) accepted. 5 techs, research costs money and time, one at a time, stops on pause, tech panel with T, research state saved. Phase 3 exit check met. Low findings F-009, F-010 noted. Smoke PASS.
- Retro: smoke test covered the cost gate, prerequisite gate, pause, completion and save/load of research; friction: the T key and Research button were checked by code reading only (F-010), same gap as F-007; proposal: cover UI key handlers in the smoke test.
- T-009 (record tech tree v1 as a sketch and plan v2) accepted. D-012: tech tree v1 is a rough sketch only; final tree must be fuller and connect to present features (inn, passerbys, income, budget). T-010 tech tree v2 is ready. Docs only; no code change.
- T-010 (tech tree v2: present-feature techs) accepted. 4 techs with gameplay effects (hospitality, road_improvements, frugal_construction, bookkeeping); 9 techs total; base values unchanged; 25% research discount; smoke PASS. Low finding F-010 closed by PR #15.
- T-011 (zoning: residential, commercial, farming) accepted. Paint tiles as zones; stored and saved; display only. Smoke PASS.
- T-012 (resources in inns: goods and income) accepted. Ale and food stock; restock costs 20 and adds 5 each; stocked visit +5 bonus; stock saved. Smoke PASS.
- T-013 (taverns: building, resources, tech tree) accepted. Tavern cost 100, income 20 + stock bonus 10, tavern_keeping tech +5, passerbys visit taverns, key V. Smoke PASS.
- T-014 (needs and wants for inn and tavern consumers) accepted. Partial bonus +2/+4 when one stock; base only when none; happiness +1/-1. Smoke PASS.
- T-015 (market: building, prices, caravan supply) accepted. Market cost 150, fee 5 per visit, buy/sell prices, caravan supply 5/30s, key M. Smoke PASS.
- T-016 (housing and residents) accepted. Housing cost 80, 4 residents per house, employment, consumption, rent. Smoke PASS.
- Retro: docs-only session kept the change small; friction: T-008 techs pointed only at later phases and ignored present features; proposal: none (T-010 covers the fix).
- T-018 (playability slice 1) accepted: UI polish, tutorial hints, art placeholders, audio hooks. Smoke PASS.
- T-019 (external economy v1) accepted: outside prices, import/export, caravan visits, market days, save/load. Smoke PASS.
- T-020 (developer tools v1) accepted: debug mode (F1), dashboard (F2), god mode (F3/F4). Smoke PASS.
- T-021 (omni-directional NPC movement v1) accepted: 8-direction movement for passerbys (N, NE, E, SE, S, SW, W, NW), bounds despawn, smoke PASS. Residents remain aggregate counts.
- T-022 (8-direction spawning) accepted: spawner picks a random 8 direction and spawns at the matching map edge; default spawn_one() stays East; smoke PASS.
- T-023 (spawn on main road) accepted: edge spawning reverted; passerbys spawn at the main-road left entry, moving East; 8-direction capability kept; smoke PASS.
- T-024 (housekeeping docs sync) accepted: ROADMAP Next Step, TODO agenda/proposals, state files updated; T-020 row restored; tech panel count fixed.
- T-025 (courthouse v1) accepted: building (cost 150, key J), court sessions (fine 6, crime -5), curfew law (key U), crime tracking, save/load, UI label; smoke PASS.
- T-026 (tech tree expansion) accepted: 20 techs across 5 groups; new effect getters for farm interval, housing/farm costs, restock, export prices, tavern/court income, research speed; smoke PASS.
- T-027 (art pass and 2.5D presentation) accepted: 10 pixel-art sprites, grass background, 8 px sprite lift + shadow, camera 45-degree rotation with Q/E, fallback kept; Director approved art preview before push; smoke PASS.
- T-028 (tutorial v2: guided objectives) accepted: five ordered objectives tracked by tutorial_step (place inn, earn income, build housing, employ residents, research a tech), auto-advance, TutorialHint label shows current objective text, tutorial_step saved/loaded (default 0 for old saves), no new keys; smoke PASS.
- Retro: worked - goals map to existing methods (get_building_count, get_housing_count, get_employed_count, researched), so the diff stayed small; friction - smoke state had existing inns and housings and the grid height is 16, so the tutorial test removes and restores them on free cells below y=15; proposal - none.
- T-029 (inn upgrade v1) accepted: town-wide inn level 1 to 3 from the build menu Actions section; costs 100 and 250; +3 money per level on a served visit; +0.5 happiness per level on a fully served visit; base income stays 10 or 15 with hospitality; level saved, default 1, clamped to 1 to 3; smoke PASS. Low finding F-011 noted (menu height).
- Retro: worked - the level bonus slotted into the existing served and unserved branches of the visit handler; friction - the first smoke run expected 26 money for a fully served visit at level 3 and got 21, because the base visit is 10, not 15; the test, not the code, was wrong; proposal - none.
- F-011 fixed in a follow-up session (fix/build-menu-scroll): the build menu rows ran past the panel and covered the tutorial hint. The rows now scroll inside the panel, the panel is 214 px wide, and the hint sits to the right of the panel. Seen on screen at 1280x720.
- T-032 (audio pass v1) accepted: named code-generated sound effects (build, upgrade, denied, income, restock, research); looping code-generated background music on its own player; K toggles both; smoke PASS. Low finding F-012: audio not heard on speakers in headless checks.
- Retro: worked - the existing play_sfx and toggle_audio hooks let the audio pass stay small; friction - audio could only be checked headlessly (streams and playback state), not heard; proposal - none.
- T-033 (performance pass v1) accepted: HUD text diffing, hidden-panel skips, tech-list signature cache, cached building counts, in-place business timers, grid buildings read without copy, cached passerby/spawner state; perf.gd benchmark. Baseline mean 3.3890 ms, after mean 1.9086 ms over 3 runs each (-43.7%, i7-4710MQ, Godot 4.8.stable). Smoke PASS. Low finding F-013: benchmark is headless, rendering not measured.
- Retro: worked - writing perf.gd and measuring the baseline first showed the first optimization round was inside noise and led to the real fix (grid dictionary copy and hidden-panel work); friction - laptop run variance is about 0.5 ms so 3-run means need a large gap; proposal - consider running perf.gd in CI.
- T-039 (population depth v2 demographics and economy balance v1) accepted: per-resident age, get_demographics, tavern farm bonus costed (consumes 1 grain), smoke PASS. MINOR.
