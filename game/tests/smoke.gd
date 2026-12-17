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

	var failures: Array[String] = []

	if instance.get_node_or_null("Camera2D") == null:
		failures.append("Camera2D missing")

	var has_grid := (instance.get_node_or_null("TileMap") != null
		or instance.get_node_or_null("GridMap") != null
		or instance.get_node_or_null("World/TileMap") != null
		or instance.get_node_or_null("World/GridMap") != null)
	if not has_grid:
		failures.append("grid map (TileMap/GridMap) missing")

	if instance.get_node_or_null("UI") == null:
		failures.append("UI node missing")

	if instance.get_node_or_null("TimeSystem") == null and instance.get_node_or_null("Time") == null:
		failures.append("TimeSystem/Time node missing")

	if not instance.has_method("save_game"):
		failures.append("save_game() method missing")
	if not instance.has_method("load_game"):
		failures.append("load_game() method missing")

	if failures.size() > 0:
		_fail(", ".join(failures))
		return

	# Save/load round-trip check (best effort).
	var save_result = instance.save_game()
	var saved_ok: bool = (save_result != false)
	var load_result = null
	if saved_ok:
		load_result = instance.load_game()
	var loaded_ok: bool = (load_result != false)
	if not (saved_ok and loaded_ok):
		_fail("save/load round-trip failed")
		return

	print("SMOKE PASS")
	quit(0)

func _fail(reason: String):
	print("SMOKE FAIL: " + reason)
	quit(1)
