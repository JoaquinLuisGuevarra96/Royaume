extends Node2D

const SPAWN_INTERVAL := 5.0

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
		spawn_one()

func spawn_one() -> Node2D:
	var p := PASSERBY_SCRIPT.new()
	p.position = Vector2(-32.0, road_y)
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
	add_child(p)
	return p
