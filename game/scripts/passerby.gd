extends Node2D

const SPEED := 80.0

var direction := Vector2.RIGHT

func _process(delta: float) -> void:
	position += direction * SPEED * delta
	if position.x > 2000.0:
		queue_free()
