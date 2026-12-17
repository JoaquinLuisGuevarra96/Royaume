extends Node2D

const SPAWN_INTERVAL := 5.0

const PASSERBY_SCRIPT = preload("res://scripts/passerby.gd")

var road_y := 8.0 * 64.0
var _timer := 0.0

func _process(delta: float) -> void:
	_timer += delta
	if _timer >= SPAWN_INTERVAL:
		_timer -= SPAWN_INTERVAL
		spawn_one()

func spawn_one() -> Node2D:
	var p := PASSERBY_SCRIPT.new()
	p.position = Vector2(-32.0, road_y)
	add_child(p)
	return p
