extends Node2D

signal visited_inn
signal visited_tavern
signal visited_market

const SPEED := 80.0

var direction := Vector2.RIGHT
var grid: Node = null
var time_sys: Node = null
var _visited := false

func _process(delta: float) -> void:
	if time_sys != null and time_sys.paused:
		return
	position += direction * SPEED * delta
	if grid != null:
		var cell := Vector2i(int(floor(position.x / 64.0)), int(floor(position.y / 64.0)))
		if grid.has_method("is_inn_at") and grid.is_inn_at(cell):
			if not _visited:
				_visited = true
				visited_inn.emit()
			queue_free()
			return
		if grid.has_method("is_tavern_at") and grid.is_tavern_at(cell):
			if not _visited:
				_visited = true
				visited_tavern.emit()
			queue_free()
			return
		if grid.has_method("is_market_at") and grid.is_market_at(cell):
			if not _visited:
				_visited = true
				visited_market.emit()
			queue_free()
			return
	if position.x > 2000.0:
		queue_free()
