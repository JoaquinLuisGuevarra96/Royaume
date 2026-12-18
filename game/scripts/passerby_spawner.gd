extends Node2D

const SPAWN_INTERVAL := 5.0
const CELL_SIZE := 64
const GRID_W := 24
const GRID_H := 16
const DIRECTION_COUNT := 8
const DEFAULT_DIRECTION := 2  # East

const PASSERBY_SCRIPT = preload("res://scripts/passerby.gd")

var road_y := 8.0 * 64.0
var _timer := 0.0

func _get_time() -> Node:
	var main_node = get_parent()
	if main_node == null:
		return null
	return main_node.get_node_or_null("TimeSystem")

func _get_main() -> Node:
	return get_parent()

func _process(delta: float) -> void:
	var ts = _get_time()
	if ts != null and ts.paused:
		return
	var interval := SPAWN_INTERVAL
	var main_node = _get_main()
	if main_node != null and main_node.has_method("get_spawn_interval"):
		interval = main_node.get_spawn_interval()
	_timer += delta
	if _timer >= interval:
		_timer -= interval
		spawn_one(randi() % DIRECTION_COUNT)

func _spawn_position(direction_index: int) -> Vector2:
	var w := GRID_W * CELL_SIZE
	var h := GRID_H * CELL_SIZE
	match direction_index:
		0:  # North: enter from the bottom edge.
			return Vector2(w * 0.5, h + 32.0)
		1:  # North-east: enter from the bottom-left corner.
			return Vector2(-32.0, h + 32.0)
		3:  # South-east: enter from the top-left corner.
			return Vector2(-32.0, -32.0)
		4:  # South: enter from the top edge.
			return Vector2(w * 0.5, -32.0)
		5:  # South-west: enter from the top-right corner.
			return Vector2(w + 32.0, -32.0)
		6:  # West: enter from the right edge.
			return Vector2(w + 32.0, road_y)
		7:  # North-west: enter from the bottom-right corner.
			return Vector2(w + 32.0, h + 32.0)
		_:  # East (default): enter from the left edge.
			return Vector2(-32.0, road_y)

func spawn_one(direction_index: int = DEFAULT_DIRECTION) -> Node2D:
	var idx: int = direction_index
	if idx < 0 or idx >= DIRECTION_COUNT:
		idx = DEFAULT_DIRECTION
	var p := PASSERBY_SCRIPT.new()
	p.position = _spawn_position(idx)
	p.time_sys = _get_time()
	var main_node = get_parent()
	if main_node != null:
		var g = main_node.get_node_or_null("GridMap")
		if g != null:
			p.grid = g
		if main_node.has_method("on_passerby_visited"):
			p.visited_inn.connect(main_node.on_passerby_visited)
		if main_node.has_method("on_tavern_visited"):
			p.visited_tavern.connect(main_node.on_tavern_visited)
		if main_node.has_method("on_market_visited"):
			p.visited_market.connect(main_node.on_market_visited)
	if p.has_method("set_direction_8"):
		p.set_direction_8(idx)
	add_child(p)
	return p