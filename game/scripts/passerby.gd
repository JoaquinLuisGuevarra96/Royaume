extends Node2D

signal visited_inn

const SPEED := 80.0

var direction := Vector2.RIGHT
var grid: Node = null
var time_sys: Node = null
var _visited := false

func _process(delta: float) -> void:
	if time_sys != null and time_sys.paused:
		return
	position += direction * SPEED * delta
	if grid != null and grid.has_method("is_inn_at"):
		var cell := Vector2i(int(floor(position.x / 64.0)), int(floor(position.y / 64.0)))
		if grid.is_inn_at(cell):
			if not _visited:
				_visited = true
				visited_inn.emit()
			queue_free()
			return
	if position.x > 2000.0:
		queue_free()
