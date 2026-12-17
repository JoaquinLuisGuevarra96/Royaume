extends SceneTree

# Headless smoke test for Phase 1 Foundation.
# Run with: godot --headless --path game --script res://tests/smoke.gd
# Prints "SMOKE PASS" and exits 0 on success, or "SMOKE FAIL: ..." and exits 1.

func _init():
	var main_scene = load("res://scenes/main.tscn")
	if main_scene == null:
		_fail("could not load res://scenes/main.tscn")
		return
	var instance = main_scene.instantiate()
	if instance == null:
		_fail("could not instantiate main.tscn")
		return
	root.add_child(instance)
	await process_frame
	await process_frame

	var failures: Array = []

	# Structural checks.
	if instance.get_node_or_null("Camera2D") == null:
		failures.append("Camera2D missing")

	var grid = instance.get_node_or_null("GridMap")
	if grid == null:
		grid = instance.get_node_or_null("TileMap")
	if grid == null:
		failures.append("grid map (TileMap/GridMap) missing")

	var ui = instance.get_node_or_null("UI")
	if ui == null:
		failures.append("UI node missing")

	var ts = instance.get_node_or_null("TimeSystem")
	if ts == null:
		ts = instance.get_node_or_null("Time")
	if ts == null:
		failures.append("TimeSystem/Time node missing")

	var passerbys = instance.get_node_or_null("Passerbys")
	if passerbys == null:
		passerbys = instance.get_node_or_null("PasserbySpawner")
	if passerbys == null:
		failures.append("passerbys node missing")

	if not instance.has_method("save_game"):
		failures.append("save_game() method missing")
	if not instance.has_method("load_game"):
		failures.append("load_game() method missing")

	if failures.size() > 0:
		_fail(", ".join(failures))
		return

	# Behavior: tile placement persists across save/load.
	var cell := Vector2i(2, 3)
	if not grid.place_tile(cell):
		failures.append("place_tile failed")
	else:
		var placed: Dictionary = grid.get_placed()
		if not placed.has(cell):
			failures.append("placed tile not tracked")
		if not instance.save_game():
			failures.append("save_game returned false")
		else:
			grid.load_placed_from_array([])
			if grid.get_placed().size() != 0:
				failures.append("in-memory clear failed")
			if not instance.load_game():
				failures.append("load_game returned false")
			else:
				if not grid.get_placed().has(cell):
					failures.append("tile did not persist across save/load")

	# Behavior: time advances (direct _process, deterministic).
	if ts != null:
		var hour_before: float = ts.hour
		ts._process(60.0)
		if ts.hour == hour_before:
			failures.append("time did not advance")
		var hour_mid: float = ts.hour
		ts.set_speed(4.0)
		ts._process(60.0)
		if ts.hour == hour_mid:
			failures.append("time did not advance at 4x")

	# Behavior: passerby spawns and moves.
	if passerbys != null and passerbys.has_method("spawn_one"):
		var before_count: int = passerbys.get_child_count()
		var p = passerbys.spawn_one()
		if passerbys.get_child_count() <= before_count:
			failures.append("spawner did not create a passerby")
		elif p != null:
			var x_before: float = p.position.x
			p._process(1.0)
			if p.position.x == x_before:
				failures.append("passerby did not move")

	# Behavior: inn placement.
	if grid != null and grid.has_method("place_building"):
		var inn_cell := Vector2i(5, 5)
		if not grid.place_building(inn_cell, "inn"):
			failures.append("place_building failed")
		else:
			var b: Dictionary = grid.get_buildings()
			if not b.has(inn_cell):
				failures.append("inn not tracked")
			if grid.place_building(inn_cell, "inn"):
				failures.append("place_building allowed duplicate")

	# Behavior: income when a passerby visits an inn.
	if grid != null and grid.has_method("place_building") and grid.has_method("is_inn_at") and passerbys != null and passerbys.has_method("spawn_one"):
		var income_cell := Vector2i(7, 8)
		grid.place_building(income_cell, "inn")
		var money_before: int = instance.money
		var p2 = passerbys.spawn_one()
		if p2 != null:
			p2.position = Vector2(income_cell.x * 64 + 32, income_cell.y * 64 + 32)
			p2.grid = grid
			p2._process(0.0)
			p2._process(0.0)
			if instance.money <= money_before:
				failures.append("income not granted on inn visit")
			elif instance.money != money_before + 10:
				failures.append("income granted more than once per visit")

	# Behavior: pause stops movement and spawning (F-002).
	if ts != null and passerbys != null and passerbys.has_method("spawn_one"):
		ts.set_paused(true)
		var p3 = passerbys.spawn_one()
		if p3 != null:
			var paused_x: float = p3.position.x
			p3._process(1.0)
			if p3.position.x != paused_x:
				failures.append("passerby moved while paused")
		var count_before: int = passerbys.get_child_count()
		passerbys._process(100.0)
		if passerbys.get_child_count() != count_before:
			failures.append("spawner spawned while paused")
		ts.set_paused(false)

	# Behavior: inn cost gate (F-004).
	if instance.has_method("try_place_building"):
		var cost_cell := Vector2i(9, 8)
		var money_pre: int = instance.money
		if not instance.try_place_building(cost_cell, "inn"):
			failures.append("try_place_building failed with enough money")
		elif instance.money != money_pre - 50:
			failures.append("inn cost not deducted")
		instance.money = 0
		var poor_cell := Vector2i(10, 8)
		if instance.try_place_building(poor_cell, "inn"):
			failures.append("inn placed without enough money")
		elif grid.get_buildings().has(poor_cell):
			failures.append("inn tracked after failed cost gate")
	else:
		failures.append("try_place_building missing")

	# Behavior: UI reflects state.
	if ui != null:
		ui._process(0.0)
		var lbl = ui.get("lbl_date")
		if lbl == null or str(lbl.text).find("Day") == -1:
			failures.append("UI date label not updated")
		if ui.get_child_count() == 0:
			failures.append("UI has no children")

	if failures.size() > 0:
		_fail(", ".join(failures))
		return

	print("SMOKE PASS")
	quit(0)

func _fail(reason: String):
	print("SMOKE FAIL: " + reason)
	quit(1)
