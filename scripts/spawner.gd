extends Node2D

const FROG = preload("res://scenes/frog.tscn")
const PROP = preload("res://scenes/prop.tscn")

var extra_speed: float = 0.0

func _on_timer_timeout() -> void:
	if randf_range(0.0, 1.0) < 0.8:
		var entity = FROG.instantiate()
		entity.extra_speed = extra_speed
		entity.position = Vector2(randf_range(-64, -96), randf_range(64 + 32, 540 - (64 + 32)))
		add_child(entity)
	else:
		var entity = PROP.instantiate()
		entity.extra_speed = extra_speed
		entity.position = Vector2(randf_range(-64, -96), randf_range(64 + 32, 540 - (64 + 32)))
		add_child(entity)
